[English](README.md) · **简体中文** · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [日本語](README.ja.md) · [Türkçe](README.tr.md)

**planfold** 把你和 AI 的规划对话变成项目文件，之后的每个会话都能直接接着用。

已在 **Claude Code** 和 **Codex** 中测试。[另外五个工具](#支持哪些工具)按文档也应该可用。

[为什么选 planfold](#为什么选-planfold) · [安装](#安装) · [怎么用](#怎么用) · [怎么布置任务](#怎么布置任务) · [更新](#更新) · [值得知道](#值得知道)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/hero-dark.png">
  <img alt="planfold：规划对话中的三句话，各自连到它写入的项目文件。决定写进 story.md 和 look.md，被否决的想法写进 gameplay.md 的“避免”部分。" src="images/zh-CN/hero-light.png">
</picture>

你先和 AI 把一个大项目聊清楚。计划成形后，在同一个对话里运行 planfold。它会创建一个项目文件夹，里面写着：你决定了什么、否决了什么以及原因、还有哪些问题没定，以及 AI 在这个项目里该怎么工作。

它适合需要很多个会话才能完成的项目，比如游戏或应用。小任务不需要它，直接提要求就行。

> 本页由 AI 翻译。如果发现错误或不自然的地方，欢迎[提交 issue](https://github.com/draysaible/planfold/issues) 或 pull request。

## 为什么选 planfold

很多 AI 项目模板一开始就把答案填好了：要建哪些文件、每个文件写什么、用哪些代理、按什么步骤做。剧情游戏和商店应用用的是同一套模板。新的 AI 模型会严格遵循书面指令，所以项目并不需要的文件和步骤，它们也可能照做。

**planfold 从你的计划出发。** AI 读取你做过的决定，再选择这个项目需要的文件、代理和检查。创建之前，它会先把文件列给你看，由你确认。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/why-dark.png">
  <img alt="用两种方式搭建剧情游戏和商店应用。使用现成模板时，两者得到相同的文件，以及分析师、架构师、开发者代理。使用 planfold 时，游戏得到 story.md、gameplay.md、look.md 和建模、声音代理，商店得到 products.md、orders.md、payment.md 和设计、代码代理。" src="images/zh-CN/why-light.png">
</picture>

|  | 现成模板 | planfold |
| --- | --- | --- |
| **文件** | 每个项目都用同一份清单 | 根据你的计划选择 |
| **代理** | 预先定好的角色 | 工作需要时才编写 |
| **检查** | 每个任务走同样的步骤 | 只查这个任务可能弄坏的部分 |
| **项目变大时** | 由你调整模板 | AI 建议新建、拆分或删除文件，由你确认 |

planfold 也有基本规则，而且每个项目都有四个相同的文件：`AGENTS.md`、`CLAUDE.md`、`plan.md` 和 `status.md`。规则告诉 AI 需要决定什么，答案由它来定。如果你希望所有项目都长得一样，现成模板可能更适合你。

## 安装

### 支持哪些工具

| 工具 | 状态 |
| --- | --- |
| Claude Code（2.1.292 及以上） | 已测试 |
| Codex | 已测试。需要把项目文件夹设为受信任 |
| Cursor（Grok Build）、GitHub Copilot、OpenCode、Antigravity、Kiro | 按官方文档应该可用，尚未测试 |

你还需要安装 [Git](https://git-scm.com)。浏览器里的普通 ChatGPT 或 Claude 聊天不行，因为 planfold 要在你的电脑上创建文件。 如果你在未测试的工具上用过，[欢迎告诉我结果](https://github.com/draysaible/planfold/issues/new?template=tool-report.yml)，用中文写也可以。

### 让 AI 帮你安装

把下面这段话粘贴到你的 AI 编程工具里：

```text
请帮我安装 https://github.com/draysaible/planfold 里的 planfold skill。

1. 把仓库下载到一个临时文件夹。
2. 阅读 skills/planfold/SKILL.md，用两句话告诉我它是做什么的。
3. 问我：“要不要同时安装更新插件？有新版本时，它用一条命令就能更新 planfold，
   也可以按你的意愿更新已有的项目。”
4. 把整个 skills/planfold 文件夹复制过去：如果你是 Claude Code，
   复制到 ~/.claude/skills/planfold；如果是其他工具，复制到 ~/.agents/skills/planfold。
   如果我回答要，把 skills/planfold-update 也复制到它旁边。
   如果目标文件夹已经存在，替换之前先问我。
5. 检查所有文件都已复制，然后删除临时文件夹。

不要改动任何其他文件或设置。
```

安装过程中，工具可能会请求权限。安装只会下载这个仓库、把 skill 复制到 skills 文件夹，并删除临时下载的文件。如果它请求的是别的权限，请先问清原因再允许。

然后打开一个新会话，输入 `/planfold`（在 Codex 中是 `$planfold`）。如果它出现在列表里，就可以用了。

**更喜欢用终端？** 如果已安装 [Node.js](https://nodejs.org)，运行下面的命令，在列表里选择要安装什么、装到哪些工具：

```sh
npx skills add draysaible/planfold -g
```

这条命令使用开源的 [skills](https://github.com/vercel-labs/skills) 安装器，它会发送匿名使用数据。如果不想发送，请先设置 `DISABLE_TELEMETRY=1`。

以插件方式安装和手动安装的方法见[英文页面](README.md#install)。

## 怎么用

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/flow-dark.png">
  <img alt="四个步骤：讨论、输入 /planfold、开始工作、打开新会话。后两步在整个项目中不断重复。" src="images/zh-CN/flow-light.png">
</picture>

<sub>在 Codex 中输入 `$planfold`，而不是 `/planfold`。</sub>

### 1. 讨论

在任意文件夹打开你的工具，开始规划项目。这时 skill 还没有运行。可以这样开头：

```text
我想做 <你的项目>。现在只做规划，不要创建任何文件。
一次只问我一个问题。如果你不同意，或者有更好的办法，请直接说。
```

### 2. 变成文件夹

计划成形后，在同一个对话里输入下面的命令。在 Codex 中输入 `$planfold`。

```text
/planfold
```

它会列出准备创建的文件夹和文件。你可以随意修改，然后确认。一个剧情游戏可能会得到这样的结构：

```text
Saltlight/
├── AGENTS.md      AI 在这个项目里怎么工作
├── CLAUDE.md      让 Claude Code 去读 AGENTS.md
├── plan.md        项目是什么、边界、阶段
├── status.md      做到哪里了、下一步是什么
├── story.md       ┐
├── gameplay.md    ├ 主题文件，根据你的计划决定
└── look.md        ┘
```

下面是其中一个文件，来自在 Claude Code 中的一次试运行，未经修改：

```markdown
玩法：每晚要做的事、移动方式、节奏上的禁忌，以及玩法结构的未定问题。

# 玩法

## 决定

- 每晚玩家要让灯一直亮着，并读一封信。
- 玩家只能走，不能跑。

## 避免

- 突然惊吓：会破坏那份安静。
- 屏幕上的倒计时：会让夜晚像在完成任务。

## 未定问题

- 玩家能不能离开灯塔？
- 游戏一共有几个夜晚？
```

文件列表不是固定的。解谜游戏会有 `puzzles.md`，应用可能会有 `screens.md`。当某个新主题积累了不少决定时，代理会建议新建一个文件。

如果你用中文交流，文件内容也会用中文写。

第 3 步和第 4 步就是日常工作，下一节会一起说明。

## 怎么布置任务

在**新文件夹**里打开你的工具，输入：

```text
读一下 status.md，我们从下一个任务开始。
```

**把几个小任务放进同一条消息。** 同类任务由同一个代理完成，启动开销只付一次。不同类型的任务会交给不同的代理，互不依赖时就同时进行。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/give-dark.png">
  <img alt="一条消息同时要求做门、窗、踢脚线和缓慢的开门吱呀声。建模代理负责三个模型，只按 checks/models.md 检查；声音代理负责吱呀声，只按 checks/sounds.md 检查。" src="images/zh-CN/give-light.png">
</picture>

**说清楚你想要什么、想要什么感觉。** 步骤交给代理决定，除非某一步对你很重要。

**只是小修改？** 马上提出来，并让同一个代理去改，因为它还记得这个任务：

```text
让同一个子代理把门把手稍微调低一点，其他不变。
```

**新的大任务？** 单独布置，让一个新代理来做。运行了很久的代理，每一步都要重读自己的全部历史。

主代理会打开每个结果进行检查，外观和手感由你来判断。你认可的画面会存进 `examples/`，之后的子代理就能看到什么样才算对。如果你的工具没有子代理，主代理会自己完成工作。

### 什么时候换新会话

对话越长，之前的决定就越难记清。做完两三个较大的任务后，代理会把决定写进文件、提交到 Git，并给你新会话的第一句话。打开新会话，粘贴进去就行。

## 项目规则会做什么

- 代理做完任务需要的事就停下，不会只为保险而多加检查、文件或返工轮次。
- 如果子代理卡住了，代理不会把同一个任务原样再发一遍，而是先找出原因，再换个做法或来问你。
- 代理可以不经询问就启动子代理，并把进度提交到你电脑上的 Git。它不会推送到 GitHub。
- 大型工作文件放在 `raw/` 里，不进入 Git。**请自行备份这个文件夹。**
- 任何规则都可以在规划时修改，也可以之后在 `AGENTS.md` 里修改。

完整规则见[这里](skills/planfold/assets/AGENTS.md)（英文）。

## 更轻的子代理

普通子代理在开始工作之前，会加载所有已连接的东西。planfold 让主代理编写只带必要工具的轻量代理。这是我在自己的一个游戏项目里用 Claude Code 测到的差别：

| | 开始工作前加载的量 |
| --- | --- |
| 普通子代理 | 67,568 token |
| 轻量代理 | 7,989 token |

那个项目连接了 12 个 MCP 服务器，你的数字会不一样。在 Codex 中节省得少一些：一次小测试里从 24,236 降到 18,362。

测量细节见[这里](docs/token-usage.md)，如何在自己的项目里测量、怎样让主会话更轻见[这里](docs/claude-code.md)（英文）。

### OpenAI 和 Anthropic 也讲过同样的思路

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/sources-dark.png">
  <img alt="planfold 的三个做法，各自对应一篇公开文章。简短的规则加独立的主题文件：OpenAI，2026 年 2 月。专注的子代理：Anthropic，2025 年 9 月。能接着做的新会话：Anthropic，2025 年 11 月。" src="images/zh-CN/sources-light.png">
</picture>

原文（英文）：[Harness engineering](https://openai.com/index/harness-engineering)（OpenAI）、[Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) 和 [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)（Anthropic）。这两家公司没有开发、测试或认可 planfold，把这些思路这样组合起来是 planfold 自己的做法。

## 更新

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/zh-CN/update-dark.png">
  <img alt="planfold 只需更新一次。新项目使用新规则，已有项目保持不变，直到你决定更新。" src="images/zh-CN/update-light.png">
</picture>

<sub>在 Codex 中输入 `$planfold-update`，而不是 `/planfold-update`。</sub>

为此有一个可选插件：`planfold-update`。如果安装时没有选，重新运行一次安装就能加上。

打开想更新的项目，输入 `/planfold-update`（在 Codex 中是 `$planfold-update`）。它会分别问你两件事：

1. **你电脑上的 planfold：** 它会说明有哪些变化，再问你要不要更新。这只影响新项目。
2. **当前打开的项目：** 它会列出新规则，你可以全部采用、只选几条，或者都不要。像“要第 1 条，跳过第 2 条，第 3 条保留我的”这样回答就行。

你自己写的规则，它不会不问就改。你的计划、主题文件和项目本身，它完全不碰。所有改动在 Git 中是一次提交，不满意可以一步撤销。

如果一条都不要，你的规则保持不变。它只会在 `AGENTS.md` 的最后一行记下你跳过了什么，并提交到 Git，这样就不会再问同样的问题。

每个版本的变化见 [CHANGELOG.md](CHANGELOG.md)（英文）。

## 值得知道

- planfold 的设计是只在你调用时运行。
- 即使删除 planfold，已经创建的项目也能继续工作，因为规则就在它们自己的文件夹里。
- 本页是简要说明。最新、最详细的内容见[英文页面](README.md)。

## 许可证

[MIT](LICENSE)
