import { useState } from "react";
import { getConsent, setConsent } from "../consent.js";
import styles from "./CookieBanner.module.css";

const CookieBanner = () => {
  const [isOpen, setIsOpen] = useState(() => getConsent() === null);

  const choose = (value) => {
    setConsent(value);
    setIsOpen(false);
  };

  if (!isOpen) return null;

  return (
    <div className={styles.banner} role="region" aria-label="Cookie">
      <p className={styles.text}>
        Usiamo cookie tecnici e, se accetti, cookie di statistica per capire quali pagine vengono lette.
      </p>
      <div className={styles.actions}>
        <button type="button" className={styles.button} onClick={() => choose("rejected")}>Rifiuta</button>
        <button type="button" className={styles.button} onClick={() => choose("accepted")}>Accetta</button>
      </div>
    </div>
  );
};

export default CookieBanner;
