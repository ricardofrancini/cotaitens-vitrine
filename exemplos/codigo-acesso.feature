# language: pt
# Especificação executável do código de acesso (PRD: Segurança, Login e sessão; CMP-01).
# Código de uso único, 6 dígitos, válido por 5 minutos, com limite de tentativas e bloqueio.
# Decisões provisórias estão em docs/decisoes-provisorias.md.

Funcionalidade: Código de acesso
  Para que só o dono do número entre na conta
  Como plataforma
  Quero aceitar o código de acesso uma única vez, dentro da validade e com poucas tentativas

  Contexto:
    Dado um código de acesso enviado para "+5511911112222" em "2026-11-20 10:00"

  Cenário: Código correto dentro da validade é aceito
    Quando o código correto for digitado em "2026-11-20 10:04"
    Então o acesso deve ser liberado

  Cenário: Código vencido é recusado
    Quando o código correto for digitado em "2026-11-20 10:06"
    Então o acesso deve ser recusado por "código vencido"

  Cenário: Código só pode ser usado uma vez
    Dado o código correto foi digitado em "2026-11-20 10:01"
    Quando o código correto for digitado em "2026-11-20 10:02"
    Então o acesso deve ser recusado por "código vencido"

  Cenário: Depois de 5 tentativas erradas o número fica bloqueado, mesmo com o código certo
    Dado 5 códigos errados foram digitados em "2026-11-20 10:01"
    Quando o código correto for digitado em "2026-11-20 10:02"
    Então o acesso deve ser recusado por "número bloqueado"

  Cenário: O bloqueio termina depois de 15 minutos
    Dado 5 códigos errados foram digitados em "2026-11-20 10:01"
    E um novo código de acesso foi enviado em "2026-11-20 10:17"
    Quando o código correto for digitado em "2026-11-20 10:18"
    Então o acesso deve ser liberado

  Cenário: Durante o bloqueio não se envia novo código
    Dado 5 códigos errados foram digitados em "2026-11-20 10:01"
    Quando um novo código de acesso for pedido em "2026-11-20 10:05"
    Então o pedido de código deve ser recusado por "número bloqueado"

  Cenário: Pedir um código novo invalida o anterior
    Dado um novo código de acesso foi enviado em "2026-11-20 10:02"
    Quando o código anterior for digitado em "2026-11-20 10:03"
    Então o acesso deve ser recusado por "código incorreto"

  Cenário: Muitos pedidos de código em pouco tempo são recusados
    Dado um novo código de acesso foi enviado em "2026-11-20 10:01"
    E um novo código de acesso foi enviado em "2026-11-20 10:02"
    Quando um novo código de acesso for pedido em "2026-11-20 10:03"
    Então o pedido de código deve ser recusado por "muitos pedidos de código"

  Cenário: Texto que não é um código de 6 dígitos conta como tentativa errada
    Quando "123' OR '1'='1" for digitado como código em "2026-11-20 10:01"
    Então o acesso deve ser recusado por "código incorreto"
    E deve restar 4 tentativas

  Cenário: Pedir um código novo não zera as tentativas erradas
    Dado 4 códigos errados foram digitados em "2026-11-20 10:01"
    E um novo código de acesso foi enviado em "2026-11-20 10:02"
    Quando "000000" for digitado como código em "2026-11-20 10:03"
    Então o acesso deve ser recusado por "número bloqueado"

  Cenário: Tentativas erradas antigas são esquecidas depois de 1 hora
    Dado 4 códigos errados foram digitados em "2026-11-20 10:01"
    E um novo código de acesso foi enviado em "2026-11-20 11:30"
    Quando "000000" for digitado como código em "2026-11-20 11:31"
    Então o acesso deve ser recusado por "código incorreto"
