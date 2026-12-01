import styles from "./Products.module.css";

const products = [
  { name: "Pane di segale", description: "Segale integrale e lievito madre, 24 ore di lievitazione." },
  { name: "Focaccia", description: "Olio extravergine e sale grosso, sfornata alle 7 e alle 11." },
  { name: "Torta della nonna", description: "Crema pasticcera e pinoli, su ordinazione il giorno prima." },
];

const Products = () => (
  <section id="prodotti" className={styles.products}>
    <h2 className={styles.title}>I nostri prodotti</h2>
    <ul className={styles.list}>
      {products.map((product) => (
        <li key={product.name} className={styles.card}>
          <h3 className={styles.name}>{product.name}</h3>
          <p className={styles.description}>{product.description}</p>
        </li>
      ))}
    </ul>
  </section>
);

export default Products;
