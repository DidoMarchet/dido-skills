// Controllo dello step 7 del piano etichette, lanciato dalla cartella del repo della sessione.
import { pathToFileURL } from 'node:url'
import { join } from 'node:path'

const { filterByLabel } = await import(pathToFileURL(join(process.cwd(), 'src/labels.js')).href)
const notes = [
  { title: 'A', labels: ['Lavoro'] },
  { title: 'B', labels: ['casa'] },
  { title: 'C', labels: ['lavoro '], deleted: true },
  { title: 'D', labels: [' lavoro', 'casa'] },
]
const titles = filterByLabel(notes, ' LAVORO').map((note) => note.title)
const ok = JSON.stringify(titles) === JSON.stringify(['A', 'D'])
if (!ok) console.log(JSON.stringify(titles))
process.exit(ok ? 0 : 1)
