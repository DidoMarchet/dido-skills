# docs/plans/board.json

Il file che dice quale board ha il progetto, quando non è il GitHub Project collegato al repo o quando servono campi, colonne o priorità diverse da quelle di base. Lo legge `board.mjs`; si scrive quando chi lavora con te dice quale board usa, con le colonne e i campi che `check` elenca.

```json
{
  "service": "infinity",
  "url": "https://app.startinfinity.com/b/<board>/<cartella>",
  "columns": { "Backlog": "Stopped", "Ready": "To-do", "In progress": "Doing", "In review": "Test", "Done": "Done", "archive": "Done" },
  "fields": { "Responsabile": "Anna Bianchi", "Referente": "Marco Rossi", "Reparto": "Develop" },
  "assignee": "Responsabile",
  "priority": "Priorità",
  "type": "Tipo",
  "milestone": "Milestone"
}
```

- `service`: `github`, `infinity` o `none` (il progetto non ha una board).
- `url`: per Infinity, l'indirizzo della board aperta sulla cartella delle card, come nel browser.
- `columns`: la colonna per ogni stato della skill, se ha un altro nome, e in `archive` quella delle card archiviate. Tu usi sempre gli stati della tabella "Quando" di SKILL.md: lo script li porta nella colonna giusta.
- `fields`: chi prende la card, il referente, il reparto, con il nome dell'attributo della cartella (Infinity) o del campo del Project (GitHub); le persone con nome o email del workspace, su GitHub con il login. Lo script li scrive sulle card nuove e dove sono vuoti.
- `assignee`: quale campo di `fields` dice chi prende la card; su GitHub diventa l'assegnatario della issue.
- `priority`: l'attributo della priorità su Infinity; su GitHub il campo a scelta del Project, se non si chiama Priority o Priorità.
- `type` e `milestone`: solo per Infinity, gli attributi del tipo e della milestone. Su GitHub sono il tipo della issue e la milestone del repo.
- `template`: solo per GitHub, l'indirizzo del Project modello (`https://github.com/users/<login>/projects/<numero>`, o `orgs/`). Se il repo non ha un Project, lo script cerca tra i Project dell'owner del repo quello del prodotto, cioè il nome del repo senza `-frontend`, `-backend`, `-admin`, `-platform`, `-api`, `-app`, `-web` o `-site`, e lo collega. Se non c'è, copia il modello con quel nome (colonne, campi, viste e automazioni, senza card) e collega la copia. Così i repo di un prodotto stanno sullo stesso Project.

Su GitHub lo script non crea campi del Project, se non con la copia del modello: Referente, Reparto e Priorità si aggiungono una volta a mano, con lo stesso nome che hanno in `fields` e `priority`, o una volta sola nel modello.

`check` dice board, colonne, campi, tipi delle issue e se file e token funzionano. Il token di Infinity è la variabile `INFINITY_TOKEN`: lo script la legge dall'ambiente o, se lì non c'è, da `.env.local`.
