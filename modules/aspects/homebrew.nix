{
  den.aspects.homebrew = {
    darwin = {
      homebrew = {
        enable = true;
        onActivation = {
        };

        taps = [
          #tap "acsandmann/tap"
          #tap "erickochen/purple"
          #tap "felixkratz/formulae", "https://github.com/FelixKratz/homebrew-formulae"
          #tap "neurosnap/tap"
          #tap "raine/draftmux"
          #tap "rose-pine/tap"
          #tap "tinted-theming/tinted"
        ];
        brews = [
          ## Simple, modern, secure file encryption
          #brew "age"
          ## Clone of cat(1) with syntax highlighting and Git integration
          #brew "bat"
          ## Resource monitor. C++ version and continuation of bashtop and bpytop
          #brew "btop"
          ## Get a file from an HTTP, HTTPS or FTP server
          #brew "curl"
          ## General-purpose scripting language
          #brew "php"
          ## Dependency Manager for PHP
          #brew "composer"
          ## Control the macOS dark mode from the command-line
          #brew "dark-mode"
          ## Load/unload environment variables based on $PWD
          #brew "direnv"
          ## Command-line DNS Client for Humans
          #brew "doggo"
          ## .NET Core
          #brew "dotnet"
          ## Simple, fast and user-friendly alternative to find
          #brew "fd"
          ## User-friendly command-line shell for UNIX-like operating systems
          #brew "fish"
          ## Command-line fuzzy finder written in Go
          #brew "fzf"
          ## GitHub command-line tool
          #brew "gh"
          ## Distributed revision control system
          #brew "git"
          ## Render markdown on the CLI
          #brew "glow"
          ## Open source programming language to build simple/reliable/efficient software
          #brew "go"
          ## Process manager for Procfile-based applications
          #brew "hivemind"
          ## CLI tool for sr.ht
          #brew "hut"
          ## Git-compatible distributed version control system
          #brew "jj"
          ## TUI for interacting with the Jujutsu version control system
          #brew "jjui"
          ## Lightweight and flexible command-line JSON processor
          #brew "jq"
          ## Handy way to save and run project-specific commands
          #brew "just"
          ## Lazier way to manage everything docker
          #brew "lazydocker"
          ## Simple terminal UI for git commands
          #brew "lazygit"
          ## Interpreted, interactive, object-oriented programming language
          #brew "python@3.15"
          ## CLI for the Linode API
          #brew "linode-cli"
          ## 'traceroute' and 'ping' in a single tool
          #brew "mtr"
          ## Ambitious Vim-fork focused on extensibility and agility
          #brew "neovim"
          ## Open-source, cross-platform JavaScript runtime environment
          #brew "node"
          ## Drop-in replacement for Terraform. Infrastructure as Code Tool
          #brew "opentofu"
          ## Process manager for Procfile-based applications and tmux
          #brew "overmind"
          ## SVG rendering tool and library
          #brew "resvg"
          ## TUI for reviewing diffs, files, and documents with inline annotations
          #brew "revdiff"
          ## Search tool like grep and The Silver Searcher
          #brew "ripgrep"
          ## Utility that provides fast incremental file transfer
          #brew "rsync"
          ## Powerful, clean, object-oriented scripting language
          #brew "ruby"
          ## Safe, concurrent, practical language
          #brew "rust"
          ## 7-Zip is a file archiver with a high compression ratio
          #brew "sevenzip"
          ## Editor of encrypted files
          #brew "sops"
          ## Command driven spotify player
          #brew "spotify_player"
          ## Cross-shell prompt for astronauts
          #brew "starship"
          ## Organize software neatly under a single directory tree (e.g. /usr/local)
          #brew "stow"
          ## Very fast implementation of tldr in Rust
          #brew "tealdeer"
          ## Parser generator tool
          #brew "tree-sitter-cli"
          ## Code review TUI with vim keybindings
          #brew "tuicr"
          ## Fast, keyboard-driven terminal UI for todo.txt
          #brew "tuxedo"
          ## Extraction utility for .zip compressed archives
          #brew "unzip"
          ## Generator for LS_COLORS with support for multiple color themes
          #brew "vivid"
          ## Internet file retriever
          #brew "wget"
          ## Blazing fast terminal file manager written in Rust, based on async I/O
          #brew "yazi"
          ## Zsh plugin manager
          #brew "zimfw"
          ## Shell extension to navigate your filesystem faster
          #brew "zoxide"
          ## UNIX shell (command interpreter)
          #brew "zsh"
          ## Tiling window manager for macOS
          #brew "acsandmann/tap/rift", trusted: true
          ## Open-source terminal SSH manager and SSH config editor
          #brew "erickochen/purple/purple", trusted: true
          ## A window border system for macOS
          #brew "felixkratz/formulae/borders", trusted: true
          ## Generate Rosé Pine themes
          #brew "rose-pine/tap/bloom", trusted: true
          ## Change the theme of your terminal, text editor and anything else with one command.
          #brew "tinted-theming/tinted/tinty", trusted: true
        ];
        casks = [
          ## Password manager that keeps all passwords secure behind one password
          #cask "1password"
          ## Command-line interface for 1Password
          #cask "1password-cli"
          ## Terminal-based AI coding assistant
          #cask "claude-code"
          ## Screen capturing tool
          #cask "cleanshot"
          ## API documentation browser and code snippet manager
          #cask "dash"
          ## App to build and share containerised applications and microservices
          #cask "docker-desktop"
          ## Draft GitHub, Slack and email messages with an agent
          #cask "raine/draftmux/draftmux", trusted: true
          ## Matrix collaboration client
          #cask "element"
          ## Tool to flash OS images to SD cards & USB drives
          #cask "etcher"
          ## Email client
          #cask "fastmail"
          ## Collaborative team software
          #cask "figma"
          ## Utility for customizing which browser to start
          #cask "finicky"
          ## Terminal emulator that uses platform-native UI and GPU acceleration
          #cask "ghostty"
          ## Web browser
          #cask "google-chrome"
          ## Keyboard customiser
          #cask "karabiner-elements"
          ## Free cross-platform office suite, fresh version
          #cask "libreoffice"
          ## Previewer for Markdown, MultiMarkdown and other text markup languages
          #cask "marked-app"
          ## Neovim Client
          #cask "neovide-app"
          ## Knowledge base that works on top of a local folder of plain text Markdown files
          #cask "obsidian"
          ## Control your tools with a few keystrokes
          #cask "raycast"
          ## Collection of apps available by subscription
          #cask "setapp"
          ## Instant messaging application focusing on security
          #cask "signal"
          ## Team communication and collaboration software
          #cask "slack"
          ## Animated weather effects on the desktop
          #cask "snowhush"
          ## Music streaming service
          #cask "spotify"
          ## Real time file synchronisation software
          #cask "syncthing-app"
          ## Mesh VPN based on WireGuard
          #cask "tailscale-app"
          ## Automatic time and productivity tracking app
          #cask "timing"
          ## Web browser with built-in email client focusing on customization and control
          #cask "vivaldi"
          ## Native desktop client for WhatsApp
          #cask "whatsapp"
          ## Multiplayer code editor
          #cask "zed"
        ];
      };
    };
  };
}
