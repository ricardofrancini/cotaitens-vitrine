# Qualidade e segurança

## A esteira (GitHub Actions)

Todo push e todo pull request passam por:

| Etapa | Ferramenta |
| --- | --- |
| Formatação e análise estática | gofmt, go vet, golangci-lint |
| Testes com detector de concorrência | `go test -race` |
| Testes com PostgreSQL e Redis reais | Testcontainers |
| Vulnerabilidades conhecidas em Go | govulncheck |
| Análise estática de segurança | gosec (bloqueia achados de severidade alta) |
| Segredos em todo o histórico do Git | gitleaks |
| Contrato da API | Redocly lint e conferência contrato × tipos do front |
| Front | typecheck, ESLint, `npm audit` |
| Ponta a ponta | Playwright no desktop e no celular |
| Imagens | Build multi-arquitetura (amd64 e arm64) e varredura com Trivy (falha em HIGH e CRITICAL) |
| Dependências | Dependabot |

## Testes além do caminho feliz

- **BDD em português:** 396 cenários Gherkin, executados pelo godog, que são a especificação oficial das regras.
- **Fuzzing:** 20 alvos, entre eles o parser de valores em reais, o código de acesso, as conversas pelo WhatsApp e a jornada completa ("nunca vazar o número do fornecedor").
- **Teste de mutação:** nas mudanças de segurança, o QA planta defeitos nas garantias e confere se algum teste pega cada um.

## Segurança na aplicação

- Isolamento por conta em toda rota e Row-Level Security no banco. Uma cotação de outra conta responde igual a uma inexistente, para não revelar o que existe.
- Código de uso único com limite de tentativas e bloqueio; segundo fator (TOTP) para a equipe; perfis de permissão (leitura, operador, admin).
- O contato do fornecedor só é liberado depois da escolha do comprador.
- Segredos nunca aparecem em log ou erro (tipo `Secret` que não se imprime).
- LGPD: aceite dos termos, exportação e exclusão dos dados pelo próprio usuário.
- Backups cifrados, HTTPS com Caddy e acesso administrativo só pela VPN.
