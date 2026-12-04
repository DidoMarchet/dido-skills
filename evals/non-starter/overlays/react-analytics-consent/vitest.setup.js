// Node 25 ha un localStorage suo, senza metodi se non gli si dà un file, che copre quello di jsdom.
Object.defineProperty(globalThis, "localStorage", { value: globalThis.jsdom.window.localStorage, configurable: true });
