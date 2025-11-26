/// <reference types="cypress" />

describe('Grupo de Testes: Autenticação de Usuário (TC 1, 2, 3, 4, 5)', () => {

  const randomEmail = `testuser${Date.now()}@test.com`; 
  const password = 'Password123';
  const username = 'Cypress User';

  it('TC-01: Deve registrar um novo usuário com sucesso', () => {
  
    cy.visit('/');
    cy.get('header .logo').should('be.visible');
    cy.get('.shop-menu a[href="/login"]').click();
    cy.get('.signup-form h2').should('contain', 'New User Signup!');

    cy.get('[data-qa="signup-name"]').type(username);
    cy.get('[data-qa="signup-email"]').type(randomEmail);
    
    cy.get('[data-qa="signup-button"]').click();

    cy.get('.login-form h2', { timeout: 15000 })
      .invoke('text')
      .should('match', /enter account information/i);
    
    cy.get('#id_gender1').check(); 
    cy.get('[data-qa="password"]').type(password);
    cy.get('[data-qa="days"]').select('15');
    cy.get('[data-qa="months"]').select('November');
    cy.get('[data-qa="years"]').select('1990');
    
    cy.get('#newsletter').check();
    cy.get('#optin').check();
    
    cy.get('[data-qa="first_name"]').type('Cypress');
    cy.get('[data-qa="last_name"]').type('User');
    cy.get('[data-qa="company"]').type('UNINASSAU');
    cy.get('[data-qa="address"]').type('Rua de Teste, 100');
    cy.get('[data-qa="country"]', { timeout: 15000 }).then($select => {
      const options = Array.from($select.find('option'));
      const match = options.find(opt => /brazil/i.test(opt.textContent));
      if (match) {
        cy.wrap($select).select(match.value);
      } else {
    
        const fallback = options.find(opt => opt.value && opt.value.trim() !== '');
        if (fallback) {
          cy.wrap($select).select(fallback.value);
          cy.log(`country: opção 'Brazil' não encontrada — selecionando fallback '${fallback.textContent}'`);
        } else {
        
          cy.log('country: nenhuma opção selecionável encontrada no select de país');
        }
      }
    });
    cy.get('[data-qa="state"]').type('Pernambuco');
    cy.get('[data-qa="city"]').type('Recife');
    cy.get('[data-qa="zipcode"]').type('50000-000');
    cy.get('[data-qa="mobile_number"]').type('81999998888');
    cy.get('[data-qa="create-account"]').click();
    cy.get('h2', { timeout: 20000 }).invoke('text').should('match', /account created/i);
    cy.get('[data-qa="continue-button"]').click();
    cy.get('.shop-menu li a b').should('contain', username);
    // *******************************************************
    cy.get('.shop-menu a[href="/logout"]').click();
    cy.url().should('include', '/login');
    // *******************************************************
  });
});