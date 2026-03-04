# cmux Skill for Claude Code

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A comprehensive skill for integrating [cmux](https://github.com/manaflow-ai/cmux) terminal features into [Claude Code](https://claude.ai/code) agents.

## What is cmux?

`cmux` is a specialized terminal environment designed specifically for AI agents. It provides features like:
- **Split Panes**: Isolate subagent tasks in dedicated terminal surfaces.
- **Browser Automation**: Full API for agents to interact with web elements.
- **Notifications**: Smart alerting systems for agent workflows.
- **Topology Awareness**: Deep insight into windows, workspaces, and panes.

## What's Included

This repository provides the configuration files to teach Claude Code how to leverage `cmux` effectively.

```
.claude/
├── commands/
│   └── cmux.md          # /cmux slash command for help
└── skills/
    └── using-cmux/
        └── SKILL.md     # Main skill logic and system prompts
```

## Features Covered

- **Dynamic Workspace Management** - Claude can create and switch between workspaces.
- **Intelligent Notification Matrix** - Decides between `cmux notify` and `osascript` based on context.
- **Element-Ref Browser Control** - Simplifies complex browser interactions for the agent.
- **Surface Topology Navigation** - Allows agents to navigate and manage their own terminal environment.
- **Hook Integration** - Automatic handling of idle/permission prompts through `cmux` hooks.

## Installation

### Prerequisite

- [cmux](https://github.com/manaflow-ai/cmux) must be installed on your system.
- [Claude Code](https://claude.ai/code) CLI must be installed.

### Quick Install (Recommended)

Clone this repository and run the install script:

```bash
git clone https://github.com/hashangit/cmux-skill.git
cd cmux-skill
chmod +x install.sh
./install.sh
```

### Manual Installation

If you prefer to manually copy the files:

```bash
# Copy the skill
mkdir -p ~/.claude/skills/using-cmux
cp -r .claude/skills/using-cmux/* ~/.claude/skills/using-cmux/

# Copy the command
mkdir -p ~/.claude/commands
cp .claude/commands/cmux.md ~/.claude/commands/
```

## Usage

Once installed, Claude Code will automatically detect the skill when it's running inside a `cmux` environment (detected via `CMUX_*` environment variables).

- **Automatic Usage**: Claude will use `cmux` features to solve tasks that involve terminal management or browser automation.
- **Help Command**: Type `/cmux` within Claude Code to get a quick reference of available `cmux` features.
- **Manual Invocation**: You can explicitly ask Claude to "use the using-cmux skill" if needed.

## Updating

To update to the latest version, pull the latest changes and re-run the install script:

```bash
git pull origin main
./install.sh
```

## Uninstallation

To remove the skill and command:

```bash
./install.sh --uninstall
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
