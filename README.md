<p align="center"><img src="docs/images/banner.svg" alt="homebrew-lynxprompt" width="900"/></p>

<h1 align="center">homebrew-lynxprompt</h1>

<p align="center">
  <a href="https://www.npmjs.com/package/lynxprompt"><img src="https://img.shields.io/npm/v/lynxprompt?style=flat-square&logo=npm&label=CLI" alt="CLI version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/GeiserX/homebrew-lynxprompt?style=flat-square" alt="License"></a>
</p>

Homebrew tap for the [LynxPrompt](https://github.com/GeiserX/LynxPrompt) CLI, on macOS and Linux. The CLI copies the files that steer coding agents, such as `AGENTS.md`, `CLAUDE.md` and `.cursor/rules/`, between your projects and a LynxPrompt server. You can host that server yourself.

## Quick start

```bash
brew install GeiserX/lynxprompt/lynxprompt
lynxprompt --help
```

Use the full name for the first install. Homebrew 7 does not trust a new tap, so it refuses a bare `brew install lynxprompt`, even after `brew tap`. The install by full name also trusts the formula, so `brew upgrade lynxprompt` works from then on.

`lynxp` is a short name for the same program. The [npm page](https://www.npmjs.com/package/lynxprompt) of the CLI explains its commands.

## Related projects

- [LynxPrompt](https://github.com/GeiserX/LynxPrompt): the server and the source of the CLI
- [lynxprompt-vscode](https://github.com/GeiserX/lynxprompt-vscode): the VS Code extension
- [lynxprompt-action](https://github.com/GeiserX/lynxprompt-action): the GitHub Action
- [lynxprompt-mcp](https://github.com/GeiserX/lynxprompt-mcp): the MCP server for LynxPrompt 4.x. From 5.0.0 on, the CLI has its own: `npx -y lynxprompt mcp`

## Useful tools & discounts

If you work from the terminal on a Mac, these pair well with the LynxPrompt CLI:

- **[Raycast](https://raycast.com/?via=sergio-fernandez)** — a keyboard launcher for macOS: wrap the `lynxprompt` commands you run most in Raycast script commands and start them from the keyboard; **10% off Raycast Pro**.
- **[CashPilot](https://github.com/GeiserX/CashPilot)** — another project by the same author: a self-hosted dashboard that puts idle homelab hardware to work.
- More tools and discounts across GeiserX projects: **[geiserx.github.io/referrals](https://geiserx.github.io/referrals/)**.

<sub>Some links above may be affiliate links — if you use them, the author may earn a small commission at no extra cost to you, which helps keep this project maintained. Direct support: [GitHub Sponsors](https://github.com/sponsors/geiserx) · [Buy Me a Coffee](https://www.buymeacoffee.com/geiser).</sub>

## License

[GPL-3.0-or-later](LICENSE)
