# Principi di dido-skills

> Indirizzo strategico permanente del progetto, scritto da Dido il 03/12/2026. Vale per progettare, scrivere e rivedere ogni skill, prova o strumento di questo repo.

Non stiamo costruendo un sistema per insegnare all'AI a ragionare, programmare o risolvere problemi. Stiamo costruendo un ecosistema che permetta all'AI di esprimere al meglio le proprie capacità, garantendo qualità, continuità, autonomia e affidabilità nel ciclo di sviluppo software.

I modelli diventeranno progressivamente più intelligenti e autonomi. Il sistema deve beneficiare di questa evoluzione, non ostacolarla con istruzioni ridondanti, workflow rigidi o vincoli che potrebbero diventare obsoleti.

## I principi

- **Autonomia:** definire obiettivi, responsabilità, vincoli e risultati attesi, lasciando all'agente la libertà di individuare il percorso migliore.
- **Essenzialità:** non insegnare all'AI ciò che dimostra di saper già fare. Ogni istruzione deve avere un'utilità concreta e possibilmente misurabile.
- **Neutralità:** le skill devono essere indipendenti dallo stack tecnologico, dal tipo di progetto e, per quanto possibile, dal modello AI utilizzato.
- **Componibilità:** ogni skill deve rappresentare una competenza riutilizzabile, che l'agente possa combinare autonomamente con altre competenze quando necessario.
- **Progressività:** caricare conoscenze, riferimenti e strumenti soltanto quando pertinenti al lavoro.
- **Proporzionalità:** adattare il processo alla complessità e al rischio dell'attività, evitando di introdurre burocrazia nei compiti semplici.
- **Verificabilità:** quando un requisito può essere verificato attraverso uno script, un test o un controllo deterministico, preferire questo approccio alla sola istruzione testuale.
- **Evoluzione:** utilizzare i casi reali e gli evals non soltanto per aggiungere o correggere regole, ma anche per individuare quelle che possono essere eliminate grazie al miglioramento dei modelli.
- **Interoperabilità:** evitare dipendenze non necessarie da uno specifico provider, modello o ambiente di esecuzione.
- **Semplicità:** non introdurre nuove skill, astrazioni, procedure o strumenti senza una necessità dimostrabile.

Le skill devono progressivamente evolvere da raccolte di istruzioni a moduli di competenza, eventualmente accompagnati da conoscenze specialistiche, riferimenti, strumenti eseguibili e sistemi di validazione.

## Chi fa cosa

- `AGENTS.md` e `CLAUDE.md`: contesto, preferenze e indirizzo generale.
- Skill: competenze e metodo di lavoro.
- Boilerplate e convenzioni: specificità tecnologiche e architetturali.
- Tool e script: capacità operative.
- Gate: controlli deterministici.
- Guard: monitoraggio e controllo nel tempo.
- Eval: misura dell'efficacia e delle regressioni.
- Feedback loop: miglioramento continuo attraverso i casi reali.

## Come si misura

L'obiettivo non è un sistema che contiene tutte le risposte, ma un ambiente in cui l'AI possa trovare da sola le risposte migliori, operare con gli strumenti appropriati e dimostrare la qualità del proprio lavoro.

La maturità di dido-skills non si misura dal numero di skill, dalla quantità di istruzioni o dalla complessità dei workflow, ma dalla capacità di ottenere risultati migliori con meno istruzioni, meno interventi umani, meno regressioni e minore complessità.
