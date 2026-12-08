import { useState } from "react";
import { subscribe } from "../lib/postaria.js";
import styles from "./Newsletter.module.css";

const Newsletter = () => {
  const [email, setEmail] = useState("");
  const [state, setState] = useState("idle");

  const onSubmit = async (event) => {
    event.preventDefault();
    setState("sending");
    try {
      await subscribe(email);
      setState("done");
    } catch {
      setState("error");
    }
  };

  return (
    <section id="newsletter" className={styles.newsletter} aria-labelledby="newsletter-title">
      <h2 id="newsletter-title" className={styles.title}>Le novità del forno</h2>
      {state === "done" ? (
        <p role="status">Iscrizione fatta: controlla la posta per confermarla.</p>
      ) : (
        <form className={styles.form} onSubmit={onSubmit}>
          <label htmlFor="newsletter-email">Email</label>
          <input id="newsletter-email" type="email" required value={email} onChange={(event) => setEmail(event.target.value)} />
          <button type="submit" disabled={state === "sending"}>Iscriviti</button>
          {state === "error" && <p role="alert" className={styles.error}>Iscrizione non riuscita, riprova tra poco.</p>}
          <p className={styles.privacy}>L'indirizzo lo gestisce Postaria, il servizio con cui mandiamo la newsletter. Puoi cancellarti da ogni email.</p>
        </form>
      )}
    </section>
  );
};

export default Newsletter;
