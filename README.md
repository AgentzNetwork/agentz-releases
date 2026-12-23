<img src="docs/images/agentz-icon.png" alt="AgentZ" width="96" height="96">

# AgentZ downloads

Installers and the auto-update feed for the AgentZ apps. This repo holds release files only. Source code is private.

- Android: [agentz.apk](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/agentz.apk)
- Windows: [AgentZ-Setup.exe](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/AgentZ-Setup.exe)

On Windows, choose **AgentZ Cloud** (`platform.agentz.network`) or **Existing instance** (your organization's own address) on **Welcome to AgentZ**. Android opens on the AgentZ Cloud sign-in; for your organization's own server, tap **Use a custom server**, enter the address and tap **Save**. Both apps remember the choice. See [Install the Windows and Android apps](docs/member-guide.md#install-the-windows-and-android-apps).

## Install a server

On a clean Ubuntu 22.04+ server, as root:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
```

It installs everything, asks a few questions and needs an install key from AgentZ. See [Install AgentZ on a new server](docs/install-new-server.md).

Releases are published automatically from the AgentZ release workflows. Installed Windows apps check `latest.yml` on the latest release for updates.

## Guides

The guides match AgentZ 26.1223.1 (server, Windows and Android).

- [Install AgentZ on a new server](docs/install-new-server.md): the one-command installer, the first Super Admin, Microsoft or Google sign-in, the Windows and Android apps, updates, and install keys.
- [Super Admin guide](docs/super-admin-guide.md): server-wide tasks: platform updates, all accounts, organizations and their sign-in, the Knowledge Agent, and server defaults.
- [Organization admin guide](docs/org-admin-guide.md): members, Entra or Google sign-in and user sync, projects, agents and ownership, models, apps, knowledge sources, Artifacts folders and branding.
- [Member guide](docs/member-guide.md): signing in, the apps, chatting with agents, cards and approvals, Activity, Artifacts, workstreams, and letting agents use your computer.
- [Microsoft 365, Teams and voice setup](docs/microsoft-365-setup.md): the Entra ID app and its permissions, the Teams bot and phone or Teams calls, step by step with a test after each part.
