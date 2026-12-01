# Windows

Personal setup for my Windows machine and its WSL Ubuntu: config files, shell setup, package lists and a few notes.

## Structure

```
.
├── windows/                  # Windows-side setup
│   ├── hosts                 # hosts file that blocks distracting sites
│   ├── winget.txt            # winget installs
│   ├── msys2-ucrt64.txt      # MSYS2 UCRT64 toolchain install
│   ├── git-bash.bashrc       # Git Bash prompt and aliases
│   ├── vimrc                 # Vim settings
│   ├── ntilde/               # tiny C hotkey app: Alt+N types ñ, Alt+Shift+N types Ñ
│   ├── fonts/                # Ubuntu Mono, Nerd Font symbols (original and small) and the script that makes it
│   ├── newtab/ext/           # Edge extension that redirects new tabs to my page
│   ├── vimium-options.json   # Vimium export: search engines, key mappings, new tab URL
│   └── vscode/               # VS Code settings and keybindings
├── wsl/                      # WSL Ubuntu setup
│   ├── bashrc                # shell prompt, aliases, PATH
│   ├── packages.txt          # apt and rustup installs
│   ├── setup.sh              # configures WSL from this repo
│   ├── claude/notify.sh      # Claude Code Stop hook: Windows notification (only with claude-n)
│   └── nvim/init.lua         # Neovim config
├── agents/                   # how I work with AI agents (copy into new projects)
│   ├── AGENTS.md             # base for any repo: how I work, mindset, research, git, sessions
│   ├── skills/               # any project: planning, research, tests, audits, orchestration
│   ├── web/                  # web apps: day-one checklist, backend and frontend workflows
│   └── unity/AGENTS.md       # Unity games
├── games/
│   ├── left4dead2/           # Left 4 Dead 2 autoexec and Steam launch options
│   └── warcraft3/            # Warcraft 3 custom hotkeys
└── notes/
    ├── newtab-setup.md       # custom new tab: extension, Vimium and Edge settings
    ├── smaller-nerd-icons.md # Ubuntu Mono + smaller Nerd Font icons in Windows Terminal
    ├── unity-mcp-wsl.md      # Unity MCP server and cm (Unity Version Control) installed from WSL
    └── yt-dlp-ffmpeg.md      # download and trim YouTube videos
```
