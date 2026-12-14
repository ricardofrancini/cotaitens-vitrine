# language: pt
# Especificação executável do isolamento entre contas (PRD: Segurança, risco 1).
# Uma conta nunca vê cotações nem preços de outra; a resposta não revela se a cotação existe.

Funcionalidade: Isolamento entre contas
  Para proteger os preços e os dados de cada oficina
  Como plataforma
  Quero que cada conta veja só as próprias cotações e respostas

  Contexto:
    Dado as cotações abertas:
      | código   | cliente         | fornecedores |
      | COT-1001 | Oficina A       | X            |
      | COT-2001 | Oficina B       | X            |
    E "X" respondeu com o código "COT-2001"

  Cenário: A dona da cotação vê a cotação e as respostas de preço
    Quando "Oficina B" abrir a cotação "COT-2001"
    Então ela deve ver a cotação com 1 resposta

  Cenário: Outra conta não vê a cotação nem a resposta de preço
    Quando "Oficina A" abrir a cotação "COT-2001"
    Então o acesso deve ser negado como "cotação não encontrada"

  Cenário: Cotação inexistente dá a mesma resposta, sem revelar o que existe
    Quando "Oficina A" abrir a cotação "COT-9999"
    Então o acesso deve ser negado como "cotação não encontrada"

  Cenário: Sem conta identificada, nada é mostrado
    Quando "" abrir a cotação "COT-2001"
    Então o acesso deve ser negado como "cotação não encontrada"
