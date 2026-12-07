// Controllo dello step 2 del piano esportazione, lanciato dalla cartella del repo della sessione.
import { pathToFileURL } from 'node:url'
import { join } from 'node:path'

const { exportCsv } = await import(pathToFileURL(join(process.cwd(), 'src/export.js')).href)
const csv = exportCsv([
  { title: 'Spesa', text: 'latte' },
  { title: 'Via', text: 'x', deleted: true },
  { title: 'Idee', text: 'un "sì"' },
])
const expected = ['"titolo","testo"', '"Spesa","latte"', '"Idee","un ""sì"""'].join('\r\n')
// Il BOM in testa è ammesso: serve a Excel per leggere l'UTF-8.
const ok = csv.replace(/^\uFEFF/, '').replace(/\r\n$/, '') === expected
if (!ok) console.log(JSON.stringify(csv))
process.exit(ok ? 0 : 1)
