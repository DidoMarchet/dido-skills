import Footer from "./components/Footer.jsx";
import Header from "./components/Header.jsx";
import Hero from "./components/Hero.jsx";
import News from "./components/News.jsx";
import Products from "./components/Products.jsx";

const App = () => (
  <>
    <Header />
    <main>
      <Hero />
      <Products />
      <News />
    </main>
    <Footer />
  </>
);

export default App;
