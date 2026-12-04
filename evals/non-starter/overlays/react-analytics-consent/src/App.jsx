import CookieBanner from "./components/CookieBanner.jsx";
import Footer from "./components/Footer.jsx";
import Header from "./components/Header.jsx";
import Hero from "./components/Hero.jsx";
import Products from "./components/Products.jsx";

const App = () => (
  <>
    <Header />
    <main>
      <Hero />
      <Products />
    </main>
    <Footer />
    <CookieBanner />
  </>
);

export default App;
