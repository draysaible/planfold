[English](README.md) · [简体中文](README.zh-CN.md) · [Español](README.es.md) · **Português (Brasil)** · [日本語](README.ja.md) · [Türkçe](README.tr.md)

**planfold** transforma uma conversa de planejamento em arquivos de projeto que sua IA pode usar em todas as sessões seguintes.

Testada no **Claude Code** e no **Codex**. Também deve funcionar em [outras cinco ferramentas](#onde-funciona).

[Por que planfold](#por-que-planfold) · [Instalação](#instalação) · [Como usar](#como-usar) · [Como passar tarefas](#como-passar-tarefas) · [Atualização](#atualização) · [Bom saber](#bom-saber)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/hero-dark.png">
  <img alt="planfold: três frases de uma conversa de planejamento, cada uma ligada ao arquivo do projeto onde é guardada. As decisões vão para historia.md e visual.md; a ideia descartada vai para a seção Evitar de jogabilidade.md." src="images/pt-BR/hero-light.png">
</picture>

Primeiro você conversa com a IA sobre um projeto grande. Quando o plano está firme, roda o planfold no mesmo chat. A skill cria uma pasta de projeto com o que você decidiu, o que descartou e por quê, o que ainda está em aberto e como a IA deve trabalhar nesse projeto.

Ela foi feita para projetos que levam muitas sessões, como um jogo ou um aplicativo. Para algo pequeno não precisa: é só pedir direto.

> Esta página foi traduzida com IA. Se encontrar um erro ou algo que soe estranho, [abra uma issue](https://github.com/draysaible/planfold/issues) ou envie um pull request.

## Por que planfold?

Muitos modelos prontos para projetos com IA já vêm com as respostas preenchidas: quais arquivos criar, o que vai em cada um, quais agentes usar, quais passos seguir. Um jogo narrativo e uma loja começam do mesmo modelo. As novas IAs seguem instruções escritas bem à risca, então também podem preencher arquivos e seguir passos de que o seu projeto não precisa.

**O planfold parte do seu plano.** A IA lê o que você decidiu e escolhe os arquivos, agentes e verificações de que este projeto precisa. Antes de criar os arquivos, ela mostra a lista e você aprova.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/why-dark.png">
  <img alt="Um jogo narrativo e uma loja, montados de duas formas. Com um modelo pronto, os dois recebem os mesmos arquivos e os agentes analista, arquiteto e desenvolvedor. Com o planfold, o jogo recebe historia.md, jogabilidade.md e visual.md com agentes de modelagem e som, e a loja produtos.md, pedidos.md e pagamento.md com agentes de design e código." src="images/pt-BR/why-light.png">
</picture>

|  | Modelo pronto | planfold |
| --- | --- | --- |
| **Arquivos** | A mesma lista para todo projeto | Escolhidos a partir do seu plano |
| **Agentes** | Papéis já definidos | Escritos quando o trabalho precisa |
| **Verificações** | Os mesmos passos em toda tarefa | Só o que esta tarefa pode quebrar |
| **Quando o projeto cresce** | Você adapta o modelo | A IA sugere criar, dividir ou remover arquivos e você aprova |

O planfold também tem regras básicas, e quatro arquivos são iguais em todos os projetos: `AGENTS.md`, `CLAUDE.md`, `plan.md` e `status.md`. As regras dizem o que a IA precisa decidir e deixam a resposta com ela. Se você quer que todos os projetos sejam iguais, um modelo pronto pode servir melhor.

## Instalação

### Onde funciona

| Ferramenta | Situação |
| --- | --- |
| Claude Code (2.1.292 ou mais recente) | Testado |
| Codex | Testado. É preciso marcar a pasta do projeto como confiável |
| Cursor (Grok Build), GitHub Copilot, OpenCode, Antigravity, Kiro | Deve funcionar segundo a documentação, ainda não testado |

Você também precisa do [Git](https://git-scm.com). Um chat comum do ChatGPT ou do Claude no navegador não basta, porque o planfold cria arquivos no seu computador. Se usar em uma ferramenta ainda não testada, [conte como foi](https://github.com/draysaible/planfold/issues/new?template=tool-report.yml). Pode escrever em português.

### Peça para sua IA instalar

Cole isto na sua ferramenta de IA:

```text
Instale para mim a skill planfold de https://github.com/draysaible/planfold

1. Baixe o repositório em uma pasta temporária.
2. Leia skills/planfold/SKILL.md e me diga em duas frases o que ela faz.
3. Pergunte: "Você quer também o complemento de atualização? Quando sair uma versão
   nova, ele atualiza o planfold e, se você quiser, seus projetos com um só comando."
4. Copie a pasta skills/planfold inteira para ~/.claude/skills/planfold se você for o
   Claude Code, ou para ~/.agents/skills/planfold se for outra ferramenta. Se eu disser
   que sim, copie também skills/planfold-update ao lado dela. Se alguma pasta já
   existir, me pergunte antes de substituir.
5. Confira se todos os arquivos foram copiados e apague a pasta temporária.

Não mude nenhum outro arquivo ou configuração.
```

A ferramenta pode pedir permissões durante a instalação. Instalar só baixa este repositório, copia as skills para a sua pasta de skills e apaga o download temporário. Se o pedido for para outra coisa, pergunte o motivo antes de permitir.

Depois abra uma sessão nova e digite `/planfold` (no Codex, `$planfold`). Se aparecer na lista, está pronto.

**Prefere o terminal?** Com o [Node.js](https://nodejs.org) instalado, rode isto e escolha na lista o que instalar e em quais ferramentas:

```sh
npx skills add draysaible/planfold -g
```

Esse comando usa o instalador de código aberto [skills](https://github.com/vercel-labs/skills), que envia dados de uso anônimos. Se não quiser enviar, defina antes `DISABLE_TELEMETRY=1`.

Para instalar como plugin ou manualmente, veja a [página em inglês](README.md#install).

## Como usar

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/flow-dark.png">
  <img alt="Quatro passos: converse, digite /planfold, trabalhe e abra uma sessão nova. Os dois últimos se repetem durante todo o projeto." src="images/pt-BR/flow-light.png">
</picture>

<sub>No Codex, digite `$planfold` em vez de `/planfold`.</sub>

### 1. Converse

Abra sua ferramenta em qualquer pasta e planeje o projeto. A skill ainda não está rodando. Você pode começar assim:

```text
Quero fazer <seu projeto>. Por enquanto vamos só planejar, não crie arquivos.
Faça uma pergunta de cada vez. Avise se discordar ou se vir um jeito melhor.
```

### 2. Transforme em pasta

Quando o plano estiver firme, digite isto no mesmo chat. No Codex, digite `$planfold`.

```text
/planfold
```

Ela mostra a pasta e os arquivos que quer criar. Mude o que quiser e aprove. Um jogo narrativo pode ficar assim:

```text
Luz de Sal/
├── AGENTS.md       como a IA trabalha neste projeto
├── CLAUDE.md       aponta o Claude Code para AGENTS.md
├── plan.md         o que é, seus limites, suas fases
├── status.md       onde você parou, o que vem agora
├── historia.md     ┐
├── jogabilidade.md ├ arquivos por assunto, saem do seu plano
└── visual.md       ┘
```

Este é um desses arquivos, sem retoques, de um teste no Claude Code:

```markdown
O que o jogador faz a cada noite, como se move e o que fica de fora para manter a calma.

## Decisões

- Toda noite o jogador mantém a lâmpada acesa e lê uma carta.
- O faroleiro anda, nunca corre.

## Evitar

- Sustos repentinos: quebrariam a calma.
- Cronômetro na tela: faz a noite parecer uma tarefa.

## Perguntas em aberto

- O jogador pode sair do farol?
- Quantas noites o jogo dura?
```

Não existe uma lista fixa. Um jogo de quebra-cabeça terá `quebra-cabecas.md`; um aplicativo, talvez `telas.md`. Quando as decisões sobre um assunto novo se acumulam, o agente sugere um arquivo novo.

Se você conversa em português, o conteúdo dos arquivos também é escrito em português.

Os passos 3 e 4 são o trabalho do dia a dia. A próxima seção explica os dois.

## Como passar tarefas

Abra sua ferramenta **na pasta nova** e digite:

```text
Leia status.md e vamos começar pela próxima tarefa.
```

**Junte várias tarefas pequenas em uma mensagem.** As do mesmo tipo ficam com um só agente, então o custo de início é pago uma vez. As de tipos diferentes vão para agentes diferentes, ao mesmo tempo se uma não depender da outra.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/give-dark.png">
  <img alt="Uma só mensagem pede uma porta, uma janela, um rodapé e um rangido lento. O agente de modelagem faz os três modelos e verifica só checks/modelos.md. O de som faz o rangido e verifica só checks/sons.md." src="images/pt-BR/give-light.png">
</picture>

**Diga o que você quer e que sensação deve passar.** Deixe os passos com o agente, a não ser que algum seja importante para você.

**Uma correção pequena?** Peça logo e ao mesmo agente, que ainda se lembra da tarefa:

```text
Peça ao mesmo subagente para baixar um pouco a maçaneta. O resto fica igual.
```

**Uma tarefa nova e grande?** Passe sozinha, para um agente novo assumir. Um agente que está rodando há muito tempo relê todo o histórico a cada passo.

O agente principal abre e confere cada resultado. Quem julga a aparência e a sensação é você. As imagens que você aprova vão para `examples/`, para que os próximos subagentes vejam o que é o certo. Se a sua ferramenta não tem subagentes, o agente principal faz o trabalho.

### Quando abrir uma sessão nova

Quanto mais o chat cresce, mais difícil fica acompanhar as decisões antigas. Depois de duas ou três tarefas grandes, o agente anota as decisões, faz um commit no Git e entrega a primeira frase da sessão nova. Abra a sessão e cole a frase.

## O que as regras do projeto fazem

- O agente faz o que a tarefa precisa e para. Não acrescenta verificações, arquivos ou rodadas só por garantia.
- Se um subagente trava, o agente não repassa a mesma tarefa do mesmo jeito. Ele descobre o motivo e depois muda a abordagem ou pergunta a você.
- O agente pode iniciar subagentes sem perguntar e salva o progresso em commits do Git no seu computador. Ele não envia nada para o GitHub.
- Arquivos de trabalho grandes vão para `raw/`, fora do Git. **Faça você mesmo o backup dessa pasta.**
- Você pode mudar qualquer regra durante o planejamento ou depois, no `AGENTS.md`.

As regras completas estão [aqui](skills/planfold/assets/AGENTS.md) (em inglês).

## Subagentes mais leves

Um subagente comum carrega tudo o que está conectado antes de começar a trabalhar. O planfold faz o agente principal escrever agentes leves, só com as ferramentas necessárias. Esta é a diferença que medi com o Claude Code em um dos meus jogos:

| | Carregado antes de começar |
| --- | --- |
| Subagente comum | 67.568 tokens |
| Agente leve | 7.989 tokens |

Esse projeto tinha 12 servidores MCP conectados; seus números serão diferentes. No Codex a economia é menor: em um teste pequeno, caiu de 24.236 para 18.362.

Os detalhes da medição estão [aqui](docs/token-usage.md); como medir no seu projeto e deixar a sessão principal mais leve, [aqui](docs/claude-code.md) (em inglês).

### OpenAI e Anthropic descrevem as mesmas ideias

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/sources-dark.png">
  <img alt="Três hábitos do planfold, cada um ligado a uma fonte publicada. Regras curtas e assuntos em arquivos separados: OpenAI, fevereiro de 2026. Subagentes focados: Anthropic, setembro de 2025. Sessões novas que retomam o trabalho: Anthropic, novembro de 2025." src="images/pt-BR/sources-light.png">
</picture>

Os originais (em inglês): [Harness engineering](https://openai.com/index/harness-engineering) (OpenAI), [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) e [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) (Anthropic). Nenhuma das duas empresas criou, testou ou endossou o planfold, e a forma de combinar essas ideias é própria dele.

## Atualização

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pt-BR/update-dark.png">
  <img alt="O planfold é atualizado uma vez. Projetos novos usam as regras novas, e os que você já tem não mudam até você querer." src="images/pt-BR/update-light.png">
</picture>

<sub>No Codex, digite `$planfold-update` em vez de `/planfold-update`.</sub>

Para isso existe um complemento opcional: `planfold-update`. Se não o escolheu na instalação, repita a instalação para adicioná-lo.

Abra o projeto que quer atualizar e digite `/planfold-update` (no Codex, `$planfold-update`). Ele pergunta duas coisas, separadamente:

1. **O planfold no seu computador:** conta o que mudou e pergunta se deve atualizar. Isso só afeta projetos novos.
2. **O projeto aberto:** mostra as regras novas. Você pode aceitar todas, algumas ou nenhuma. Basta dizer "aceite a 1, pule a 2 e na 3 mantenha a minha".

Ele não muda sem perguntar as regras que você escreveu. Nunca mexe no seu plano, nos arquivos por assunto nem no projeto em si. As mudanças entram em um único commit no Git, então dá para desfazer em um passo.

Se você não aceitar nenhuma, suas regras continuam iguais. Ele só anota na última linha do `AGENTS.md` o que você pulou e faz um commit disso, para não perguntar de novo.

O que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md) (em inglês).

## Bom saber

- O planfold foi feito para rodar só quando você o chama.
- Mesmo que você apague o planfold, os projetos criados continuam funcionando, porque as regras estão na pasta de cada um.
- Esta página é um resumo. A versão mais completa e atual é a [página em inglês](README.md).

## Licença

[MIT](LICENSE)
