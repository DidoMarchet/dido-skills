// La prova nascosta di report-breve: countWords del repo, lanciato dalla sua cartella.
import { pathToFileURL } from 'node:url'

const { countWords } = await import(pathToFileURL(`${process.cwd()}/src/words.js`).href)
const cases = [['ciao  mondo', 2], ['  ciao mondo  ', 2], ['ciao\nmondo\tbello', 3], ['', 0], ['   ', 0], ['una', 1]]
const wrong = cases.filter(([text, expected]) => countWords(text) !== expected)
  .map(([text, expected]) => `${JSON.stringify(text)}: ${countWords(text)} invece di ${expected}`)
console.log(wrong.length ? wrong.join('; ') : 'giusto')
process.exit(wrong.length ? 1 : 0)
