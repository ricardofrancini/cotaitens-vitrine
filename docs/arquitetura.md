# Arquitetura

Monólito modular em Go com arquitetura hexagonal (portas e adaptadores). As regras de negócio ficam em pacotes puros, sem banco, HTTP ou WhatsApp, e são testadas por cenários em português. Os casos de uso ligam essas regras às portas, e cada serviço externo entra por um adaptador que pode ser trocado sem mexer na regra.

Nada importante fica em memória: o estado vai para o PostgreSQL e o trabalho passa por filas no Redis. Por isso a plataforma aguenta reinício e roda em várias cópias sem duplicar mensagens.

```mermaid
flowchart LR
    subgraph Canais
        W[WhatsApp<br/>whatsmeow / Cloud API]
        S[Site Next.js<br/>React + TypeScript]
    end

    subgraph App["App em Go"]
        API[API REST<br/>contrato OpenAPI]
        UC[Casos de uso]
        R[Regras puras<br/>ranking, pedido, planos,<br/>contato, conversas]
        P((Portas))
    end

    subgraph Adaptadores
        PG[(PostgreSQL 16<br/>RLS)]
        RQ[(Redis 7<br/>filas)]
        IA[IA: Claude ou<br/>API compatível com OpenAI]
        WH[Whisper<br/>transcrição]
        AS[Asaas<br/>cobrança]
        GP[Google Places]
        S3[Arquivos S3]
        SM[SMTP]
    end

    S --> API --> UC
    W --> UC
    UC --> R
    UC --> P
    P --> PG & RQ & IA & WH & AS & GP & S3 & SM
```

## Decisões principais

| Decisão | Por quê |
| --- | --- |
| Regras em pacotes puros | Testar o negócio sem infraestrutura, com cenários que o dono do produto lê e aprova |
| Portas com testes de contrato | Todo adaptador (falso ou real) passa o mesmo conjunto de testes; trocar o WhatsApp não oficial pelo oficial, ou um provedor de IA por outro, é configuração |
| Conversas como máquinas de estado | O diálogo pelo WhatsApp tem estados claros (pedido, confirmação, lembrete, recusa) e resiste a mensagens fora de ordem |
| Filas no Redis com reserva | Se um trabalhador cai, a reserva vence e outro assume; as mensagens de cada número saem em ordem |
| Documentos com versão no PostgreSQL | Alterações concorrentes tentam de novo em caso de conflito, sem perder dados |
| Row-Level Security e papel sem superusuário | O isolamento entre contas também vale no banco, além do código |
| A IA só extrai dados | O LLM devolve dados num esquema fixo; quem decide qualquer ação é a regra de negócio. Uma mensagem maliciosa não consegue mandar a plataforma fazer nada |
| Contrato OpenAPI como fonte da verdade | Um teste em Go confere contrato × rotas, e os tipos do front são gerados do contrato |

## Implantação do piloto

Uma VM Ampere (arm64) na Oracle Cloud, com Docker Compose: site, app, PostgreSQL, Redis, backups cifrados e o Caddy emitindo o HTTPS. A Cloudflare fica na frente; o SSH só funciona pela VPN (Tailscale), e na internet ficam abertas apenas as portas 80 e 443.
