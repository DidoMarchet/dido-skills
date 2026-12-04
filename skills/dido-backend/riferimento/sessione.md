# Sessioni: refresh token e OTP

Da leggere quando il backend ha un login con refresh token o un secondo fattore con codice (OTP). Come li fa il progetto (tabelle, cookie, nomi) sta nelle sue convenzioni: qui c'è ciò che deve restare vero con qualunque strumento. Il lato del client sta in `dido-frontend/riferimento/sessione.md`.

## Refresh token

- Il refresh token sta in un cookie `HttpOnly` e ruota a ogni uso, dentro una transazione: la sessione vecchia si segna come revocata, invece di cancellarla, e la nuova nasce nella stessa famiglia, aperta dal login. Con due refresh concorrenti ne vince uno solo e l'altro riceve 401. Perché: senza la transazione due refresh insieme creano due sessioni da un token solo.
- Se torna un refresh token già ruotato, si chiude tutta la sua famiglia, compresa la sessione nata dalla rotazione, la risposta è 401 e l'evento va nell'audit. Gli altri dispositivi restano collegati. Perché: un furto e un refresh ripetuto non si distinguono, e una finestra di tolleranza lascerebbe usare il token rubato.
- Per lo stesso motivo il client fa un refresh alla volta, anche tra le schede: il server non ha finestre di tolleranza.
- Ogni famiglia ha una durata massima dal login, che la rotazione non allunga: poi serve un nuovo login. Perché: un token rubato e ruotato di continuo non deve valere per sempre.

## OTP

- Il codice vale solo insieme alla challenge emessa dal login, in un cookie `HttpOnly` con il suo hash nel database. Senza la challenge il tentativo non conta. Perché: chi conosce solo l'email non può bruciare i tentativi di un altro e bloccargli il login.
- Ogni codice ha pochi tentativi e una scadenza breve, e si cancella dopo l'uso. Finiti i tentativi serve un nuovo login, non un blocco temporaneo dell'account. Perché: un blocco dell'account lo fa scattare anche un estraneo.
- Se il canale del codice (la mail) non parte, il login risponde con l'errore di un servizio che non risponde, mai con una sessione aperta senza secondo fattore.
