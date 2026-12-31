# Homebrew Tap

Custom Homebrew formulae for [mangas](https://github.com/mangas) projects.

## Setup

```sh
brew tap mangas/tap
```

## Formulas

### nit (cask, Apple Silicon)

Pull request review app for GitHub and Forgejo, as `nit.app`. Signed with Developer ID and notarized, sandboxed since 0.1.15 (its first launch moves the app's data into its container).

```sh
brew install --cask mangas/tap/nit
```

### yap (cask, Apple Silicon)

Matrix chat client, as `Yap.app` ([relay-matrix](https://git.tofus.wtf/fa/relay-matrix)). Signed with Developer ID and notarized, sandboxed since 0.1.15 (its first launch moves the app's data into its container).

```sh
brew install --cask mangas/tap/yap
```

### aerospace (cask)

[Our fork](https://github.com/mangas/AeroSpace) of the AeroSpace window manager, with a `tabs` layout. Signed with Developer ID and notarized. It replaces upstream's cask, so uninstall that one first:

```sh
brew uninstall --cask nikitabobko/tap/aerospace
brew install --cask mangas/tap/aerospace
```

### tiler (cask, Apple Silicon)

Tiling window manager, with columns of tabs, as `tiler.app`. Needs macOS 27.3. Signed with Developer ID and notarized.

```sh
brew install --cask mangas/tap/tiler
```

### mcpfile

Declarative MCP server manager for Docker-based MCP servers.

```sh
brew install mangas/tap/mcpfile
```

### pipit

Starlark script engine.

```sh
brew install mangas/tap/pipit
```

### graphctl-rs

Tools for managing Graph network subgraph deployments. Each binary is a separate formula — install only what you need.

```sh
# CLI client
brew install mangas/tap/gctl

# MCP server for AI assistants
brew install mangas/tap/gctl-mcp
```

## Supported platforms

| Platform       | mcpfile | pipit | gctl | gctl-mcp |
|----------------|---------|-------|------|----------|
| macOS ARM      | yes     | yes   | yes  | yes      |
| Linux x86_64   | yes     | yes   | yes  | yes      |
| Linux ARM      | no      | yes   | no   | no       |

macOS Intel is not currently built.

## Upgrading

```sh
brew update
brew upgrade mangas/tap/<formula>
```

Formula updates are checked every 6 hours by the Woodpecker cron `update-formulas` (`.woodpecker/update-formulas.yaml`), which opens a PR on Forgejo per tool with a newer release. To trigger a check manually:

```sh
just update-formulas
```

Or directly:

```sh
woodpecker-cli pipeline create --branch main fa/homebrew-tap
```
