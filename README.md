# Cotaitens

**Plataforma de cotações B2B que conecta compradores a fornecedores da região, pelo site e pelo WhatsApp.**

🌐 Em produção (piloto): [cotaitens.com.br](https://cotaitens.com.br)

> Este repositório é a vitrine do projeto. O código-fonte é privado e posso mostrá-lo em entrevista, por compartilhamento de tela.

## O problema

Uma oficina que precisa de peças liga ou manda mensagem para vários fornecedores, espera as respostas, cobra quem não respondeu e compara preço, frete e prazo numa planilha ou de cabeça. Isso leva horas e quase sempre deixa uma oferta melhor de fora.

## A solução

1. O comprador pede o produto pelo site ou pelo WhatsApp, por texto, áudio ou foto.
2. A IA lê o pedido e devolve os dados estruturados (produto, marca, quantidade). Ela só extrai dados; quem decide são as regras de negócio.
3. A plataforma envia o pedido aos fornecedores da categoria e cobra quem não respondeu.
4. As respostas são ranqueadas por custo total, prazo, marca e validade. Quando compensa, a plataforma mostra o pedido dividido entre fornecedores, com o frete de cada um, lado a lado com "tudo num fornecedor só".
5. O comprador escolhe a oferta e só então recebe o contato do fornecedor. Cotação não é compra: a negociação continua direto entre os dois.

## Stack

| Camada | Tecnologias |
| --- | --- |
| Back-end | Go 1.26, monólito modular, arquitetura hexagonal (portas e adaptadores), máquinas de estado para as conversas |
| Dados e filas | PostgreSQL 16 (pgx, Row-Level Security, papel do app sem superusuário), Redis 7 como fila (reserva, reentrega, ordem por número) |
| Front-end | Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS 4, PWA instalável |
| API | REST com contrato OpenAPI 3; tipos do front gerados a partir do contrato; lint com Redocly |
| IA | Claude (Anthropic SDK) ou qualquer provedor compatível com a API da OpenAI (Gemini no piloto), transcrição de áudio (Whisper), leitura de fotos, fallback por regras |
| Integrações | WhatsApp (whatsmeow e WhatsApp Cloud API da Meta), Asaas (assinaturas e webhooks), Google Places, armazenamento compatível com S3, SMTP |
| Testes | TDD, BDD em português (Gherkin/godog), fuzzing, teste de mutação, Testcontainers, Playwright |
| DevOps | Docker Compose, imagens amd64/arm64, GitHub Actions, Caddy (HTTPS), Oracle Cloud (OCI Ampere), Cloudflare, Tailscale |
| Segurança | Isolamento por conta em toda rota, 2FA (TOTP) da equipe, LGPD (aceite, exportação e exclusão), backups cifrados, varredura de segredos e de vulnerabilidades no CI |

## Em números (dezembro de 2026)

| Indicador | Valor |
| --- | --- |
| Back-end em Go | ~51 mil linhas, incluindo testes |
| Testes em Go | 544 funções de teste e 20 de fuzzing |
| Cenários BDD em português | 396 |
| Testes ponta a ponta (Playwright, desktop e celular) | 35 |
| Rotas no contrato da API | 66 |
| Cards entregues | 141, em 18 etapas |

## Mais detalhes

- [Arquitetura](docs/arquitetura.md)
- [Como trabalho com IA: time de agentes e IA no produto](docs/como-trabalho-com-ia.md)
- [Qualidade e segurança: a esteira de CI](docs/qualidade-e-seguranca.md)
- [Exemplos de especificação executável (BDD em português)](exemplos/)

## Autor

**Ricardo Francini**: engenheiro de software com mais de 25 anos de experiência em sistemas de logística, fiscais (NF-e) e financeiros, do COBOL ao Go.
[LinkedIn](https://www.linkedin.com/in/ricardo-francini/) · [GitHub](https://github.com/ricardofrancini)

© 2026 Ricardo Francini. Todos os direitos reservados.
