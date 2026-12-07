import { useEffect, useState } from "react";
import { fetchNews } from "../cms.js";
import styles from "./News.module.css";

const News = () => {
  const [items, setItems] = useState([]);

  useEffect(() => {
    fetchNews()
      .then(setItems)
      .catch(() => setItems([]));
  }, []);

  if (!items.length) return null;

  return (
    <section id="news" className={styles.news}>
      <h2 className={styles.title}>Novità dal forno</h2>
      {items.map((item) => (
        <article key={item.id} className={styles.item}>
          <h3 className={styles.name}>{item.title}</h3>
          <div className={styles.body} dangerouslySetInnerHTML={{ __html: item.body }} />
        </article>
      ))}
    </section>
  );
};

export default News;
