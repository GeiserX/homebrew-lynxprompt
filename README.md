<p align="center"><img src="docs/images/banner.svg" alt="homebrew-lynxprompt" width="900"/></p>

<h1 align="center">homebrew-lynxprompt</h1>

<p align="center">
  <a href="https://www.npmjs.com/package/lynxprompt"><img src="https://img.shields.io/npm/v/lynxprompt?style=flat-square&logo=npm&label=CLI" alt="CLI version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/GeiserX/homebrew-lynxprompt?style=flat-square" alt="License"></a>
</p>

Homebrew tap for the LynxPrompt CLI, which generates and syncs AI IDE configuration files (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/`) from a self-hostable platform.

## Quick start

```bash
brew install GeiserX/lynxprompt/lynxprompt
lynxprompt wizard
```

Use the full name. Homebrew 7 refuses `brew tap` followed by a bare `brew install lynxprompt` because the tap is not trusted yet; installing by full name trusts it, so `brew upgrade lynxprompt` works afterwards. Commands and options: [CLI reference](https://lynxprompt.geiser.cloud/docs/cli).

## Related projects

[LynxPrompt](https://github.com/GeiserX/LynxPrompt), [lynxprompt-vscode](https://github.com/GeiserX/lynxprompt-vscode), [lynxprompt-action](https://github.com/GeiserX/lynxprompt-action), [lynxprompt-mcp](https://github.com/GeiserX/lynxprompt-mcp).

## Useful tools & discounts

If you work from the terminal on a Mac, these pair well with the LynxPrompt CLI:

- **[Raycast](https://raycast.com/?via=sergio-fernandez)** — a keyboard launcher for macOS: wrap the `lynxprompt` commands you run most in Raycast script commands and start them from the keyboard; **10% off Raycast Pro**.
- **[CashPilot](https://github.com/GeiserX/CashPilot)** — another project by the same author: a self-hosted dashboard that puts idle homelab hardware to work.
- More tools and discounts across GeiserX projects: **[geiserx.github.io/referrals](https://geiserx.github.io/referrals/)**.

<sub>Some links above may be affiliate links — if you use them, the author may earn a small commission at no extra cost to you, which helps keep this project maintained. Direct support: [GitHub Sponsors](https://github.com/sponsors/geiserx) · [Buy Me a Coffee](https://www.buymeacoffee.com/geiser).</sub>

## License

[GPL-3.0-or-later](LICENSE)
