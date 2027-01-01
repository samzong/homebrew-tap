# Samzong's Homebrew Tap

<div align="center">
  <img src="https://brew.sh/assets/img/homebrew.svg" alt="homebrew-tap logo" width="100" />
  <br />
  <p>This is a custom Homebrew tap for my personal applications and tools.</p>
</div>

## Usage

```bash
brew tap samzong/tap
brew trust samzong/tap

brew install samzong/tap/blueprint
brew install --cask samzong/tap/mac-music-player
```

rx is distributed separately from Recall. If Recall is already installed, upgrade it before installing rx:

```bash
brew upgrade samzong/tap/recall
brew install samzong/tap/rx
```

## Available Applications

Use the package name in the second column after `samzong/tap/`.
ConfigForge requires macOS 13.5 or later. LogoWallpaper and SaveEye require macOS 15 or later.

| Application Name    | Package | Type     | Description                                                                 | Latest Version |
| ------------------- | ------- | -------- | --------------------------------------------------------------------------- | -------------- |
| Adit | `adit` | GUI App | Local macOS shell for resumable LLM web conversation entrances | v0.2.1 |
| blueprint | `blueprint` | CLI Tool | Agent-native web scaffolding | v0.5.0 |
| Combe | `combe` | GUI App | A worktree-aware terminal for Apple Silicon. Curated catalog on the left, Ghostty surfaces on the right. | v0.2.7 |
| confer | `confer` | CLI Tool | Local multi-agent rooms over MCP | v0.3.0 |
| ConfigForge | `configforge` | GUI App | Open-source SSH configuration and Kubernetes configuration management tool | v0.2.3 |
| Etui | `etui` | GUI App | Launcher, clipboard manager, and window tiling utility | v0.2.0 |
| gmc | `gmc` | CLI Tool | CLI for that accelerates the efficiency of Git add and commit | v1.0.0 |
| gofs | `gofs` | CLI Tool | Lightweight, fast HTTP file server written in Go | v0.4.1 |
| HF Model Downloader | `hf-model-downloader` | GUI App | GUI tool for downloading Hugging Face models | v0.6.5 |
| LogoWallpaper | `logo-wallpaper` | GUI App | A wallpaper application for macOS | v0.2.0 |
| Lunt | `lunt` | GUI App | Quiet menubar hub for GitHub work | v0.6.0 |
| MacMusicPlayer | `mac-music-player` | GUI App | Simple and elegant music player | v0.6.2 |
| Mailbell | `mailbell` | GUI App | Menu bar Gmail notifier | v0.0.4 |
| mdctl | `mdctl` | CLI Tool | CLI tool for managing markdown files | v0.1.2 |
| Mote | `mote` | GUI App | Menu bar app for rewriting selected text with OpenAI-compatible models | v0.1.0 |
| Prompts | `prompts` | GUI App | System-level prompt management tool | v0.1.9 |
| recall | `recall` | CLI Tool | Local-first TUI for searching AI coding session history | v1.3.0 |
| rx | `rx` | CLI Tool | Launch agent harnesses through a configured AI provider | v0.3.0 |
| SaveEye | `saveeye` | GUI App | Minimalist eye care reminder app | v1.1.0 |
| spale | `spale` | GUI App | Native reader for live Git changes and plain-text editor | v0.1.3 |

## Documentation

- `brew help`
- `man brew`
- [Homebrew's documentation](https://docs.brew.sh)

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
