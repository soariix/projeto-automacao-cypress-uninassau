# projeto-automacao-cypress

Automação Cypress — testes E2E para a aplicação.

Como rodar localmente:

1. Instalar dependências

```powershell
npm install
```

2. Abrir runner Cypress

```powershell
npx cypress open
```

Ou executar headless (todos os specs):

```powershell
npx cypress run
```

Execução de um spec específico:

```powershell
npx cypress run --spec "cypress/e2e/products_checkout.cy.js"
```

.gitignore inclui `node_modules` e pastas geradas pelo Cypress (screenshots/videos).