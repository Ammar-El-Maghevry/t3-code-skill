# T3 Code skill

An agent skill that delegates coding tasks to [T3 Code](https://t3.codes) through its bundled `t3` command, with Gemini 4 Carbon as the default model.

## Install for Claude Code

```sh
git clone https://github.com/Ammar-El-Maghevry/t3-code-skill.git
mkdir -p ~/.claude/skills
cp -r t3-code-skill/skills/t3-code ~/.claude/skills/
```

T3 Code must be open and signed in to the provider. See [SKILL.md](skills/t3-code/SKILL.md) for usage and safety rules.

Tested on Linux with the T3 Code AppImage. This is an unofficial project.
