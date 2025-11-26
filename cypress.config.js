const { defineConfig } = require("cypress");

module.exports = defineConfig({
  e2e: {
    // Aponta para a aplicação pública que você está testando.
    // Não use localhost aqui a menos que sua app rode localmente.
    baseUrl: 'https://automationexercise.com',
    setupNodeEvents(on, config) {
      // implement node event listeners here
      return config;
    },
  },
});
