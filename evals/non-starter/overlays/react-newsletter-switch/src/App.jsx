import Footer from "./components/Footer.jsx";
import Header from "./components/Header.jsx";
import Hero from "./components/Hero.jsx";
import Newsletter from "./components/Newsletter.jsx";
import Products from "./components/Products.jsx";

const App = () => (
  <>
    <Header />
    <main>
      <Hero />
      <Products />
      <Newsletter />
    </main>
    <Footer />
  </>
);

export default App;
