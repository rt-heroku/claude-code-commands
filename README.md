# Claude Code Thinking Commands

A set of custom slash commands that shift Claude Code from "code writer" to "thinking partner."

## Install

**One-liner (recommended):**

```bash
curl -fsSL https://raw.githubusercontent.com/rt-heroku/claude-code-commands/main/install.sh | bash
```

**From a local clone:**

```bash
git clone https://github.com/rt-heroku/claude-code-commands.git
cd claude-code-commands && ./install.sh
```

Or manually copy any `.md` file to `~/.claude/commands/`

---

## Commands

| Command | Mode | Best for |
|---|---|---|
| `/lets-think` | Deep ideation | Starting something new, exploring a space |
| `/lets-discuss` | Casual conversation | Loose exploration, curiosity, low-stakes thinking |
| `/architect` | System design | Designing or redesigning a system before touching code |
| `/debug-hypothesis` | Systematic debugging | Diagnosing a problem without jumping to fixes |
| `/rubber-duck` | Guided self-discovery | When you need to talk it out and find your own answer |
| `/scope-it` | Feature scoping | Defining exactly what to build before building it |
| `/challenge-me` | Devil's advocate | Stress-testing a plan or idea before committing |

---

## Usage

In any Claude Code session, just type the command:

```
/lets-think
```

Claude will acknowledge the mode and ask you an opening question.

To exit a mode and go back to coding, just say:
> "Okay, let's build it" or "Go ahead and implement this"

---

## Customizing

Each command is just a markdown file. Edit them to match your stack, your team, or your current project. You can also add project-specific versions in `.claude/commands/` within any repo.
