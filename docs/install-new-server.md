# Install AgentZ on a new server

One command installs everything on a clean server and asks a few questions. It takes about 10 minutes, most of it downloading.

## Before you start

- A server with Ubuntu 22.04 or newer (Debian 12 also works): at least 2 CPU, 4 GB memory (8 GB recommended) and 20 GB free disk.
- A web address for it, such as `ai.yourcompany.com`, with a DNS **A record** pointing to the server's public IP.
- Ports 80 and 443 open to the internet in your provider's firewall (for example Hostinger's VPS firewall). HTTPS certificates are issued automatically.
- An **install key** from AgentZ (see below).
- Optional: an [OpenRouter](https://openrouter.ai/keys) API key, so agents have models straight away. You can add model keys later in Settings.

## Install

Sign in to the server as root (or a user with sudo) and run:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
```

The installer:

1. Checks the server: operating system, CPU, memory, disk, and that ports 80 and 443 are free.
2. Installs Docker Engine and Compose (from Docker's official repository), git, curl, jq and openssl, adds 4 GB swap if there is none, and turns on automatic security updates. It does not change the firewall.
3. Asks:
   - the web address (and checks its DNS points to this server, with a retry);
   - other organization web addresses (optional);
   - the Super Admin email;
   - the install key (hidden);
   - an OpenRouter key (optional, hidden);
   - the timezone;
   - whether to install new releases automatically every night.
4. Downloads the latest AgentZ release, starts it with HTTPS, and creates the Super Admin account with a temporary password.
5. Schedules a daily database backup to `/srv/backups` (14 days kept).
6. Prints a summary, also saved to `/root/agentz-install-summary.txt` (root only).

Sign in at your web address with the Super Admin email and temporary password, then change the password in Settings.

Sign-ups are closed by default. Invite people from Settings > Organization > Members.

## Apps

- Android: `https://<your address>/downloads/agentz.apk`
- Windows: `https://<your address>/downloads/AgentZ-Setup.exe`

Enter your web address when the app asks for a server. Installed apps update themselves from GitHub, not from your server.

## Update

```bash
sudo bash /srv/agentz/install.sh --update
```

It backs up the database first, then installs the latest release. If you turned on nightly updates, this runs at 03:30.

## Run it again

Running the installer again is safe. It keeps the database, the encryption key and every password, and lets you change your answers (for example, add another organization web address).

Back up `ENCRYPTION_KEY` from `/srv/agentz/.env` somewhere safe. Stored credentials cannot be read without it.

## Unattended install

Set the answers as environment variables and add `--yes`:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh -o install.sh
sudo AGENTZ_URL=https://ai.yourcompany.com \
  AGENTZ_ADMIN_EMAIL=admin@yourcompany.com \
  AGENTZ_INSTALL_KEY=ghp_... \
  AGENTZ_EXTRA_URLS=https://ai.brand2.com \
  OPENROUTER_API_KEY=sk-or-... \
  AGENTZ_TIMEZONE=Europe/Dublin \
  AGENTZ_AUTO_UPDATE=yes \
  bash install.sh --yes
```

`AGENTZ_VERSION=v26.1210.1` installs a specific release instead of the latest.

## Install keys (for AgentZ administrators)

The server images are private. Each server downloads them with its own install key, so a key can be revoked for one customer without affecting the others.

One-time setup:

1. Create a GitHub account for installs, for example `agentz-installer`, with its own email address. Turn on two-factor authentication.
2. Open each package's settings: [app](https://github.com/users/AgentzNetwork/packages/container/agentz%2Fapp/settings), [computer](https://github.com/users/AgentzNetwork/packages/container/agentz%2Fcomputer/settings). Under **Manage access**, choose **Invite**, add `agentz-installer` with the **Read** role, and accept the invitation as `agentz-installer`.

For each customer server:

1. Signed in as `agentz-installer`, go to **Settings > Developer settings > Personal access tokens > Tokens (classic) > Generate new token (classic)**.
2. Name it after the customer (for example `acme-vps`), set the expiry to 1 year, and tick only **read:packages**.
3. Copy the token (it starts with `ghp_`) and send it to whoever runs the installer through a secure channel, not email or chat.

Fine-grained tokens do not work with the GitHub container registry, so the key must be a classic token. To revoke a server's access, delete its token. To renew before it expires, create a new token and run the installer again on that server; it asks for the key only if the saved one stops working.

If the account name is not `agentz-installer`, set `AGENTZ_INSTALL_USER` when running the installer.

## Troubleshooting

- **Port 80 or 443 is in use**: another web server is running. Stop it (for example `systemctl disable --now apache2`) and run the installer again.
- **The install key was refused**: check it was copied in full, has `read:packages`, has not expired, and that the account has Read access on both packages.
- **HTTPS does not work**: check the DNS A record points to this server and ports 80 and 443 are open in your provider's firewall. Certificates are issued as soon as both are right.
- **Logs**: `cd /srv/agentz && docker compose -p agentz-prod logs --tail=80 api`
