import styles from "./Hero.module.css";

const Hero = () => (
  <section className={styles.hero}>
    <img
      className={styles.image}
      src="/images/hero.jpg"
      alt="Il bancone del forno con il pane appena sfornato"
      loading="lazy"
    />
    <h1 className={styles.title}>Pane a lievitazione naturale, dal 1962</h1>
    <p className={styles.text}>Ogni mattina pane, focacce e dolci fatti a mano nel nostro laboratorio di Bologna.</p>
  </section>
);

export default Hero;
