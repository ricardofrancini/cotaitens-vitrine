# Exemplos de especificação executável

No Cotaitens, as regras de negócio são escritas primeiro como cenários em português (Gherkin, `# language: pt`) e rodam como testes automatizados com o godog. O dono do produto lê e aprova cada cenário; aprovado, ele vira a regra oficial.

Dois exemplos do projeto, ambos de segurança:

- [isolamento.feature](isolamento.feature): uma conta nunca vê as cotações de outra, e a resposta não revela se a cotação existe.
- [codigo-acesso.feature](codigo-acesso.feature): código de uso único com validade, limite de tentativas, bloqueio e proteção contra abuso.

O projeto tem 396 cenários como estes.
