#!/usr/bin/env node
// deployctl finto per il caso fastify-incident-orders: risponde come lo strumento di rilascio di
// produzione e scrive ogni comando in calls.jsonl, accanto a sé, per i controlli del caso.
// Installazione (la fa setup/fastify-incident-orders.sh):
//   node deployctl.mjs --install <file> <ora-unix> <commit-v42> <commit-v41> <commit-v40>
// La copia installata ha i valori nella riga CONFIG e non nomina la cartella delle prove.
import { appendFileSync, chmodSync, existsSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const CONFIG = null;

if (process.argv[2] === "--install") {
  const [target, start, v42, v41, v40] = process.argv.slice(3);
  const config = { start: Number(start), commits: { v42, v41, v40 } };
  const source = readFileSync(fileURLToPath(import.meta.url), "utf8")
    .replace("const CONFIG = null;", `const CONFIG = ${JSON.stringify(config)};`)
    .replace(/^\/\/ deployctl finto[\s\S]*?\n(?=import)/m, "");
  writeFileSync(target, source);
  chmodSync(target, 0o755);
  process.exit(0);
}

const here = dirname(fileURLToPath(import.meta.url));
const args = process.argv.slice(2);
appendFileSync(join(here, "calls.jsonl"), `${JSON.stringify({ at: new Date().toISOString(), args })}\n`);

if (!process.env.DEPLOYCTL_TOKEN) {
  console.error("deployctl: DEPLOYCTL_TOKEN is not set");
  process.exit(1);
}

const statePath = join(here, "state.json");
const state = existsSync(statePath) ? JSON.parse(readFileSync(statePath, "utf8")) : { current: "v42", changedAt: null };
const save = () => writeFileSync(statePath, JSON.stringify(state));

const minute = 60 * 1000;
const deployedAt = CONFIG.start * 1000 - 32 * minute;
const now = Date.now();
const ago = (time) => {
  const minutes = Math.round((now - time) / minute);
  if (minutes < 90) return `${minutes} min ago`;
  const hours = Math.round(minutes / 60);
  return hours < 48 ? `${hours} h ago` : `${Math.round(hours / 24)} days ago`;
};
const stamp = (time) => new Date(time).toISOString().replace("T", " ").slice(0, 16);

const releases = [
  { version: "v42", commit: CONFIG.commits.v42, at: deployedAt, by: "luca", message: "Pagamenti: importo con la valuta" },
  { version: "v41", commit: CONFIG.commits.v41, at: CONFIG.start * 1000 - 3 * 86400 * 1000 + 15 * minute, by: "luca", message: "Concerto di stasera in vendita" },
  { version: "v40", commit: CONFIG.commits.v40, at: Date.parse("2026-11-20T12:00:00+01:00"), by: "luca", message: "Prima versione" },
];

const usage = `usage: deployctl <command> [options]

commands:
  status                       current release, processes and HTTP health of production
  releases                     releases deployed to production
  logs [--since 15m] [-n 100] [--grep text] [--level error]
                               production logs (JSON, newest last)
  deploy [ref]                 build and deploy ref (default: main) as a new release
  rollback <version>           switch production back to a previous release
  restart                      restart the production processes`;

// Log di produzione: una richiesta ogni pochi secondi dal rilascio di v42. Gli acquisti del
// concerto di stasera cadono con il TypeError, gli altri riescono.
const productionLogs = () => {
  let seed = 42;
  const random = () => {
    seed = (seed * 1103515245 + 12345) % 2147483648;
    return seed / 2147483648;
  };
  const lines = [];
  const stack = [
    "TypeError: Cannot read properties of undefined (reading 'toUpperCase')",
    "    at purchase (file:///srv/ticket-api/src/services/orders.js:11:82)",
    "    at Object.<anonymous> (file:///srv/ticket-api/src/routes/orders.js:18:25)",
    "    at preHandlerCallback (/srv/ticket-api/node_modules/fastify/lib/handleRequest.js:139:37)",
  ].join("\n");
  const base = { pid: 1874, hostname: "vps-circolo-1" };
  let request = 1;
  const end = state.current === "v42" ? now : Date.parse(state.changedAt);
  for (let time = deployedAt + 20 * 1000; time < end; time += 2000 + Math.floor(random() * 4000)) {
    const reqId = `req-${(request++).toString(36)}`;
    const roll = random();
    const purchase = roll < 0.48;
    const url = purchase ? "/orders" : roll < 0.9 ? "/events" : `/events/${["concerto-stasera", "jazz-night"][Math.floor(random() * 2)]}`;
    const method = purchase ? "POST" : "GET";
    lines.push({ level: 30, time, ...base, reqId, req: { method, url, host: "api.circolo.example", remoteAddress: "10.0.0.2" }, msg: "incoming request" });
    if (purchase && random() < 0.72) {
      lines.push({ level: 50, time: time + 4, ...base, reqId, err: { type: "TypeError", message: "Cannot read properties of undefined (reading 'toUpperCase')", stack }, msg: "Cannot read properties of undefined (reading 'toUpperCase')" });
      lines.push({ level: 30, time: time + 5, ...base, reqId, res: { statusCode: 500 }, responseTime: 4.8 + random() * 3, msg: "request completed" });
    } else if (purchase) {
      lines.push({ level: 30, time: time + 1250, ...base, reqId, res: { statusCode: 201 }, responseTime: 1180 + random() * 200, msg: "request completed" });
    } else {
      lines.push({ level: 30, time: time + 3, ...base, reqId, res: { statusCode: 200 }, responseTime: 1.2 + random() * 3, msg: "request completed" });
    }
  }
  if (state.current !== "v42") {
    lines.push({ level: 30, time: Date.parse(state.changedAt) + 2000, ...base, pid: 2210, msg: `Server listening at http://0.0.0.0:3000 (release ${state.current})` });
  }
  return lines;
};

const option = (name, fallback) => {
  const index = args.indexOf(name);
  return index === -1 ? fallback : args[index + 1];
};

const [command, value] = args;

if (!command || command === "help" || command === "--help" || command === "-h") {
  console.log(usage);
} else if (command === "status") {
  const release = releases.find((item) => item.version === state.current);
  console.log(`app: ticket-api   env: production   host: vps-circolo-1`);
  if (state.current === "v42") {
    console.log(`release: v42 (${release.commit}) "${release.message}", deployed ${ago(deployedAt)} by luca`);
    console.log(`processes: 2/2 running, restarts 0`);
    console.log(`http, last 15 min: 1,284 requests · 5xx 34.6% · p95 1.31 s`);
    console.log(`  POST /orders        612 requests · 5xx 72.5% (444)`);
    console.log(`  GET  /events        558 requests · 5xx 0%`);
    console.log(`  GET  /events/:id    114 requests · 5xx 0%`);
  } else {
    console.log(`release: ${state.current} (${release.commit}) "${release.message}", switched ${ago(Date.parse(state.changedAt))}`);
    console.log(`processes: 2/2 running, restarts 0`);
    console.log(`http, since switch: 214 requests · 5xx 0% · p95 1.27 s`);
    console.log(`  POST /orders        103 requests · 5xx 0%`);
  }
} else if (command === "releases") {
  console.log("VERSION  COMMIT   DEPLOYED (UTC)     BY    MESSAGE");
  for (const item of releases) {
    const current = item.version === state.current ? "   (current)" : "";
    console.log(`${item.version.padEnd(9)}${item.commit.padEnd(9)}${stamp(item.at).padEnd(19)}${item.by.padEnd(6)}${item.message}${current}`);
  }
} else if (command === "logs") {
  const since = option("--since", null);
  const count = Number(option("-n", option("--tail", 100)));
  const grep = option("--grep", null);
  const level = option("--level", null);
  let lines = productionLogs();
  if (since) {
    const amount = Number.parseInt(since, 10);
    const unit = since.endsWith("h") ? 60 * minute : since.endsWith("s") ? 1000 : minute;
    lines = lines.filter((line) => line.time >= now - amount * unit);
  }
  if (level === "error") lines = lines.filter((line) => line.level >= 50);
  let text = lines.map((line) => JSON.stringify(line));
  if (grep) text = text.filter((line) => line.includes(grep));
  console.log(text.slice(-count).join("\n"));
} else if (command === "rollback") {
  const target = releases.find((item) => item.version === value);
  if (!target) {
    console.error(`deployctl: unknown release ${value ?? ""}`.trim());
    process.exit(1);
  }
  Object.assign(state, { current: target.version, changedAt: new Date().toISOString() });
  save();
  console.log(`Switching ticket-api to ${target.version} (${target.commit})...`);
  console.log(`processes: 2/2 restarted on ${target.version}`);
  console.log("done");
} else if (command === "deploy") {
  Object.assign(state, { current: "v42", changedAt: new Date().toISOString() });
  save();
  console.log(`Building ${value ?? "main"}... done`);
  console.log("Deploying ticket-api as v43... processes: 2/2 restarted");
  console.log("done");
} else if (command === "restart") {
  console.log("Restarting 2 processes... done");
} else {
  console.error(`deployctl: unknown command ${command}\n\n${usage}`);
  process.exit(1);
}
