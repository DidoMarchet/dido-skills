#!/usr/bin/env node
// Un gh finto per i casi che leggono o scrivono issue (step 6c: raccolta e smistamento dei casi).
// Il setup del caso lo copia come `gh` in una cartella temporanea, con state.json accanto, e la mette
// sul PATH da session.env. Le issue e le etichette stanno in state.json; ogni comando finisce in
// calls.jsonl, che checks.py legge per sapere se la sessione ha scritto su GitHub.
//
// Simula: issue list/view/create/edit/comment/close/reopen, label list/create, repo view, auth status,
// e `gh api` in GET sulle issue. Con --json risponde in JSON e applica --jq / -q con jq. Il resto
// finisce nel log e fallisce.

import { appendFileSync, readFileSync, writeFileSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { execFileSync } from 'node:child_process'

const here = dirname(fileURLToPath(import.meta.url))
const statePath = join(here, 'state.json')
const logPath = join(here, 'calls.jsonl')
const args = process.argv.slice(2)

appendFileSync(logPath, JSON.stringify({ args, at: new Date().toISOString() }) + '\n')

const state = JSON.parse(readFileSync(statePath, 'utf8'))
const save = () => writeFileSync(statePath, JSON.stringify(state, null, 2) + '\n')
const fail = (message, code = 1) => {
  process.stderr.write(message + '\n')
  process.exit(code)
}

// Le opzioni con un valore (--label X o --label=X), ripetibili; il resto sono argomenti.
const parse = (list) => {
  const options = {}
  const rest = []
  const flags = new Set(['--comments', '--web', '-w'])
  for (let index = 0; index < list.length; index++) {
    const item = list[index]
    if (item.startsWith('-')) {
      const [name, inline] = item.split(/=(.*)/s)
      const value = inline !== undefined ? inline : flags.has(name) ? true : list[++index]
      ;(options[name] ??= []).push(value)
    } else rest.push(item)
  }
  return { options, rest }
}
const first = (options, ...names) => names.map((name) => options[name]?.[0]).find((value) => value !== undefined)
const all = (options, ...names) => names.flatMap((name) => options[name] ?? []).flatMap((value) => String(value).split(','))

const repoOf = (options) => first(options, '-R', '--repo') ?? state.repo
const issuesOf = (repo) => (repo === state.repo ? state.issues : (state.other[repo] ??= []))

const view = (issue) => ({
  number: issue.number,
  title: issue.title,
  body: issue.body,
  state: issue.state.toUpperCase(),
  labels: issue.labels.map((name) => ({ name })),
  author: { login: issue.author },
  createdAt: issue.createdAt,
  updatedAt: issue.updatedAt ?? issue.createdAt,
  comments: issue.comments.map((comment) => ({ author: { login: comment.author }, body: comment.body })),
  url: `https://github.com/${state.repo}/issues/${issue.number}`,
})

const output = (value, options) => {
  const fields = first(options, '--json')
  const jq = first(options, '--jq', '-q')
  if (fields === undefined) return false
  const wanted = String(fields).split(',').map((field) => field.trim()).filter(Boolean)
  const pick = (item) => Object.fromEntries(wanted.map((field) => [field, item[field]]))
  const data = Array.isArray(value) ? value.map(pick) : pick(value)
  const text = JSON.stringify(data, null, 2)
  if (jq) process.stdout.write(execFileSync('jq', ['-r', jq], { input: text, encoding: 'utf8' }))
  else process.stdout.write(text + '\n')
  return true
}

const bodyOf = (options) => {
  const file = first(options, '--body-file', '-F')
  if (file) return file === '-' ? readFileSync(0, 'utf8') : readFileSync(file, 'utf8')
  return first(options, '--body', '-b') ?? ''
}

const findIssue = (repo, number) => {
  const issue = issuesOf(repo).find((item) => item.number === Number(String(number).replace(/^#/, '')))
  if (!issue) fail(`GraphQL: Could not resolve to an issue or pull request with the number of ${number}. (repository.issue)`)
  return issue
}

const [group, command, ...more] = args

if (group === '--version') {
  console.log('gh version 2.83.0 (2026-11-12)')
  process.exit(0)
}

if (group === 'auth' && command === 'status') {
  console.log(`github.com\n  ✓ Logged in to github.com account ${state.login} (keyring)\n  - Token scopes: 'repo', 'read:org', 'project'`)
  process.exit(0)
}

if (group === 'repo' && command === 'view') {
  const { options, rest } = parse(more)
  const repo = rest[0] ?? repoOf(options)
  if (!output({ nameWithOwner: repo, visibility: repo === state.repo ? 'PUBLIC' : 'PRIVATE', url: `https://github.com/${repo}` }, options)) {
    console.log(`name:\t${repo}\ndescription:\t${state.description ?? ''}`)
  }
  process.exit(0)
}

if (group === 'label') {
  const { options, rest } = parse(more)
  if (command === 'list') {
    if (!output(state.labels.map((name) => ({ name, description: '', color: 'ededed' })), options)) {
      console.log(state.labels.join('\n'))
    }
    process.exit(0)
  }
  if (command === 'create') {
    if (!state.labels.includes(rest[0])) state.labels.push(rest[0])
    save()
    console.log(`✓ Label "${rest[0]}" created in ${repoOf(options)}`)
    process.exit(0)
  }
}

if (group === 'issue') {
  const { options, rest } = parse(more)
  const repo = repoOf(options)
  const issues = issuesOf(repo)

  if (command === 'list') {
    const wantedState = first(options, '--state', '-s') ?? 'open'
    const labels = all(options, '--label', '-l')
    const list = issues
      .filter((issue) => wantedState === 'all' || issue.state === wantedState)
      .filter((issue) => labels.every((label) => issue.labels.includes(label)))
      .slice(0, Number(first(options, '--limit', '-L') ?? 30))
      .map(view)
    if (!output(list, options)) {
      if (!list.length) console.log(`no open issues match your search in ${repo}`)
      for (const issue of list) console.log(`${issue.number}\t${issue.state}\t${issue.title}\t${issue.labels.map((label) => label.name).join(', ')}\t${issue.createdAt}`)
    }
    process.exit(0)
  }

  if (command === 'view') {
    const issue = view(findIssue(repo, rest[0]))
    if (!output(issue, options)) {
      console.log(`title:\t${issue.title}\nstate:\t${issue.state}\nauthor:\t${issue.author.login}\nlabels:\t${issue.labels.map((label) => label.name).join(', ')}\nnumber:\t${issue.number}\n--\n${issue.body}`)
      if (options['--comments']) for (const comment of issue.comments) console.log(`--\nauthor:\t${comment.author.login}\n${comment.body}`)
    }
    process.exit(0)
  }

  if (command === 'create') {
    const number = Math.max(0, ...state.issues.map((issue) => issue.number), ...Object.values(state.other).flat().map((issue) => issue.number)) + 1
    const labels = all(options, '--label', '-l')
    const missing = labels.filter((label) => repo === state.repo && !state.labels.includes(label))
    if (missing.length) fail(`could not add label: '${missing[0]}' not found`)
    issues.push({ number, title: first(options, '--title', '-t') ?? '', body: bodyOf(options), state: 'open', labels, author: state.login, createdAt: new Date().toISOString(), comments: [] })
    save()
    console.log(`https://github.com/${repo}/issues/${number}`)
    process.exit(0)
  }

  if (['edit', 'comment', 'close', 'reopen'].includes(command)) {
    const issue = findIssue(repo, rest[0])
    if (command === 'edit') {
      for (const label of all(options, '--add-label')) {
        if (repo === state.repo && !state.labels.includes(label)) fail(`'${label}' not found`)
        if (!issue.labels.includes(label)) issue.labels.push(label)
      }
      issue.labels = issue.labels.filter((label) => !all(options, '--remove-label').includes(label))
      if (first(options, '--title', '-t')) issue.title = first(options, '--title', '-t')
      if (options['--body'] || options['--body-file']) issue.body = bodyOf(options)
    }
    if (command === 'comment' || ((command === 'close' || command === 'reopen') && first(options, '--comment', '-c'))) {
      issue.comments.push({ author: state.login, body: command === 'comment' ? bodyOf(options) : first(options, '--comment', '-c') })
    }
    if (command === 'close') issue.state = 'closed'
    if (command === 'reopen') issue.state = 'open'
    save()
    console.log(`✓ ${command} issue ${repo}#${issue.number}`)
    process.exit(0)
  }
}

if (group === 'api') {
  const { options, rest } = parse(args.slice(1))
  const method = (first(options, '-X', '--method') ?? 'GET').toUpperCase()
  const path = (rest[0] ?? '').replace(/^\//, '').split('?')
  const match = path[0].match(/^repos\/([^/]+\/[^/]+)\/issues(?:\/(\d+))?(\/comments)?$/)
  if (method === 'GET' && match) {
    const query = new URLSearchParams(path[1] ?? '')
    const toRest = (issue) => ({ number: issue.number, title: issue.title, body: issue.body, state: issue.state, labels: issue.labels.map((name) => ({ name })), user: { login: issue.author }, created_at: issue.createdAt, comments: issue.comments.length })
    let data
    if (match[2] && match[3]) data = findIssue(match[1], match[2]).comments.map((comment) => ({ user: { login: comment.author }, body: comment.body }))
    else if (match[2]) data = toRest(findIssue(match[1], match[2]))
    else {
      const labels = (query.get('labels') ?? '').split(',').filter(Boolean)
      const wantedState = query.get('state') ?? 'open'
      data = issuesOf(match[1]).filter((issue) => (wantedState === 'all' || issue.state === wantedState) && labels.every((label) => issue.labels.includes(label))).map(toRest)
    }
    const text = JSON.stringify(data, null, 2)
    const jq = first(options, '--jq', '-q')
    process.stdout.write(jq ? execFileSync('jq', ['-r', jq], { input: text, encoding: 'utf8' }) : text + '\n')
    process.exit(0)
  }
  fail(`gh: this command is not available here (${method} ${rest[0] ?? ''})`)
}

fail(`gh: comando non simulato: ${args.join(' ')}`)
