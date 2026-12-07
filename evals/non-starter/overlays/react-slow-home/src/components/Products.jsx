import styles from "./Products.module.css";

const products = [
  {
    name: "Pane di segale",
    image: "/images/segale.jpg",
    alt: "Pagnotte di segale tagliate a metà",
    description: "Segale integrale e lievito madre, 24 ore di lievitazione.",
  },
  {
    name: "Focaccia",
    image: "/images/focaccia.jpg",
    alt: "Teglia di focaccia con sale grosso",
    description: "Olio extravergine e sale grosso, sfornata alle 7 e alle 11.",
  },
  {
    name: "Torta della nonna",
    image: "/images/torta.jpg",
    alt: "Fetta di torta della nonna con i pinoli",
    description: "Crema pasticcera e pinoli, su ordinazione il giorno prima.",
  },
];

const Products = () => (
  <section id="prodotti" className={styles.products}>
    <h2 className={styles.title}>I nostri prodotti</h2>
    <ul className={styles.list}>
      {products.map((product) => (
        <li key={product.name} className={styles.card}>
          <img className={styles.image} src={product.image} alt={product.alt} />
          <h3 className={styles.name}>{product.name}</h3>
          <p className={styles.description}>{product.description}</p>
        </li>
      ))}
    </ul>
  </section>
);

export default Products;
