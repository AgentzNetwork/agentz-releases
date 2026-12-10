# AgentZ downloads

Installers and the auto-update feed for the AgentZ apps. This repo holds release files only. Source code is private.

- Android: [agentz.apk](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/agentz.apk)
- Windows: [AgentZ-Setup.exe](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/AgentZ-Setup.exe)

## Install a server

On a clean Ubuntu 22.04+ server, as root:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
```

It installs everything, asks a few questions and needs an install key from AgentZ. See [Install AgentZ on a new server](docs/install-new-server.md).

Releases are published automatically from the AgentZ release workflows. Installed Windows apps check `latest.yml` on the latest release for updates.

## Guides

- [Install AgentZ on a new server](docs/install-new-server.md): the one-command installer, updates, and install keys.
- [Microsoft 365, Teams and voice setup](docs/microsoft-365-setup.md): the Entra ID app and its permissions, the Teams bot and phone or Teams calls, step by step with a test after each part.
