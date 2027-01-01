<img src="images/agentz-icon.png" alt="AgentZ" width="64" height="64">

# Super Admin guide

## Purpose

This guide covers what only a Super Admin can do on an AgentZ server: update the platform and try release candidates, manage every account, allow each organization's Microsoft or Google sign-in, configure the Knowledge Agent, set up the app catalog, and set server-wide defaults such as the model and agent computers. It matches the latest version of AgentZ, 27.101.1 (server, Windows and Android).

Everything an organization's owner or admin can do inside their own organization (members, projects, agents, organization models, knowledge sources, branding) is in the [Organization admin guide](org-admin-guide.md). A Super Admin can do those things too, in any organization they belong to.

## Who it's for

The people who run the server, usually the IT administrator who installed it. There are usually one or two Super Admins per server.

## Prerequisites

- A server installed with the [installer](install-new-server.md).
- From 26.1223.1, an Intel or AMD (x86_64) server. `uname -m` on the server must show `x86_64`.
- Your email address listed as a Super Admin in `AGENTZ_ADMIN_EMAILS` in `/srv/agentz/.env` on the server. The installer's **Super Admin email** question sets it to one address.
  - To replace the Super Admin, run `sudo bash /srv/agentz/install.sh` again and enter the new address.
  - To have more than one, edit the line to a comma-separated list (for example `AGENTZ_ADMIN_EMAILS=it@contoso.example,ops@contoso.example`), then run `sudo AGENTZ_FORCE=1 bash /srv/agentz/install.sh --update` to restart the server on the same release. Running the full installer again resets the list to the single address you enter.
- A verified email address. An address in the list only counts once its account has verified it; the account the installer creates is verified already.

## Roles at a glance

AgentZ has three levels of access:

| Role | Who | Can manage |
|------|-----|------------|
| Super Admin | Verified accounts whose email is in `AGENTZ_ADMIN_EMAILS` | The whole server, plus everything in the organizations they belong to |
| Organization owner or admin | Set per organization in **Settings → Organization → Members** | Their own organization: members, projects, agent ownership and call instructions, approvals, apps, knowledge sources, sign-in, its own domain, public link rules and the Archive. From 26.1229.1, also whether agents share memory, the **Memory** map and **Usage → People** |
| Member | Everyone else | Their own account, chats, files and devices |

Only a Super Admin can:

- Open the admin pages at `https://<your address>/admin`.
- Update the server from **Settings → Updates**, and choose its **Release channel**.
- From 26.1231.1, back up the whole server from **Settings → Backups**, and download or delete backups.
- Create, suspend, expire, reset and delete any account on the server.
- Allow an organization's Microsoft Entra or Google Workspace sign-in, and manage any organization's sign-in without being a member of it.
- Configure the Knowledge Agent: its model, instructions, tools, limits and refresh schedule.
- Set the server's default model and key, the agent computer provider, and the MCP OAuth clients for everyone.
- Connect, test, rotate and disconnect each organization's Memory, Voice, Models and Image and video services, give a project its own memory, voice or models, allow the platform connection, and let members use their own keys.
- Create, import, duplicate, clone, archive and delete agents in an organization's projects, change their setup, and choose their **Owner**.
- Grant free access and review plugin submissions.
- Add local (command-line) MCP servers to agents.
- Set the server's app catalog credentials under **Settings → App catalog**.
- Sign in on any organization's own domain. Everyone else is sent to their own organization's address.

## Open the admin pages

1. Sign in with your Super Admin account.
2. Go to `https://<your address>/admin`. There is no menu link to this page.
3. Choose a section: **Users**, **Free access**, **Organization sign-in**, **Plugin submissions**, **Knowledge Agent** or **Server defaults**.

![The Admin page with its six sections](images/super-admin/admin-home.png)

If the server is several releases behind, a notice at the top of this page says how many days behind it is, with a **How to upgrade** link.

## Update the platform

From 26.1223.1, updates run only on an Intel or AMD (x86_64) server. Check with `uname -m`, which must show `x86_64` (see [Update](install-new-server.md#update)).

1. Open the account menu (your initial at the bottom of the sidebar) and choose **Settings → Updates**.
2. Under **Platform Updates**, choose **Check for updates**.
3. When **Release … is available** appears, choose **Update now**. The update starts straight away; there is no confirmation step.
4. Wait while the page shows **Backing up the database...**, **Downloading the new release...** and **Restarting onto the new release...**. The page reloads onto the new release when it is done.

![Platform Updates: server version, Update now, and the Windows and Android downloads](images/super-admin/platform-updates.png)

The same page has **Download APK** and **Download Windows (.exe)** for the apps. If the page shows **Run this on the server to update it:** instead of **Update now**, the server needs one update from the command line first; see [Update](install-new-server.md#update).

If a server on 26.1218.4 or 26.1218.5-rc1 says "Release … is not published" when the release is published, choose **Retry**. If it still fails, update once from the command line (see [Update](install-new-server.md#update)). From 26.1218.5-rc2 the updater is fixed, and later updates from **Settings → Updates** work.

From 27.101.1, an update counts as done only when the server is healthy on the new version with all its services running. If it fails, the page says what happened and where the database backup is. Choose **Try again**, or run the same command on the server again.

### Live voice on Android

From 26.1218.7, the Android app places live voice calls and joins group calls. Live voice on Android is on by default and needs the app from 26.1218.7 or later; older app versions place standard calls. To turn it off for Android only:

1. On the server, add exactly `LIVE_VOICE_ANDROID=0` to `/srv/agentz/.env`. Other values, such as `false` or `off`, don't turn it off.
2. Run `sudo AGENTZ_FORCE=1 bash /srv/agentz/install.sh --update`. It backs up the database, installs the latest version and restarts AgentZ with the new setting. Without `AGENTZ_FORCE=1`, a server already on the latest release stops at "already on the latest release" and the setting isn't applied.

While it's off, Android calls are standard calls, and joining a group call on Android says "Group calls aren't available in this app yet." The web and Windows apps aren't affected. To turn it back on, remove the line and run the same command.

<a id="live-voice-in-meetings"></a>

### Meetings on the server

From 26.1223.1, each organization connects its own Recall.ai account, and turns meetings and live voice in meetings on or off, in **Settings → Organization → Services → Meetings**. Owners, admins and Super Admins can change it. Each organization's recordings and transcripts are billed to its own Recall account. See [Meetings](microsoft-365-setup.md#411-meetings) in the Microsoft 365 setup playbook.

Server-wide fallback: the server's own Recall account in `/srv/agentz/.env` still serves organizations that haven't saved their own, for the Spaces it covers:

- `MEETING_PROVIDER=recall`, with `MEETING_API_KEY`, `MEETING_WEBHOOK_SECRET` and `MEETING_REGION`.
- `MEETING_SPACE_IDS`: the Space IDs it covers, separated by commas, or `*` for all.
- `MEETING_LIVE_VOICE=true` (exactly `true`) turns on live voice in meetings for the server's account. An organization's own account uses its own switch instead.

Apply a change with `sudo AGENTZ_FORCE=1 bash /srv/agentz/install.sh --update`. Once an organization saves its own account, or turns **Meetings** off, the server's account and its calendar connection stop serving it.

Saved Recall keys are encrypted with `ENCRYPTION_KEY`. If you change `ENCRYPTION_KEY`, every organization's saved Recall key stops working and must be saved again, and, unless `MEETING_SIGNING_KEY` is set, open meeting camera links and calendar sign-ins stop working too.

Each agent's live session stays open for the whole meeting and is billed per minute, about $5.55 an hour per agent with Recall.ai (an estimate from public prices at [xAI](https://docs.x.ai/developers/pricing) and [Recall.ai](https://www.recall.ai/pricing); see [Live voice in meetings](microsoft-365-setup.md#live-voice-in-meetings)).

### Release candidates

A release candidate is a server-only build of the next release, for example `26.1229.01-rc1`, for testing on chosen servers before the release itself is published. It has no Android or Windows app builds, so the apps stay on the official release.

1. Open **Settings → Updates**.
2. Under **Release channel**, change **Official only** (the default) to **Include release candidates**. The page says "Release candidates are server-only builds for testing a release before it is published. They have no app builds, so the Android and Windows apps stay on the official release. Nightly updates always install official releases."
3. Choose **Check for updates**. Each published candidate newer than both your server and the latest release is listed, labelled **Release candidate**, with its date and **Release notes**.
4. Choose **Install** and the version, for example **Install 26.1229.01-rc1**. The update runs as usual: database backup, health check, and rollback if it fails.

![Settings, Updates: Release channel set to Include release candidates, with 26.1225.1-rc1 listed](images/super-admin/release-channel.png)

Good to know:

- The release channel is server-wide, and each change is recorded in the security audit log.
- Nightly updates and `install.sh --update` never install a candidate on their own. A server on a candidate stays on it until a newer official release is out, then moves to it with its next update.
- When you've finished testing, set the channel back to **Official only**. This stops the list. It doesn't move the server off a candidate.
- To go back to the previous release, restore the database backup taken before the candidate, then install the previous release with `AGENTZ_VERSION`. A candidate's database changes are already applied, so there is no direct downgrade.
- While the server runs a candidate, the Updates page says so, and the app downloads it serves stay on the release installed before it.
- Only servers set up with the installer can install a candidate from Settings. To install one from the command line, see [Install a release candidate](install-new-server.md#install-a-release-candidate).

## Set up the app catalog

The app catalog is the set of apps that agents on this server can connect to. It comes from Composio, Pipedream and DigitalOcean, and you enter their credentials in Settings. Only Super Admins see this page, on the web and Windows apps.

1. Open **Settings → App catalog**. Each provider has a group with a link to its site.
2. Enter the provider's credentials and choose **Save**:
   - **Composio**: **API key**.
   - **Pipedream**: **Client ID**, **Client secret**, **Project ID** and **Environment** (**Production** or **Development**).
   - **DigitalOcean**: **Action Gateway token**.
3. Choose **Test connection**. The status reads **Connected**, **Failing** (with the last error) or **Not configured**, with when it was last checked.
4. Check the app summary, for example **812 apps available**. Some Composio apps stay hidden until you add your own sign-in setup for them in Composio (for example Shopify or X).

A saved key shows only its last four characters, for example **•••• 1234**. Use **Replace** to enter a new one or **Remove** to delete it ("Remove the Composio credentials?"). The footer shows who last changed it and when.

Changes apply without a restart: at once on the server, and within about 10 seconds for agents' runs. Saving or replacing a key reloads the app list. Choose **Refresh app list** to clear the one-hour cache everywhere.

![App catalog: Composio connected, with its app list](images/super-admin/app-catalog.png)

If a provider shows **Set by the server's environment**, its keys come from the server's environment file and are read-only here. Edit them on the server and restart to change them.

### Choose which apps the server offers

1. In **Settings → App catalog**, find **Available apps**. It reads **All apps**, **Only N apps** or **All apps except N apps** (shown as **Currently:** while you choose).
2. Choose **Choose apps** and pick **All apps** (the default), **Only these** or **All except these**.
3. Use **Search apps** and tick the apps. Chosen apps are listed first, and the list shows, for example, **Showing 20 of 812 apps**. Apps without a logo show their first letter.
4. Check the line above **Save**, for example "Saving will offer only 12 apps. Every other app will be hidden." or "Saving will block 3 apps. Their existing connections will stop working.", then choose **Save**.

Blocked apps disappear from every organization's **Integrations** catalog and from agents' tools. Existing connections stay listed, marked **Blocked by your server administrator**, and stop working until the app is allowed again. Organizations can only narrow this list further for their members.

## Group chats across the server

As a Super Admin you see every group chat on the server, including those limited to chosen people.

1. In the sidebar, open **Group chats**. Filter by **Organization**, **Project**, **Visibility** and **Includes me**, or use **Search group chats**.
2. Choose a chat to read it. It opens read-only with a **Viewing as admin** bar. To post, choose **Join this chat** and confirm with **Join**; members see that you joined as an admin.

See "Group chats" in the [Organization admin guide](org-admin-guide.md) for screenshots.

Each time you open a restricted chat you aren't listed in, the audit log records a `chat.admin_viewed` event, and the chat's header tells its people **Admins can view this chat**.

## Read conversations

Super Admins have the same page as organization admins at **Admin → Conversations**, with an extra organization filter: pick an organization and a member, then filter by **Agent**, **From** and **To**. Chats open read-only, and each one you open is recorded in the audit log. See "Read a member's private chats" in the [Organization admin guide](org-admin-guide.md).

## Boards

On any organization's project Boards you can do what its owners and admins do: you see every ticket, including those in private workstreams, you can archive and restore any ticket, and you can set a project's ticket prefix before its first ticket. You can also change the organization's **Who can archive tickets** setting in **Settings → Organization → Apps and branding → Board**. See [Board](org-admin-guide.md#board) in the Org admin guide.

## Manage users

1. Open **Settings → Users** ("Every account on this server."). It shows the same list as **/admin → Users**.
2. To create an account:
   1. Enter the **Email** and, optionally, the **Name**.
   2. Choose an **Organization** to add the person to, or **None (personal project only)**. Only organizations you own or administer are listed.
   3. Leave **Temporary password** blank to generate one, or type one of at least 16 characters.
   4. Optionally set an **Account expiry** date; the account is suspended automatically on that date.
   5. Choose **Create user**, then **Copy login** and send the details to the person through a secure channel.
3. To change an existing account, use the buttons on its row:
   - **Add to org…** adds a person without an organization to one of yours.
   - **Reset password** issues a new temporary password.
   - **Suspend** blocks sign-in and ends the person's active sessions at once. **Unsuspend** restores it.
   - The **Account expiry** date sets or clears an automatic suspension date.
   - From 27.101.1, **Reset password**, **Suspend** and **Delete** are in the row's **…** menu.
   - **Delete** permanently removes the account and all of its sessions, projects, agents, chats, files, secrets and computers. This cannot be undone.
4. Use **Filter by name or email…**, **All statuses**, **All organizations** and **Any expiry** to find accounts.

![Users: create an account and manage existing ones](images/super-admin/users.png)

#### Change someone's organization or role

From 27.101.1, each organization on a person's row shows their role there: **Owner**, **Admin** or **Member**. If you're an owner or admin of that organization, choose the role to open its menu:

- **Make owner**, **Make admin** or **Make member** changes the role.
- **Move** adds the person to another organization, as a member unless you choose otherwise, and takes them out of this one. You must run both organizations.
- **Remove** takes them out of the organization. They lose access at once.

The confirmation says what happens to the person's projects, agents, chats and connections. The last owner can't be demoted, removed or moved. If a row says "Removal not finished. They have no access.", choose **Finish removal**. Both organizations' activity logs record a move.

If your directory makes someone an admin through a group, they can become an admin again at their next sign-in or sync.

People who sign in with their organization's Microsoft or Google account are created automatically; you do not need to create them here.

Org owners and admins can also add and manage accounts for their own organization in **Settings → Organization → Members** (see the [Org admin guide](org-admin-guide.md#add-and-manage-users)). Only you can delete an account.

## Create an organization

An organization holds a company's or department's members, projects, agents, models and sign-in. Anyone who manages settings can create one; the creator becomes its owner. As Super Admin you typically create the organization for a new customer and then hand it over.

A Super Admin never gets a personal organization, Personal project or assistant. On a new server, you create the first organization from **Welcome to AgentZ** with its name, its first project's name and its **Personal projects** setting (see the [install guide](install-new-server.md#sign-in-as-the-first-super-admin)). Later organizations can be created from **Settings → Users**: under **Organizations**, choose **Create organization** ("A new organization with you as its owner, and its first Project."). The same form opens, titled **Create organization** ("A new organization, with you as its owner.") with a back arrow. You can also use the menus below. On a server installed before 26.1218.2, you can remove the personal organization made at your first sign-in with **Remove my empty Personal organization** (see the [install guide](install-new-server.md#servers-installed-before-2612182)).

1. At the bottom left of the sidebar, choose your name to open the account menu.
2. Point to or choose the organization row (the building icon with the current organization's name). The organization menu opens beside it.
3. Choose **+ New organization**.

   Or open **Settings → Organization**, choose the **…** menu and choose **New organization**. On Android, open **Settings → Organization**, choose **…** (**Organization options**) and choose **New organization**.

   ![Settings, Organization: the … menu with New organization](images/super-admin/org-options-menu.png)

4. Enter a **Name** and choose **Create**. AgentZ moves you into the new organization and opens **Settings → Organization → Services**, with "Connect this organization's Models, Voice and Memory here." at the top. There is no model-key step.
5. Connect **Models** (see [Connect a service](#connect-a-service)), or turn on **Allow platform models**. Until one of them applies, the organization's agents can't reply.

   ![A new organization's Services with the setup banner](images/super-admin/new-organization-services.png)

6. Open **Settings → Organization → Members** and invite the person who will run it. After they join, open the **…** menu on their row and choose **Make admin**, or make them an owner and step down with **Transfer ownership** (see [Owners](org-admin-guide.md#owners)).

![Create organization](images/super-admin/new-organization.png)

A new organization starts with no agents and empty **Services**. **Personal projects** start **Off**: members join the organization's shared project. Owners and admins can change this later (see [Personal projects](org-admin-guide.md#personal-projects)). A Personal project never gets an assistant automatically; it opens empty, with **New agent**.

An organization can have several owners. As Super Admin you can make anyone an owner or remove the owner role, but never from the last owner.

## Create and configure agents

In an organization's projects, only a Super Admin creates, imports, duplicates, clones, archives and deletes agents, and changes their setup. Org admins can transfer agents and edit their **Call instructions**. In personal projects, people manage their own agents as before.

From 26.1218.6, you and the organization's owners and admins with a seat in a project can also create a project's agents from a spreadsheet in **Settings → Organization → Agent roster**, and export them. See the org-admin guide's [Import agents from a roster](org-admin-guide.md#import-agents-from-a-roster).

1. Choose **+** at the top of the sidebar and **New agent**. Choose a name and, if offered, a template.
2. Under **Owner**, choose who the agent acts for. It defaults to your name with **(you)** and lists the project's members (guests can't own agents). The person you choose is notified, and the audit log records it as for a transfer. **Owner** also appears in **Agent templates** (above the sample) and in **Import an agent** (under **Name**). It is hidden in personal projects and isn't in the Android app yet. Anyone else who tries to choose an owner sees "Only your platform administrator can choose who owns a new agent."
3. Open the agent's chat and choose its name at the top to open the agent panel.
4. Under the agent's name, choose **Add a title** and enter a short role, for example "Sales Manager" (up to 60 characters). Press Enter to save; to change it later, choose the title (**Edit title**). The title shows under the agent's name in the sidebar and in its profile on Android, in place of the last message, which moves to the row's tooltip. In an organization's projects only a Super Admin can set it; everyone else sees it read-only.

   ![Add a title under the agent's name](images/super-admin/agent-title-empty.png)

   ![The title Sales Manager under the agent's name](images/super-admin/agent-title.png)

   ![An agent's title under its name on Android](images/super-admin/android-agent-title.png)

5. Under **Settings**, set:
   - **Model** and **Thinking** level. From 26.1223.1, for an OpenRouter model that isn't in AgentZ's built-in catalog, **Thinking** offers the levels OpenRouter publishes for that model, for example Low, High and Max for mistralai/mistral-5-flash, and the agent runs at the level you saved, for its main model and its fallback models. Models in the catalog keep their own levels. If the model list can't be read, the saved level is left as it is. **Model** shows the organization's model, for example "Organization default (Grok 4.3)", unless you pick another. **Organization default** is first; below it are every model the organization's key can use, with **Search by name or ID**, and **Enter model ID** for one that isn't listed. The agent's **Voice** has the same search and **Enter Voice ID**. On Android, **Chat settings → Model** and **Fallback models** show the same list with **Search**, each model's context and price, **Enter model ID** and **Refresh** ("The list comes from the key and refreshes every hour."). On Android, a Super Admin's **Voice** picker lists **Organization default** and the key's voices, with **Enter Voice ID** and **Search ElevenLabs library**. The library search takes a name or description, an accent, a language and a **Gender**; tap **Add** on a voice to copy it into the organization's ElevenLabs account and pick it. In the organization's shared projects, only Super Admins see the voice picker and the library.

![An agent's Voice picker on Android, with Enter Voice ID and Search ElevenLabs library](images/super-admin/android-voice-picker.png)

![Search ElevenLabs library on Android: Irish voices, each with Add](images/super-admin/android-voice-library.png)

   - **Fallback models**: the models the agent uses when its main model is unavailable. By default it follows the organization's list, shown read-only, for example "Organization default (Claude Sonnet 5)". Choose **Customize** to set the agent's own list: up to 5 models from the same provider as the main model. Use **Add a fallback model**, which shows the same rows as **Model**, reorder with the up and down arrows, and remove a model with **×**. **Use organization default** goes back to the organization's list. Only a Super Admin sees **Customize**. Personal projects are unchanged.
   - **Notifications** for when it finishes or needs input.
   - **Own computer**: off uses the project's Team computer; on gives the agent a private computer.
   - **Instructions**: what the agent does and how. **Instruction history** lets you restore an earlier version.
   - **Tools**: turn individual tools on or off.
   - **Voice**, **Call instructions** and **How other agents see it**. In an organization's projects, the **Voice** picker offers **Organization default** or **Platform default** (with the voice's name, for example "Organization default (Bella)"), or says "Voice isn't set up for this organization" when no voice connection applies. Personal projects show **Account default**.
6. Changes save as you make them.

If the organization has no models, **New agent** and the agent panel warn "This organization has no models set up, so agents here can't reply yet." Choose **Connect Models in Services** to open **Services**. Other people see the same warning ending "Ask a Super Admin."

![New agent with the no-models warning and Connect Models in Services](images/super-admin/new-agent-no-models.png)

![Agent settings: model, thinking, notifications and instructions](images/super-admin/agent-settings.png)

![Fallback models following the organization default, with Customize](images/super-admin/fallback-models-org-default.png)

![A customized list of three fallback models, with Use organization default](images/super-admin/fallback-models-customized.png)

When the main model fails and a fallback answers, the reply shows "Answered by fallback:" and the model's name, for example "Answered by fallback: Claude Sonnet 5". The agent then skips the main model for 5 minutes and tries it again; if it fails again, it waits another 5 minutes, until it recovers. The wait applies to that connection and model across all servers, only when the agent has a fallback, and not for errors caused by a single request. The agent's activity shows "Main model skipped (cooling down until" and the time.

Other actions are in the agent's right-click menu in the sidebar: **Pin**, **Move to**, **Mark as Unread**, **Snooze**, **Edit Profile**, **Duplicate**, **Clone…** (copies its setup to another project or section; chats, files and routines stay behind), **Transfer ownership…**, **Export chat**, **Clear shared chat** (previously **Clear conversation**; it empties the agent's shared chat and keeps the chat), **Archive**, **Delete all my private chats with** and the agent's name (only your own private chats), and **Delete agent**. Nobody, including a Super Admin, can delete someone else's private chats. **Clear shared chat** is only for Super Admins and organization owners and admins; members don't see it. Super Admins can also delete any message in shared and group chats, and see each agent's **External calls** chat (see the Org admin guide).

![An agent's right-click menu with Clear shared chat, Delete all my private chats and Delete agent](images/super-admin/agent-menu.png)

### Departments

You can manage departments in any project (see [Group a project's agents into departments](org-admin-guide.md#group-a-projects-agents-into-departments) in the Org admin guide).

1. Open **Settings → Departments**. It opens on the project you're working in, headed **Departments for** and the project's name.
2. To manage another project, choose it in the **Project** switcher next to the heading. It lists the projects you manage, shown as the project's name **in** the organization's name when they're in different organizations.

Tip: Super Admins with a Personal organization: check the Project name before adding departments.

## Connect organization services

Each organization has its own connections for **Memory**, **Voice**, **Models** and **Image and video**. Only a Super Admin can connect, change, test or remove them, and only a Super Admin can change the switches below. Org owners and admins see them read-only, except **Memory between agents** (see [Memory between agents](#memory-between-agents)), and members can't open **Services**. Anyone else who tries sees "Only a Super Admin can change this organization's services."

### Connect a service

1. Open **Settings → Organization** for the organization and choose **Services**. There is one card per service.
2. On a card, choose **Connect**. Enter a **Label** and the **API key**. The Models form names its **Provider**, OpenRouter, with the hint "Use an OpenRouter API key (sk-or-…) and OpenRouter model IDs, for example x-ai/grok-4.3." Then save.
   - For models, after you type a new key, choose **Find models**. Then pick the **Main model** from the list of models the key can use. Type in **Search by name or ID** to narrow it; each row shows the model's name, its ID, its context (for example **256K context**) and its price (for example **$3 / $15 per 1M tokens**). If nothing matches, you see "No matching models". **Refresh** reloads the list, which is otherwise kept for an hour.
   - **Fallback models** ("Tried in this order when the main model fails."): choose **Add a fallback model** and pick from the same list. Use the up and down arrows to change the order, and **×** to remove one. With none, the card says "No fallback models. If the main model fails, the run stops."
   - **Image** and **Video** models: the lists show only models that make images or video.
   - If a model isn't listed, choose **Enter model ID**, type it and choose **Add**. **Choose from list** goes back to the list.
   - If the list can't load, you see "Couldn't load the models:" and the reason. A key with no models shows "This key has no models. Enter a model ID instead."
   - For voice, after you enter an ElevenLabs API key, choose **Find voices** and pick one under **Voice** ("Choose a voice") instead of copying a **Voice ID**. The key is sent to the server for that one search. If it finds none, you see "This key has no voices. Enter a Voice ID instead." The list has search, and **Enter Voice ID** for a voice that isn't listed; an ID that isn't in the list gets a warning but still saves. **Search ElevenLabs library** finds voices by name, accent, gender and language; picking one adds it to the account and chooses it.
3. Choose **Test**. **Status** shows **Working**, **Failing** or **Not tested yet**, with when it was last tested.

![Services: one card per service, with connection and status](images/super-admin/organization-services.png)

![Connect Models: Main model xAI: Grok 5 and two fallback models in order](images/super-admin/organization-services-connect.png)

![Connect Voice: Find voices and the Voice list](images/super-admin/organization-services-voice-picker.png)

Each card's **Connection** row shows the provider, the label, the last four characters of the key (for example "•••• 1234") and, for models, the **Main**, **Fallback**, **Image** and **Video** models. The footer shows who changed it last and when.

### Give an organization its own apps account

Available from version 26.1217.4. The **Apps (Composio)** card gives an organization its own Composio account for connected apps, instead of the server's **Settings → App catalog** key.

1. In **Settings → Organization → Services**, find **Apps (Composio)** and choose **Connect**.
2. Enter a **Label** (optional) and the Composio **API key**, then choose **Connect**. A key that is too short shows "Paste the Composio API key."; a key Composio refuses shows "Composio rejected that key."
3. Choose **Test**. **Status** shows **Working** with **Last tested** and the time.
4. **Allow platform apps** lets the organization use the server's app catalog key when it has no connection of its own ("The platform's apps use the server's Settings › App catalog key. With the organization's own key, people's app connections are made in its own apps account and only work in this organization."). It is off for new organizations and on for organizations that existed before 26.1217.4.

Good to know:

- A project uses its organization's key, then the platform key if **Allow platform apps** is on, and otherwise has no Composio apps. People then see "This organization hasn't set up apps. Ask a Super Admin."
- Every app connection remembers the account it was made in and is used only with that account, never across organizations. On the platform key, a person's own connections follow them to every organization that allows platform apps. With an organization's own key, members' connections are made in that organization's account and work only there.
- When an organization switches account, existing connections show "Reconnect needed (organization changed its app account)" and stop being used until the person connects again. Nothing is deleted.
- The server's **Available apps** choice and the organization's **Apps members connect themselves** still apply.
- Connecting, rotating and disconnecting are recorded as **org.service.changed** with the service **apps**, never with the key.

![Apps (Composio): connected, with Allow platform apps](images/super-admin/organization-apps-composio.png)

### Change or remove a connection

- **Edit**: change the label or settings. The form opens with the saved settings.
  - **Memory** (Hindsight): from 26.1218.5, leave **API key** blank to keep the current key. You must enter the key again if you change the server (cloud or self-hosted), the self-hosted address or the recall banks. Before 26.1218.5, a blank key was refused and the edit form opened with the default settings.
  - **Models**, **Image and video** and **Voice**: from 26.1218.5, leave **API key** blank to keep the current key, as long as the provider stays the same. If a choice moves to another provider, enter that key. A **Voice** edit also keeps its saved speech model. Before 26.1218.5, a blank key on these cards removed the stored key (Models, Image and video) or was refused (Voice).
- **Rotate key**: enter the **New API key**. The provider and settings stay the same.
- **Disconnect**: remove the connection. The feature is off for the organization unless a fallback applies (see below).

Keys are stored per organization and never shown again after you save them. Every change is recorded in the audit log as **org.service.changed**, with who made it, the service and the provider, but never the key. Deleting an organization removes all of its service keys.

### Allow the platform connection

Each card has a switch, for example **Allow platform memory** or **Allow platform voice**. When it is on, the server's own connection (see [Set platform defaults](#set-platform-defaults)) stands in when the organization has none. It is off by default, except **Models**, which stays on for organizations that already run on the server's models.

For memory, AgentZ warns: "Memories will be stored in the platform's provider account, not the organization's."

![Allow platform memory, with its warning](images/super-admin/organization-services-platform-fallback.png)

### Let members use their own keys

Under **Members' own keys**, turn on **Members may use their own keys** ("Lets members connect their own key for their own runs. Off by default."). When it is on, a member's own key applies only to their own runs in this organization, and members can keep their own models or voice for a project.

![Members' own keys](images/super-admin/organization-services-personal-keys.png)

A member's own model key is used only for their own requests and for schedules and routines they created, never for someone else's request or in group chats. In an organization shared with others, replies in team chats and knowledge building always use the organization's models. See "Your personal keys and tools" in the [Member guide](member-guide.md#your-personal-keys-and-tools).

### Agent models for org admins and members

Two organization settings control who can change and see agents' models. Both are **Off** by default, and only a Super Admin can change them. Owners and admins see them read-only, as **On** or **Off**.

1. Open **Settings → Organization → Services** and find **Agent models**.
2. **Org admins can change agent models** ("Lets owners and admins choose an agent's model and backup models in the organization's Projects. The rest of an agent's setup stays with your platform administrator. Off by default."). When it is on, owners and admins can change an agent's model, fallback models and thinking level in the organization's shared projects, using the same searchable lists, on the web and on Android. Its instructions, tools, voice and creating agents stay with Super Admins.
3. **Show agent models to members** ("Lets members see which models agents use, including on fallback replies. Owners and admins always see them. Off by default."). When it is off:
   - members don't see an agent's model or fallback models anywhere. On the web, a member's agent panel has no **Settings** section in any case; on Android, their **Chat settings** has no **Model** section;
   - members don't see the Project's default model either, unless it runs on their own key;
   - a reply from a fallback model shows only **Fallback reply**, with "The main model was unavailable" or "The main model couldn't take this request" as the reason.

Owners, admins and Super Admins always see every model. If a change can't be saved, you see "Could not change the agent model settings".

![Services: the Agent models group, with Org admins can change agent models and Show agent models to members both Off](images/super-admin/organization-services-agent-models.png)

In a member's own Personal project, these settings don't apply while **Members can create agents in their Personal project** is on: the member sets up their agents there and can pick any model from the organization's **Models** key. That choice is theirs. See [Who sets up agents there](org-admin-guide.md#who-sets-up-agents-there).

Changes to an agent's model are recorded in the audit log, with who changed it, when, and the old and new model.

### Memory between agents

From 26.1229.1, the **Memory** card in **Settings → Organization → Services** has **Memory between agents**: **Isolated** ("Each agent uses only its own memory.") or **Shared** ("Agents also use what the others in their project learn."). Owners, admins and Super Admins can change it, also when the organization uses the platform's memory. **Shared** asks first (**Share memory between agents?**). Private chats and private workstreams stay out, projects stay separate, and switching back to **Isolated** deletes nothing. An agent's own scope comes first, then a project's own memory connection, then this choice, then the connection's default. Each change is recorded in the audit log. See [Choose whether agents share memory](org-admin-guide.md#choose-whether-agents-share-memory).

The memory service (Hindsight) doesn't learn from private chats or group chats limited to chosen people. Only a note someone approves for saving reaches it.

The **Memory** map in the left rail is for the organization's owners and admins only. A Super Admin who isn't an owner or admin of the organization can't open it. See [See what agents remember](org-admin-guide.md#see-what-agents-remember).

### How agents pick a connection

For each service, agents use the first of these that applies:

1. The project's own connection, set by a Super Admin.
2. The organization's connection.
3. The member's own key, if **Members may use their own keys** is on.
4. The platform connection, if the **Allow platform** switch for that service is on.
5. None: the feature is off, and people see a message such as "This organization has no voice set up. Ask a Super Admin." A member's own key doesn't stand in for a missing organization connection unless **Members may use their own keys** is on.

Only a Super Admin can give a single project its own memory, voice or models. Org admins can see such an override but not change it; if they try, they see "Only a Super Admin can give a Project its own memory, voice or models." Approvals and Vault overrides stay with Org admins.

Personal projects outside an organization work as before: the person's own key, then the platform connection.

After updating to 26.1216.3, members' own keys stop applying in an organization's projects until you turn on **Members may use their own keys** for that organization. If an organization's agents ran on a Super Admin's own Hindsight memory and ElevenLabs voice, the update copies them into that organization's **Memory** and **Voice** connections. Check **Services** for each organization after updating.

That copy runs once, in the background, and only for organizations that existed before the server first ran it. A new organization starts with empty **Services** and never receives your own keys; connect its services yourself or turn on **Allow platform**. If you own or administer several organizations, none of them get your own keys copied in.

## Set up platform email

From 26.1224.1, set the platform's mail server in **Settings → Email**. Forgot password, sign-in codes and email address checks need it, for every address, including organizations' own domains. Organizations without their own sender also use it.

1. Enter the **SMTP server** and **Port**.
2. Choose **Encryption**: **STARTTLS (usually port 587)** or **TLS (usually port 465)**. Mail is never sent unencrypted, and the server's certificate is checked. The mail server may be on a private network.
3. Enter **Username** and **Password**. The password is never shown again; leave it blank to keep it.
4. Enter the **From address**, and optionally a **From name** and **Reply-to**.
5. Choose **Save**, then **Send test email**. The test email goes to your own address.

![Platform email: the settings file and the SMTP server settings](images/super-admin/platform-email.png)

Mail set in the server's settings file (`EMAIL_PROVIDER`, `SMTP_URL`, `EMAIL_FROM` and `EMAIL_REPLY_TO` in `/srv/agentz/.env`) shows read-only under **Set in the server's settings file**. Settings saved on the page take its place with no restart.

**Remove** asks "Remove the email settings?". Platform mail then goes back to the settings file; with nothing there, platform mail stops, and password reset and sign-in codes turn off.

Set up SPF and DKIM for the From domain at your mail provider. If organizations send from their own domain through the platform, their domains need the same records. Access requests and retention notices to Super Admins always come from the platform. For organizations' own senders, see [Send your organization's email](org-admin-guide.md#send-your-organizations-email). For sign-in limits, see [Sign-in limits](member-guide.md#sign-in-limits).

## Set platform defaults

**Settings → Platform defaults** ("The server's own memory, voice and models, which organizations can fall back to.") holds the server's own **Memory**, **Voice**, **Models** and **Image and video** connections. Organizations use them only where you turn on the **Allow platform** switch for that service.

Values set in the server's deployment environment appear on each card under **From the server's environment**: "Read-only. Edit them on the server, then restart to apply."

![Platform defaults](images/super-admin/platform-defaults.png)

In **Settings → Usage**, calls made on these connections show **Platform** under **Billed to**, so you can recharge them.

### Set approval rules for every organization

From 27.101.1, **Approvals for every organization** in **Settings → Platform defaults** holds rules for everyone on the server. They work as in [Set approval rules for everyone](org-admin-guide.md#set-approval-rules-for-everyone).

For an **Ask**, turn on **Organizations can't loosen this** to stop organizations changing it to **Allow**. They can always be stricter, and no one can loosen a **Block**.

![Approvals for every organization](images/super-admin/approvals-platform.png)

## Vaults

**Settings → Vault** keeps the logins and keys agents can use ("Logins and keys your agents can use."). At the top, choose which vault to open:

| Vault | What it says | Who can change it |
|---|---|---|
| **Personal** | "Your agents use these only when you ask them yourself." | You |
| **Workstream** (from 27.101.1) | "Agents can use these only while working in" the workstream | Owners and admins of the organization, and the Super Admin |
| **Project** | "Every agent in this Project can use these." | Owners and admins of the project's organization, and the Super Admin |
| **Organization** | "Every agent in Northwind can use these.", with your organization's name | Owners and admins of the organization, and the Super Admin |

1. Open **Settings → Vault** and choose **Personal**, **Workstream**, **Project** or **Organization**. Under **Workstream**, pick the workstream. It always shows the vaults of the project you have open. **Organization** shows only in an organization's project; a personal project, or one in a personal organization, has **Personal** and **Project**.
2. Choose **New** to add an item, or choose an item to see it.
3. If you can't change a vault, its items are read-only and the description adds "Only people who manage this Project can change them." or "Only organization admins can change them."
4. Personal items reach only runs you started yourself, with your own message in AgentZ or in your own chat app. That includes one of your agents messaging another of yours as part of that request. They are never used in group chats, even when you ask, and never for schedules, routines, webhooks, calls or anyone else's request, including admins and Super Admins.
5. To share one of your personal items, open it and choose **Move to workstream vault**, **Move to project vault** or **Move to organization vault**. These are offered only for vaults you can change, and the value stays hidden. Confirm with the button that names the vault, for example **Move to Northwind**. A moved item can't be moved back.
6. A member who created a project still can't change its vault; ask an admin of the organization.

Good to know:

- Project items reach every agent in that project, including scheduled runs. Organization items reach every agent in every project of the organization.
- Members see shared items but can't show their values, add, change or remove them. Guests get the Project vault but not the Organization vault.
- If items in different vaults have the same name, the personal one is used first, then the workstream's, the project's and the organization's.
- A moved item keeps its title, note and policy, but its agent limits are dropped, because shared items reach every agent. The audit log records the move by the item's name only. Logins from a credential provider can't be moved.
- "You can't change this vault." means you can only view it. "This vault already has an item with this name. Choose another name." means an item with the same name is already there.

On Android, **Vault** has the same **Personal**, **Project** and **Organization** switch and **New item**. Long-press one of your personal items for **Move to project vault** or **Move to organization vault**, then confirm with the button that names the vault, for example **Move to Northwind**. In a personal organization there is no organization vault, so only **Move to project vault** is offered.

![Android Vault with Organization selected](images/org-admin/android-vault-organization.png)

![The Organization vault in Settings → Vault](images/org-admin/vault-organization.png)

For the workstream vault, see [Workstream vault](org-admin-guide.md#workstream-vault) in the Organization admin guide.

## Allow an organization's Microsoft or Google sign-in

An organization's owner or admin sets up sign-in in **Settings → Organization → Sign-in** (see [Organization admin guide](org-admin-guide.md#set-up-microsoft-entra-sign-in)). It does not work until a Super Admin allows it.

1. Go to **/admin → Organization sign-in**. Each organization with sign-in set up is listed as **Waiting for approval** or **Allowed**.
2. Choose the organization.
3. Check the tenant or customer ID, client ID and email domains with the organization.
4. Turn on **Entra sign-in allowed** or **Google sign-in allowed**.

![Organization sign-in: organizations waiting for approval](images/super-admin/organization-sign-in.png)

![An organization's Entra settings with the Entra sign-in allowed switch](images/super-admin/organization-sign-in-allow.png)

Good to know:

- If the organization later changes its tenant, client or domains, the approval ends and sign-in stops until you allow it again.
- When an organization turns on **Require Microsoft sign-in** (or Google) for a domain, people on that domain must use it. The organization's owner and Super Admins can still sign in with a password, so you are never locked out.
- You can open and change any organization's sign-in from this page, even one you are not a member of.
- New people then wait for approval by default (**Need approval**). You get an email when someone is waiting in an organization, and you can **Allow** or **Deny** them in that organization's **Settings → Organization → Sign-in**, like its owner and admins (see [Approve new people](org-admin-guide.md#approve-new-people)).

## Configure the Knowledge Agent

The Knowledge Agent reads the documents and websites an organization adds as knowledge sources, builds drafts for review and keeps them up to date. Organization admins add the sources; only a Super Admin configures the agent itself.

1. Go to **/admin → Knowledge Agent**.
2. Under **Settings**:
   1. **Knowledge Agent on** turns it on or off for the whole server.
   2. Turn **Microsoft 365**, **Website** and **Google Drive** on or off to choose which kinds of source organizations can add.
3. **Model** ("Choose from the models this server's key can use, or enter one as provider/model."): **Server default** is first, then the models of the server's own **Models** connection in **Platform defaults**, with search, **Refresh** and **Enter model ID**. The model is saved as `provider/model`. Without a server key the list says "Couldn't load the models: That service isn't connected.", but **Server default** and **Enter model ID** still work. In an **Organization exception**, the list comes from that organization's **Models** connection (or the server's, if it has none), and **As above** follows the server setting. From 26.1218.4, an organization's owners and admins can choose their own **Knowledge Agent model** and **Fallback model** from their **Models** connection; until they do, it follows the organization's default models. Your Knowledge model applies to organizations without a **Models** connection (see the Org admin guide).
4. **Instructions**: text added to the Knowledge Agent's built-in instructions for every build, for example your house style for summaries.
5. **Tools agents get**: choose which knowledge tools the organizations' agents receive, such as **Search knowledge** and **Open an item**.
6. **Limits**: the ceilings for files, MB per file and tokens per build on this server, and **Defaults for new sources**.
7. **Refresh and publishing**:
   1. **Check sources for changes**: **Daily**, **Every 12 hours**, **Weekly** or **Only when refreshed by hand**.
   2. **Publish a refresh by itself when fewer than this % of items changed**: small refreshes skip the review.
   3. **Publish a refresh by itself even if it removed items**: off by default, so removals are always reviewed.
8. Choose **Save**.
9. Under **Organization exceptions**, give a single organization different settings if needed.
10. Under **Pipeline**, follow every source on the server; filter by **Organization** and **Stage**.

![Knowledge Agent settings: sources, model and instructions](images/super-admin/knowledge-agent.png)

![Knowledge Agent: limits, refresh schedule and organization exceptions](images/super-admin/knowledge-agent-refresh.png)

Organizations can send a source's knowledge to their organization library with **Organization (all agents)**, so every agent in the organization can use it; the Knowledge Agent settings above apply the same way. As a Super Admin you can open each organization's **Artifacts** library and manage its folders. You can also review files members submit with **Submit to Knowledge Agent**, at workstream, project and organization level, as organization owners and admins do (see the Org admin guide).

If you are also a member of an organization, you are told when its knowledge drafts are waiting for review.

## Set server defaults

**/admin → Server defaults** holds settings for everyone on the server.

1. **Default model**: choose a **Provider**, enter its **API key** and choose a **Model**, then **Save**. Every account and organization without a model of its own uses it, and so does the Knowledge Agent when its **Model** is empty.
2. **Agent computers**: choose where agents' computers run for everyone (**Everyone's computers run on**) and enter that provider's details. This section appears only when the server offers a choice of computer provider.
3. **MCP OAuth clients**: choose **Add client** to register an OAuth client that everyone's MCP servers can sign in with. Enter the **Authorization server**, the **MCP servers that use it**, the **Client ID** and, if needed, the **Client secret**, then **Save**.

![Server defaults: default model and MCP OAuth clients](images/super-admin/server-defaults.png)

## Free access and plugin submissions

- **/admin → Free access**: enter an **Email**, **Credits ($)** and **Free months**, then **Grant**, to give someone model credits or free months. **Revoke** takes back a grant that has not been used. This matters only on servers that charge for model use.
- **/admin → Plugin submissions**: review plugins people have submitted to the plugin marketplace on this server.

## Review usage

**Settings → Usage** works as for organization admins (see "Review usage" in the [Organization admin guide](org-admin-guide.md)), with an **Organization** selector at the top: pick any organization on the server to see its runs, tokens and cost by model, **Type** and **Billed to**.

From 26.1229.1, Super Admins can also open **Settings → Usage → People** for any organization (see [Usage by person](org-admin-guide.md#usage-by-person)). Super Admins who aren't members of the organization are added up in its **Other** row. Opening another person's usage is recorded in the audit log as `usage.person_viewed`.

## Back up and restore

### Back up and restore the platform

From 26.1231.1, on a server set up with the installer. A backup is one file, locked with a password, that holds the whole server. You can restore it onto a new server if the old one is lost, or to move to another server.

> **A backup is the whole server.** Anyone with the file and its password controls everything: they can read every organization's data, private chats included, and run a copy of the server. Keep the password safe, keep a copy of the file away from the server, and make someone a Super Admin only if you'd trust them with this.

These steps haven't yet been tried on real outside services (an S3 storage bucket, email delivery, or a restore onto a separate real server). Try a restore onto a spare server once before you rely on it.

#### What a backup holds

| In the backup | Not in the backup |
| --- | --- |
| Every organization's data: people, agents, chats, routines and settings | Agent memory, which is kept on the separate Hindsight memory server. A restored server connects to the same memory server again. Back up memory there with `hindsight-admin backup memory-backup.zip`. |
| Uploaded files and agents' workspaces on the server | Uploaded files when they're kept in outside object storage (S3). The restored server reads them from the same storage. |
| The server's settings file with every key, including `ENCRYPTION_KEY` | Keys or secrets kept in an outside key service. The restored server must reach it too. |
| The AgentZ version, the date and the **Server ID** | Work that was running, and the HTTPS certificates, which are made again |

**What a backup holds** on the page shows which of these apply to your server.

#### Set up backups

1. Open **Settings → Backups** ("Copies of this whole server, to restore onto a new one."). If it says "Backups are not set up on this server yet. Run this on it once:", run the command it shows on the server, then reload the page. A server updated from **Settings → Updates** doesn't need this.
2. Choose **Set password**. Enter it under **Password** and **Password again** (at least 12 characters), tick "I have stored it somewhere safe. A lost password can't be recovered." and choose **Save password**. Nobody can recover a lost password, not even AgentZ: the server doesn't keep it, so without it a backup can't be opened by anyone. Backups already made keep the password they were made with.
3. Choose **Back up now**. The backup shows **Backing up…**, then appears in the list. AgentZ stays in use while it runs.
4. Turn on **Daily backup**, then choose the **Time** and **Daily backups to keep**. Older ones are deleted once a new one works, including backups made by hand, but the newest good backup is always kept. If a daily backup fails, the page says so and Super Admins get an email, when the server can send email.
5. Keep a copy away from the server, because the server's own disk doesn't survive losing the server. Either:
   - under **Copy to other storage**, choose **Set up**, enter an S3-type **Bucket**, its address (starting with `https://`, or empty for Amazon S3), **Region**, **Access key** and **Secret key**, and choose **Check and save**. Copies are locked with the same password. Or
   - download backups regularly: open a backup's menu and choose **Download**.
6. Write down the **Server ID**. When you restore, you can check that the backup came from this server.

Downloading or setting the password asks for your account password again (or an emailed code or a new single sign-on, if you have no password). Every other Super Admin then gets an email saying who did it and when. Without server email, it's only in the security audit log.

From the terminal, `sudo bash /srv/agentz/infra/compose/host-backup.sh create` does the same as **Back up now**. Backups are kept in `/srv/backups/agentz`. Until the first daily backup works, the older database-only backup keeps running at 02:30.

#### Restore onto a new server

You need the backup file, its password and a new server that nobody has used yet, on the same or a newer AgentZ version. A restore only runs from the server's terminal, never from the web page.

1. Set up the new server as in [Clean install](install-new-server.md#clean-install), up to and including the DNS record, but don't run the installer yet.
2. Copy the backup file to the new server, for example to `/root`.
3. Run the installer with the file. It installs the latest version of AgentZ, then restores the backup:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash -s -- --restore /root/agentz-backup-20270101T020000Z-example.agentzbackup
   ```

4. Enter the backup password when asked. It's never part of the command or saved.
5. Check the date, version and web address it shows. If you have the old server's **Server ID**, enter it, so a backup from any other server is refused.
6. Type `restore`. Everything on the new server is replaced, including the account made at install. The new server keeps its own web address.
7. Write down the one-time code it prints.

Everything is checked before anything changes. If a step fails, the new server goes back to how it was.

#### Switch the restored server on

A restored server starts paused: nobody can sign in, and no routines, messages, email or calls go out.

1. Turn the old server off first, so the two never both act.
2. Open `https://<new address>/api/restored`. It says "This server was restored and is paused".
3. Enter the one-time code with a Super Admin's **Super Admin email** and **Password**, and choose **Switch on**. After ten wrong tries the code stops working. On the server, `sudo bash /srv/agentz/infra/compose/host-backup.sh switch-on` switches it on without the code.
4. If the web address changed, the page lists what to update: the DNS record for the web address and organizations' own domains, the sign-in redirect addresses at Microsoft and Google, and webhook addresses (Slack, Teams, phone, email, GitHub and payment providers). Keep the page open until you have.
5. Everyone signs in again.

After the switch-on:

- Work that was running when the backup was made is cancelled, and meetings an agent was booked to join must be asked for again. Routines, passkeys and API keys keep working.
- Teams calls to an agent's own account must be turned on again on the new server (see [Teams calls by name](org-admin-guide.md#teams-calls-by-name)).
- If the restore says some saved credentials couldn't be opened, enter them again.
- The backup password, daily backup and other storage carry over. The new server gets its own **Server ID**, so write it down again.

#### Who can back up and restore

| Action | Who |
| --- | --- |
| See **Settings → Backups**, back up now, change the daily backup | Super Admins |
| Set the password, download a backup | Super Admins, entering their password again each time |
| Set up or remove other storage, delete a backup | Super Admins, after confirming it's them |
| Restore | Whoever has root on the new server, the file and its password |
| Switch a restored server on | A Super Admin of the restored server with the one-time code, or root on the server |

Organization owners, admins and members can't see the page. Every action is in the security audit log.

### Update backups and old versions

From 27.101.1, **Settings → Backups** also lists what updates leave on the server:

- **Update backups**: the database copy saved before each update. They hold only the database and can't be downloaded. AgentZ deletes them after 14 days, except the newest and any marked **Needed to go back**.
- **Installed versions**: earlier AgentZ versions still on the server, with their size. The current version and any in use can't be removed.

You can delete either after confirming it's you. A warning tells you when going back would no longer be possible. After a healthy update, the server keeps the current and previous versions and removes older ones. This starts with the first update after the one to 27.101.1.

### Back up and restore an organization

From 26.1231.1, owners and admins of an organization can back it up and restore it into a new, empty organization, on this server or another one (see [Back up and restore your organization](org-admin-guide.md#back-up-and-restore-your-organization)). A server backup above covers every organization at once; an organization backup covers one.

A Super Admin who isn't an owner or admin of an organization can't make, see or download its backups. For each organization, you set three switches under **Admin → Organizations → Backups**:

| Switch | Default | When it's off |
| --- | --- | --- |
| **Allow backups** | On | No backup, download or restore. Deleting backups still works |
| **Include private content** | Off | Members' private chats, personal projects and chats the person backing up can't open are left out and counted |
| **Include keys managed by Super Admins** | Off | Service and model keys are left out of its backups. A restore into it takes only each connection's name, whoever made the file |

While **Include keys managed by Super Admins** is off, you can still include those keys in a backup you start by hand, after confirming it's you, and in a restore you run yourself. Nobody else can download that backup. Daily backups follow the switch alone, whoever saved the schedule.

Turning a switch off stops any backup it affects. A backup with private content can then only be deleted, and one with managed keys can only be downloaded by a Super Admin. Every change is in the audit log.

To restore into another organization, create a new organization with the person restoring as its owner (see [Create an organization](#create-an-organization)), and leave it empty. A file to restore can be up to 20 GB. On a server you run, you can change that limit with `ORGANIZATION_RESTORE_MAX_GB` in `/srv/agentz/.env`.

## Move to a new server

From 26.1231.1, to move the whole server, [restore a backup](#restore-onto-a-new-server) instead. The steps below move one account's agents and chats.

Account export carries your agents with their titles, departments (recreated by name in the new organization) and fallback model lists. Exporting a single agent, and **Clone…**, carry the same.

1. On the old server, open **Settings → General**. Under **Data**, choose **Export** in the **Your data** row.
2. In **Confirm it's you**, enter your **Password** and choose **Continue**. A ZIP file downloads.
3. On the new server, sign in to the organization you are moving into and open **Settings → General**.
4. Under **Data**, choose **Import** in the **Your data** row, pick the ZIP file and wait for "Imported".

![Confirm it's you before Export, in Settings → General](images/super-admin/account-export-confirm.png)

![Your data with Export and Import, and the Imported message](images/super-admin/account-import.png)

## Security checks people can see

From 26.1218.4, some security checks change what people see:

- **Custom domains that redirect**: a domain is only verified when it answers directly. If it redirects anywhere, the check says, for example, "https://agents.example.com redirects to another address, so it can't be verified. Point agents.example.com straight at this server, without a redirect." Point the domain's DNS straight at this server instead of forwarding it.
- **Too many domain checks**: each domain can be checked 5 times a minute, and each organization 10 times. Past that, saving the domain says "Too many domain checks. Try again in a minute." and the domain keeps its last status.
- **MCP servers with international names**: an MCP server address with non-Latin characters, such as `bücher.example`, is stored, matched and shown in its punycode form, such as `xn--bcher-kva.example`. Use that form when you allow or look for the server.

## Troubleshooting

- **/admin sends me back to the app**: your email is not in `AGENTZ_ADMIN_EMAILS`, or your account has not verified it. Check `/srv/agentz/.env` and that you signed in with the exact address.
- **No Updates item in Settings**: only Super Admins see it on the web. Check you are signed in with the Super Admin account.
- **Update now is missing; a command is shown instead**: run `sudo bash /srv/agentz/install.sh --update` on the server once.
- **An organization's people cannot sign in with Microsoft or Google**: check the organization shows **Allowed** in **/admin → Organization sign-in**. If it changed its settings since, allow it again.
- **The organization I want is not in the Organization list when creating a user**: you can only add people to organizations you own or administer. Join the organization first, or ask its owner to invite the person.
- **The Knowledge Agent does nothing**: check **Knowledge Agent on**, that the source type is turned on, and that a model is set here or in **Server defaults**.
- **A message stops with "This organization has no models set up. Connect Models in Settings → Organization → Services."**: the organization has no Models connection and **Allow platform models** is off. Connect one, or turn the switch on. Members see the same message ending "Ask a Super Admin."
- **Admins only** errors on an admin page: the page was opened by an account that is not a Super Admin.
