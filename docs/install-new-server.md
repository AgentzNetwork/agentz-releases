<img src="images/agentz-icon.png" alt="AgentZ" width="64" height="64">

# Install AgentZ on a new server

## Purpose

Install AgentZ on your own server with one command, sign in as the first Super Admin, turn on Microsoft or Google sign-in for each organization, and keep the server up to date. It matches the latest version of AgentZ, 27.101.1 (server, Windows and Android).

## Who it's for

The person who runs the server: an IT administrator or AgentZ partner with root access to a Linux server. Day-to-day administration after the install is covered in the [Super Admin guide](super-admin-guide.md).

## Prerequisites

- A server with Ubuntu 22.04 or newer (Debian 12 also works), with at least 2 CPU, 4 GB memory (8 GB recommended) and 20 GB free disk.
- From 26.1223.1, an Intel or AMD (x86_64) server. To check, run `uname -m` on the server: it must show `x86_64`.
- Root access (or a user with `sudo`).
- A web address for the server, such as `ai.yourcompany.com`, with a DNS **A record** pointing to the server's public IP.
- Ports 80 and 443 open to the internet in your provider's firewall, and not used by another program on the server. HTTPS certificates are issued automatically.
- An **install key** from AgentZ (see [Install keys](#install-keys-for-agentz-administrators)).
- The email address of the first Super Admin.

The install takes about 10 minutes, most of it downloading.

## Quick install

The short version, for a new server. Each step is explained in the sections below.

1. Point your web address's DNS **A record** at the server, and open ports 80 and 443.
2. On the server, run the installer. It installs the latest version:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
   ```

3. Answer its questions: **Web address**, **Other organization web addresses** (optional), **Super Admin email**, **Install key**, **Timezone**, nightly updates and, from 26.1231.1, Teams calls by agent name and a backup password.
4. When it finishes, open your web address and sign in with the Super Admin email and the temporary password from the summary (see [Sign in as the first Super Admin](#sign-in-as-the-first-super-admin)).
5. Create the first organization and connect its models (see [First steps](#first-steps)), then turn on Microsoft or Google sign-in for it.
6. Set up the apps (see [Apps for Windows and Android](#apps-for-windows-and-android)):
   - **Windows:** people download `https://<your address>/downloads/AgentZ-Setup.exe` and run it. On **Welcome to AgentZ**, they choose **Your own server** and enter your web address.
   - **Android:** people download `https://<your address>/downloads/agentz.apk` on their phone and install it. On **Welcome to AgentZ**, they choose **Your own server**, enter your web address and tap **Continue**.

## Install

1. Sign in to the server as root (or a user with sudo).
2. Run:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
   ```

3. The installer checks the server: operating system, CPU architecture, CPU, memory, disk, and that ports 80 and 443 are free. It stops with a clear message if one of them is not met.
4. It installs Docker Engine and Compose (from Docker's official repository), curl, git, jq, openssl and the DNS tools, adds 4 GB swap if the server has none, and turns on automatic security updates (without automatic reboots). It does not change the firewall.
5. Answer its questions:
   1. **Web address**, for example `https://ai.yourcompany.com`. The installer checks that the DNS record points to this server and, if it does not yet, checks again every 20 seconds until it does.
   2. **Other organization web addresses** (optional). Add one for each brand or organization that signs in at its own address, for example `https://ai.brand2.com`. Each needs its own DNS A record.
   3. **Super Admin email**. This account can manage the whole server.
   4. **Install key** (hidden while you type). It is checked against the AgentZ image registry before the install continues.
   5. **Timezone**, for example `Europe/Dublin`.
   6. **Install new releases automatically every night** (at 03:30 server time). You can also update by hand or from Settings at any time. To change it later, see [Turn nightly updates off or on](#turn-nightly-updates-off-or-on).
   7. From 26.1231.1, **Answer Microsoft Teams calls by agent name?** The installer explains: "Agents can answer Microsoft Teams calls made to them by name. It runs one more service, which uses up to 4 GB memory during calls." Yes is the default on a new server. See [Teams calls by agent name](#teams-calls-by-agent-name).
6. The installer writes the server settings to `/srv/agentz/.env` (readable by root only), downloads the latest AgentZ release, starts it with HTTPS, and waits up to 7 minutes for it to be ready.
7. It copies the Android and Windows apps to your server, so people can download them from your web address.
8. It creates the Super Admin account with a temporary password, without an organization. From 26.1231.1, it then asks "Set a backup password now, to back up everything daily?". With a password, the whole server is backed up every day to `/srv/backups/agentz` (see [Back up and restore the platform](super-admin-guide.md#back-up-and-restore-the-platform)). Until the first of those works, the database alone is backed up at 02:30 to `/srv/backups` (14 days are kept).
9. It prints a summary with the web address, the Super Admin email and the temporary password. The summary is also saved to `/root/agentz-install-summary.txt` (root only).

The installer doesn't ask for a model key. Each organization connects its own models in **Settings → Organization → Services** (see [First steps](#first-steps)); until it does, its agents have no models. A server installed before 26.1217.3 keeps the `OPENROUTER_API_KEY` already in `/srv/agentz/.env` when you update or run the installer again.

Sign-ups are closed by default: people join through invitations or through their organization's Microsoft or Google sign-in.

## Teams calls by agent name

From 26.1231.1, agents can answer Microsoft Teams calls made to them by name, on their own Microsoft 365 accounts. This runs one more service on the server. A new install asks "Answer Microsoft Teams calls by agent name?".

Memory: the service uses up to 4 GB while calls are in progress, on top of the 4 GB AgentZ needs. An agent in a call uses more as the call goes on. In a three-hour test of 26.1231.1, each call rose from about 60 MB to about 115 MB in the first half hour, then by about 10 to 13 MB an hour without levelling off. On 27.101.1, one call rose to about 140 MB in the first half hour, then stayed level until the test ended at 90 minutes. Several calls at once haven't been tested for longer than 30 minutes on that version. Leave room for this on every call you expect at once. We measured this with a stand-in for Microsoft's calling software, so check the figure during your first long real call: **Settings → Organization → Microsoft 365**, under **Teams calls to an agent's own account**, shows "Service running, … calls in use, … MB of memory". If the server has less memory, the installer warns you, for example "Teams calls can use up to 4 GB on top of the 4 GB AgentZ needs, so calls may fail or AgentZ may slow down while they run.", but carries on.

To turn it on or off later, on the version the server already runs:

```bash
sudo bash /srv/agentz/install.sh --teams-calling on
sudo bash /srv/agentz/install.sh --teams-calling off
```

- `on` first checks that the server's install key can download the Teams calling service for that version. If it can't, nothing is changed and it says why. Then it starts the service and says whether it's answering.
- Running `on` again is safe. It starts the service again if it has stopped.
- `off` stops the service.
- Updates, from the terminal or from **Settings → Updates**, keep your choice and update the service with the rest.
- If an update can't download the Teams calling service, everything else still updates and Teams calls pause: "Teams calls by agent name are paused: … Everything else continues." The next update that can download it turns Teams calls back on. To try again sooner, run `sudo bash /srv/agentz/install.sh --teams-calling on`.
- **Settings → Organization → Microsoft 365** shows whether the service is running, and the command to run when it isn't.

Then set up the calls themselves in AgentZ: see [Teams calls by name](org-admin-guide.md#teams-calls-by-name) in the Org admin guide.

## Sign in as the first Super Admin

1. Open your web address in a browser.
2. Sign in with the Super Admin email and the temporary password from the summary.
3. A new server has no organization yet, so AgentZ opens **Welcome to AgentZ** ("Create your first organization to start adding people and agents."). Enter:
   1. **Organization name**.
   2. **First Project name**.
   3. Under **Personal projects**, choose **Off** (the default: "Everyone works in the organization's Projects."), **Everyone** ("Each person who joins gets their own Personal project.") or **Chosen people** ("Only the people you turn on in Members get one."). See [Personal projects](org-admin-guide.md#personal-projects).

   Choose **Create organization**. You become the organization's owner, and AgentZ opens its first project. If it fails, you see "Could not create the organization".

   ![Welcome to AgentZ with Organization name, First Project name and Personal projects](images/install/welcome-create-organization.png)

   Below the form, open **Server settings** ("These server settings work before any organization exists.") for **Users**, **Platform defaults**, **App catalog** and **Updates**. Other `/admin` pages show **Create an organization first** ("This page belongs to an organization. Server settings are on the setup page.") with a **Create organization** button.

   ![Create an organization first, with Create organization](images/install/create-organization-first.png)
4. Open the account menu (your initial at the bottom of the sidebar) and choose **Settings → General → Security → Change password** to set your own password.
5. Open `https://<your address>/admin` to reach the Super Admin tools. This page has no link in the menus; only accounts listed as Super Admins can open it. See the [Super Admin guide](super-admin-guide.md).

AgentZ doesn't ask for a model key when you first sign in. On a new server, **Settings → Platform defaults** shows "Connect this server's Models, Voice and Memory here." You can connect the server's own connections there for organizations to fall back to, but the usual next step is to create an organization and connect its models (below).

![Platform defaults with Connect this server's Models, Voice and Memory here.](images/install/platform-defaults-setup.png)

## First steps

The Super Admin account has no organization, Personal project or assistant of its own. Each company or department gets its own organization.

1. Create the organization: the first one from **Welcome to AgentZ**, later ones as in [Create an organization](super-admin-guide.md#create-an-organization). AgentZ opens its **Settings → Organization → Services**, with "Connect this organization's Models, Voice and Memory here."
2. On the **Models** card choose **Connect**, enter a **Label**, the OpenRouter **API key** and the **Main model**, then save and choose **Test**. Connect **Voice** and **Memory** too if the organization needs them (see [Connect organization services](super-admin-guide.md#connect-organization-services)). To use the server's own models from **Platform defaults** instead, turn on **Allow platform models**; a new organization has it off.
3. Invite the person who will run the organization and make them an admin, or an owner (see [Owners](org-admin-guide.md#owners)).

If you sign in to the Android app before any organization exists, it shows **Finish setup on the web** ("You manage this AgentZ server, and it has no organization yet. Create the first one on the web: name it and its first Project, and choose who gets a Personal project."), with the `/setup` address and **Open setup on the web**. Organizations are created on the web. After you create the organization, tap **Continue** to go into the app. If there is still no organization, you see **No organization yet** ("Create one on the web first, then tap Continue again.").

![Finish setup on the web on Android, with Open setup on the web](images/install/android-finish-setup-on-web.png)

### Servers installed before 26.1218.2

On older servers, the Super Admin's first sign-in created a personal organization with an assistant called Chief. You can remove it once your real organizations are set up:

1. Create another organization first, if you haven't (see [First steps](#first-steps)).
2. Open **Settings → Users**. Under **Organizations**, find **Remove my empty Personal organization** ("The organization made when you signed up. Your default becomes another organization's Project.") and choose **Remove**.
3. **Remove your Personal organization?** says "Nothing was made there besides Chief and departments. They are deleted with it. This can't be undone." Choose **Remove organization**.
4. You see "Your Personal organization was removed." and your default becomes another organization's project.

If the organization can't be removed yet, the row says "You can't remove it yet." and why, for example "Create another organization first, so you have somewhere to go.", "You chatted there.", "It has memory or knowledge saved." or "Other things were made there."

![Settings, Users: Organizations, with You can't remove it yet.](images/install/remove-personal-organization.png)

The removal is recorded in the audit log.

## Turn on Microsoft Entra or Google sign-in for an organization

Each organization can let its people sign in with their Microsoft 365 (Entra ID) or Google Workspace account. The organization's owner or an admin sets it up; a Super Admin then allows it.

1. In the organization's identity provider, create the app registration (Entra) or OAuth client (Google). The exact steps, permissions and redirect addresses are in the [Organization admin guide](org-admin-guide.md#set-up-microsoft-entra-sign-in).
2. In AgentZ, the owner or an admin opens **Settings → Organization → Sign-in**, chooses **Set up** next to **Microsoft Entra ID** or **Google Workspace**, fills in the form and chooses **Save**.
3. A Super Admin opens `https://<your address>/admin/organizations` (**Organization sign-in**), chooses the organization marked **Waiting for approval**, and turns on **Entra sign-in allowed** or **Google sign-in allowed**.
4. People in that organization can now sign in with their work account. AgentZ syncs the user list every day.

## Give an organization its own domain

An organization can use its own address, for example `https://ai.contoso.com`, for sign-in, invitations, notifications, public links and the apps. The server's main address keeps working for every organization.

1. Point the domain's DNS `A` record at this server.
2. The organization's owner or an admin enters it under **Settings → Organization → Custom domain** (**Custom hostname**) and chooses **Apply to Caddy**. HTTPS is issued automatically the first time the domain is opened. The web server serves the domain as soon as it is saved, so it needs no `AGENTZ_ALLOWED_HOSTS` entry and no restart.
3. They add the redirect address on their domain, shown in **Settings → Organization → Sign-in**, to their Entra app or Google OAuth client. Once the domain shows **Active**, Microsoft and Google sign-in for that organization work only on its domain; the main address sends people there. Passwords and passkeys stay on the main address. See [Custom domain or the server's main address](org-admin-guide.md#custom-domain-or-the-servers-main-address).

Domains added this way are trusted for sign-in automatically. The installer's **Other organization web addresses** question is only needed for extra addresses that are not set up in the app.

## Apps for Windows and Android

The installer copies the latest apps to your server. Share these links with your users:

- Windows: `https://<your address>/downloads/AgentZ-Setup.exe`
- Android: `https://<your address>/downloads/agentz.apk`

The same files are always available from the [latest release](https://github.com/AgentzNetwork/agentz-releases/releases/latest): [AgentZ-Setup.exe](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/AgentZ-Setup.exe) and [agentz.apk](https://github.com/AgentzNetwork/agentz-releases/releases/latest/download/agentz.apk). Super Admins also find both under **Settings → Updates**.

When the app asks for a server, people enter your web address, or their organization's own domain if it has one. Both apps first open **Welcome to AgentZ** with **AgentZ platform** and **Your own server**; your users choose **Your own server**. Both apps remember the choice. Anyone who picks the platform by mistake can switch with **Change server** on the sign-in page or **Change AgentZ Server…** (Ctrl+Shift+K) on Windows, or **Use your own server** (Android). Installed apps update themselves from GitHub, not from your server. Live voice and group calls on Android need the app from 26.1218.7 or later. A Super Admin can turn them off with `LIVE_VOICE_ANDROID=0` (see [Live voice on Android](super-admin-guide.md#live-voice-on-android)). Step-by-step instructions for users are in the [Member guide](member-guide.md#install-the-windows-and-android-apps).

## Update

From 26.1223.1, AgentZ server images are for an Intel or AMD (x86_64) server only. Before you update, run `uname -m` on the server: it must show `x86_64`.

### Update from Settings

A Super Admin can update the server from AgentZ itself.

1. Open the account menu and choose **Settings → Updates**.
2. Under **Platform Updates**, choose **Check for updates**. The page shows the **Server version** and, if a newer one exists, **Release … is available**.
3. Choose **Update now**. The update starts straight away; there is no confirmation step.
4. The page shows each step as it happens: **Backing up the database...**, **Downloading the new release...**, **Restarting onto the new release...**. It reloads onto the new release when it is done.
5. If the update fails, the page shows why. The database backup it took first stays on the server, at the path the page names.

![Settings, Updates: server version 26.1223.1, Release 26.1224.1 is available and Update now](images/install/platform-updates.png)

Servers installed before this feature need one more `sudo bash /srv/agentz/install.sh --update` to set it up. Until then the page shows **Run this on the server to update it:** with that command and a **Copy** button instead of **Update now**.

### Update on the server

1. Sign in to the server as root.
2. Run:

   ```bash
   sudo bash /srv/agentz/install.sh --update
   ```

It backs up the database to `/srv/backups/agentz-pre-<release>.dump` first, then installs the latest version. It refuses to start if the new release's images are not published yet, so the running server is never left half-updated. If you turned on nightly updates, the same command runs at 03:30.

#### Update from 26.1231.1 to 27.101.1

This one update needs a second run, because the first is still done by the old installer.

1. Ask people not to use AgentZ while it updates.
2. Update as usual, from Settings or on the server.
3. On the server, keep a copy of the backup made before the update, in case a retry replaces it:

   ```bash
   sudo cp -p /srv/backups/agentz-pre-v27.101.1.dump /srv/backups/original-before-27.101.1.dump
   ```

4. Then run this, whatever the first run said. If the first run fails, it may only say "a command failed on line 209". The old installer words it that way. Your data is safe: keep the backup copy and do the second run, which explains any problem properly.

   ```bash
   sudo bash /srv/agentz/install.sh --update
   ```

5. Wait until it says AgentZ is healthy or already on the latest release. **Don't delete anything in `/srv/backups` before then.**
6. If members use API keys or AI apps they signed in, an owner or admin of each organization turns on **Members can use API keys** (see [Let members use API keys](org-admin-guide.md#let-members-use-api-keys)). Until then those stop reaching the organization.

If nightly updates are on, the server installs 27.101.1 by itself at 03:30. Do steps 3 to 6 the next morning.

#### Turn nightly updates off or on

Nightly updates are one file on the server, `/etc/cron.d/agentz-update`. `install.sh --update` never changes it, and it ignores `AGENTZ_AUTO_UPDATE`, so `AGENTZ_AUTO_UPDATE=no ... install.sh --update` leaves nightly updates on.

- **Turn them off:**

  ```bash
  sudo rm -f /etc/cron.d/agentz-update
  ```

- **Turn them on:**

  ```bash
  echo '30 3 * * * root bash /srv/agentz/install.sh --update >>/var/log/agentz-update.log 2>&1' | sudo tee /etc/cron.d/agentz-update
  ```

Running the full installer again (without `--update`) also asks "Install new AgentZ releases automatically every night at 03:30?", or reads `AGENTZ_AUTO_UPDATE` with `--yes`, and writes or removes the file. It also installs the latest version unless you set `AGENTZ_VERSION`, so don't use it to change this setting after going back to an older version.

### Go back to an older version

Going back to an older version needs the database backup taken before the update, for example `/srv/backups/agentz-pre-<release>.dump`.

First turn nightly updates off with `sudo rm -f /etc/cron.d/agentz-update` (see [Turn nightly updates off or on](#turn-nightly-updates-off-or-on)). Otherwise the server installs the latest version again at 03:30. Then restore that backup, then install the older release with `AGENTZ_VERSION` (see [After restoring a database backup by hand](#after-restoring-a-database-backup-by-hand)). Going back without that backup isn't supported.

From 26.1231.1, this matters for tickets: older versions run every ticket with the access of the agent's owner, even when another member gave it the ticket. Going back to 26.1229.1 or earlier without restoring the backup taken before the update would do that.

From 27.101.1, tickets of a deleted private workstream stay limited to the people who could see them. Older versions show them to everyone in the project, including when you delete a private workstream after going back, until you update again. Going back without restoring the backup would also open the tickets 27.101.1 kept private.

## Install a release candidate

A release candidate, for example `v26.1218.2-rc1`, is a server-only build for testing the next release on chosen servers. It is never the latest release, has no Android or Windows app builds, and is installed only when you name it.

New server:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo AGENTZ_VERSION=v26.1218.2-rc1 bash
```

The installer asks the usual questions, then installs the candidate.

Server that's already installed:

```bash
sudo AGENTZ_VERSION=v26.1218.2-rc1 bash /srv/agentz/install.sh --update
```

A Super Admin can also install a candidate from **Settings → Updates** by setting **Release channel** to **Include release candidates** (see [Release candidates](super-admin-guide.md#release-candidates)).

Good to know:

- The installer backs up the database first, to `/srv/backups/agentz-pre-v26.1218.2-rc1.dump`, and **Settings → Updates** shows the version as `26.1218.02-rc1`, labelled **Release candidate**.
- Nightly updates don't move the server off the candidate. Once the official release is out, for example `v26.1218.2`, the next update installs it.
- The app downloads the server serves stay on the release installed before the candidate.
- To go back, turn nightly updates off first (`sudo rm -f /etc/cron.d/agentz-update`), restore the backup taken before the candidate, then install the previous release with `AGENTZ_VERSION`.

### After restoring a database backup by hand

From 26.1229.1, after you restore a database backup with `pg_restore`, run `ANALYZE` as the database owner:

```bash
cd /srv/agentz && sudo docker compose -p agentz-prod exec -T postgres sh -c 'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c ANALYZE'
```

The backup doesn't carry the database's statistics. Without them some pages, such as Usage, can be slow until the database catches up by itself.

## Clean install

From 26.1231.1. Every step, start to finish, for a new Ubuntu 24.04 server at `platform.agentz.network`. Use your own web address in its place.

1. Get a server: Ubuntu 24.04, Intel or AMD (`x86_64`), at least 2 CPU, 4 GB memory (8 GB recommended) and 20 GB free disk. Note its public IP address.
2. At your DNS provider, add an **A record** for `platform` in `agentz.network` pointing to that IP address. Check it from your computer with `nslookup platform.agentz.network`: it should show the server's IP.
3. In your server provider's firewall, open ports 80 and 443 to the internet. HTTPS certificates are issued through them automatically. Make sure nothing else on the server uses them.
4. Sign in to the server as root (or a user with sudo), and check `uname -m` shows `x86_64`.
5. Run the installer. It installs the latest version:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
   ```

6. Answer its questions:
   1. **Web address**: `https://platform.agentz.network`. If DNS doesn't point to the server yet, it checks again every 20 seconds.
   2. **Other organization web addresses**: leave empty unless an organization signs in at its own address.
   3. **Super Admin email**: the first Super Admin's address.
   4. **Install key**, hidden while you type.
   5. **Timezone**, for example `Europe/Dublin`.
   6. "Install new AgentZ releases automatically every night at 03:30?": yes is recommended. You can also update from **Settings → Updates**.
   7. "Answer Microsoft Teams calls by agent name?": answer yes if agents should take Teams calls on their own Microsoft 365 accounts, and the server has the memory for it (see [Teams calls by agent name](#teams-calls-by-agent-name)). You can change this later.

   8. "Set a backup password now, to back up everything daily?": answer yes and enter a backup password of 12 characters or more, twice. Store it somewhere safe: nobody can recover it. You can also set it later in **Settings → Backups**.
7. Wait for the summary. It shows the web address, the Super Admin email and a temporary password, and is saved to `/root/agentz-install-summary.txt`.
8. Open `https://platform.agentz.network` and sign in with the Super Admin email and the temporary password. Create the first organization, then set your own password under **Settings → General → Security → Change password** (see [Sign in as the first Super Admin](#sign-in-as-the-first-super-admin)).
9. Take the first backup: open **Settings → Backups**, set the password if you didn't at install, choose **Back up now**, turn on **Daily backup**, and set up **Copy to other storage** or download the backup. Write down the **Server ID**.

## Restore a backup onto a new server

From 26.1231.1, copy the backup file to a new, unused server and run the installer with it. It installs the latest version, asks for the backup password, shows where the backup came from, and restores it. AgentZ then stays paused until you switch it on.

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash -s -- --restore /root/agentz-backup-20270101T020000Z-example.agentzbackup
```

See [Restore onto a new server](super-admin-guide.md#restore-onto-a-new-server) for every step.

## Run it again

Running the installer again is safe. It keeps the database, the encryption key and every password (a copy of the old settings is saved as `/srv/agentz/.env.bak.<time>`), and lets you change your answers, for example to add another organization web address.

From 26.1231.1, full backups hold every key the server needs, locked with the backup password (see [Back up and restore the platform](super-admin-guide.md#back-up-and-restore-the-platform)). Without them, keep a copy of `ENCRYPTION_KEY` from `/srv/agentz/.env` somewhere safe: stored credentials cannot be read without it.

## Unattended install

Set the answers as environment variables and add `--yes`:

```bash
curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh -o install.sh
sudo AGENTZ_URL=https://ai.yourcompany.com \
  AGENTZ_ADMIN_EMAIL=admin@yourcompany.com \
  AGENTZ_INSTALL_KEY=ghp_... \
  AGENTZ_EXTRA_URLS=https://ai.brand2.com \
  AGENTZ_TIMEZONE=Europe/Dublin \
  AGENTZ_AUTO_UPDATE=yes \
  AGENTZ_TEAMS_CALLING=yes \
  bash install.sh --yes
```

From 26.1231.1, `AGENTZ_TEAMS_CALLING=yes` turns on Teams calls by agent name. Without it, an unattended install leaves them off, and an unattended rerun leaves them as they are. `AGENTZ_AUTO_UPDATE=yes` or `no` turns nightly updates on or off; without it, a rerun leaves them as they are. It's read only by the full installer, never by `--update`.

Other options:

- `AGENTZ_VERSION=v26.1214.5` installs a specific release instead of the latest, and `AGENTZ_VERSION=v26.1218.2-rc1` a release candidate (see [Install a release candidate](#install-a-release-candidate)).
- `AGENTZ_SKIP_DNS_CHECK=1` skips the DNS check, for example behind a proxy.
- `--dry-run` shows what the installer would do without changing anything.

## Install keys (for AgentZ administrators)

The server images are private. Each server downloads them with its own install key, so a key can be revoked for one customer without affecting the others.

One-time setup:

1. Create a GitHub account for installs, for example `agentz-installer`, with its own email address. Turn on two-factor authentication.
2. Open each package's settings: [app](https://github.com/users/AgentzNetwork/packages/container/agentz%2Fapp/settings), [computer](https://github.com/users/AgentzNetwork/packages/container/agentz%2Fcomputer/settings) and, from 26.1231.1, [teams-calling](https://github.com/users/AgentzNetwork/packages/container/agentz%2Fteams-calling/settings). Under **Manage access**, choose **Invite**, add `agentz-installer` with the **Read** role, and accept the invitation as `agentz-installer`.

For each customer server:

1. Signed in as `agentz-installer`, go to **Settings > Developer settings > Personal access tokens > Tokens (classic) > Generate new token (classic)**.
2. Name it after the customer (for example `acme-vps`), set the expiry to 1 year, and tick only **read:packages**.
3. Copy the token (it starts with `ghp_`) and send it to whoever runs the installer through a secure channel, not email or chat.

Fine-grained tokens do not work with the GitHub container registry, so the key must be a classic token. To revoke a server's access, delete its token. To renew before it expires, create a new token and run the installer again on that server; it asks for the key only if the saved one stops working. The key is saved on the server in `/root/.agentz-install-key` (root only).

If the account name is not `agentz-installer`, set `AGENTZ_INSTALL_USER` when running the installer.

## Troubleshooting

- **Port 80 or 443 is in use**: another web server is running. Stop it (for example `systemctl disable --now apache2`) and run the installer again.
- **The DNS check keeps waiting**: the A record does not point to this server's public IP yet. Fix the record and wait; the installer checks again every 20 seconds.
- **The install key was refused**: check it was copied in full, is a classic token with `read:packages`, has not expired, and that the account has Read access on each package (app, computer and, from 26.1231.1, teams-calling).
- **HTTPS does not work**: check the DNS A record points to this server and ports 80 and 443 are open in your provider's firewall. Certificates are issued as soon as both are right.
- **Settings → Updates shows a command instead of Update now**: the server was installed before in-app updates existed. Run `sudo bash /srv/agentz/install.sh --update` once.
- **An update failed**: the page names the backup it took. Check the logs (below), then try again from Settings or run the update command on the server.
- **A person cannot sign in with Microsoft or Google**: check that a Super Admin has allowed the organization's sign-in in `/admin/organizations`, and see [Troubleshooting](org-admin-guide.md#troubleshooting) in the Organization admin guide.
- **Signing up with the Super Admin email shows Check your email or "Email verification required"**: don't sign up; sign in with the Super Admin email and the installer's temporary password. If that account isn't verified, run the installer again: its account step creates a verified Super Admin account. Either way, the Super Admin has no organization until they create one on **Welcome to AgentZ**.
- **Remove my empty Personal organization is refused**: the row says "You can't remove it yet." and why, for example "Other people belong to it." or "It has files." Create another organization first, or move or delete what is listed. If removing fails for another reason, you see "Could not remove your Personal organization".
- **Logs**: `cd /srv/agentz && docker compose -p agentz-prod logs --tail=80 api`
