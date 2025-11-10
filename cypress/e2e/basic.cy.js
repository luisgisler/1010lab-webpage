describe('1010 Labs website', () => {
  beforeEach(() => {
    cy.visit('/')
  })
  it('displays the consulting tagline', () => {
    cy.get('h2')
    .contains('Creative & Product Consulting');
  })
  it('displays the company name', () => {
    cy.get('h1')
    .contains('1010 Labs');
  })
})