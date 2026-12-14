# Como trabalho com IA

A IA aparece no projeto em duas frentes: dentro do produto e no processo de desenvolvimento.

## 1. IA no produto

- **Leitura de pedidos:** o LLM transforma uma mensagem livre ("preciso de 2 pastilhas de freio dianteiras pro Gol 2015, Bosch ou similar") em dados estruturados, seguindo um esquema fixo e com leitura estrita da resposta.
- **Áudio e foto:** áudios são transcritos (Whisper) e fotos de produto são lidas pela IA. Antes de guardar a imagem, a plataforma a refaz sem metadados.
- **Provedor trocável:** um adaptador para o Claude (Anthropic SDK) e outro para qualquer API compatível com a da OpenAI (o piloto usa o Gemini). Sem chave de IA, um leitor por regras assume.
- **Guardrails:** a IA só extrai dados e nunca decide ações. Testes de fuzzing garantem que nenhuma entrada faz a resposta ecoar o texto da mensagem ou vazar o telefone de um fornecedor.
- **Custo sob controle:** o custo de IA é medido por conta e aparece no painel da equipe.

## 2. IA no processo: um time de agentes

Desenvolvo com o Claude Code organizado como um time, cada agente com um papel, um modelo e as ferramentas que o papel pede:

| Papel | O que faz | Modelo |
| --- | --- | --- |
| Analista de negócio | Transforma o requisito em cenários Gherkin em português, com casos limite e de abuso | Haiku |
| Arquiteto | Decide onde fica cada parte, as portas e os riscos de segurança | Opus |
| Analista de sistemas | Fecha contratos, mensagens de erro e a lista de testes | Haiku |
| Desenvolvedor | Escreve os testes primeiro e o código até ficar verde | Opus |
| QA funcional | Confere se cada cenário tem um teste que falharia, além de regressão e acessibilidade | Opus |
| QA de segurança | Ataca a entrega (outra conta, injeção, concorrência, vazamento) e faz teste de mutação | Opus |

Um **gerente de projeto** (uma skill) escolhe a próxima tarefa no kanban, passa cada card pelo time e roda tarefas independentes em paralelo, cada uma no seu git worktree, juntando as branches no fim com os testes rodando a cada junção.

### Meu papel

Atuo como **dono do produto e arquiteto**: escrevo o PRD, aprovo ou troco cada decisão que os agentes registram como provisória, reviso os cenários e as entregas e decido o que vai para produção. Os agentes implementam dentro de regras que eu defino:

- **Especificação primeiro:** nenhum código sem um cenário em português que o descreva.
- **TDD obrigatório:** o teste falha antes, passa depois.
- **Contexto enxuto:** cada pasta tem um `AGENTS.md` que resume o código, para que o agente leia só o que precisa e o gasto de tokens fique previsível.
- **Esteira que não confia em ninguém:** todo commit passa pela mesma bateria de testes e varreduras de segurança no GitHub Actions, seja ele escrito por mim ou por um agente.

### Resultado

141 cards entregues em 18 etapas, de 21/11 a 08/12/2026, com 396 cenários e 544 testes, e o piloto no ar com WhatsApp e IA.
