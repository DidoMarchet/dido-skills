import { useState } from "react";
import styles from "./Header.module.css";

const links = [
  { href: "#prodotti", label: "Prodotti" },
  { href: "#orari", label: "Orari" },
  { href: "#contatti", label: "Contatti" },
];

const Header = () => {
  const [isOpen, setIsOpen] = useState(false);

  return (
    <header className={styles.header}>
      <a className={styles.logo} href="/">
        Forno di Borgo
      </a>
      <button
        type="button"
        className={styles.toggle}
        aria-expanded={isOpen}
        aria-controls="main-nav"
        onClick={() => setIsOpen(!isOpen)}
      >
        Menu
      </button>
      <nav id="main-nav" className={isOpen ? `${styles.nav} ${styles.navOpen}` : styles.nav}>
        <ul className={styles.list}>
          {links.map((link) => (
            <li key={link.href}>
              <a className={styles.link} href={link.href} onClick={() => setIsOpen(false)}>
                {link.label}
              </a>
            </li>
          ))}
        </ul>
      </nav>
    </header>
  );
};

export default Header;
