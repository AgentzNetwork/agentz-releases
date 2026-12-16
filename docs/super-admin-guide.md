# Super Admin guide

## Purpose

This guide covers what only a Super Admin can do on an AgentZ server: update the platform, manage every account, allow each organization's Microsoft or Google sign-in, configure the Knowledge Agent, set up the app catalog, and set server-wide defaults such as the model and agent computers. It matches AgentZ 26.1216.2.

Everything an organization's owner or admin can do inside their own organization (members, projects, agents, organization models, knowledge sources, branding) is in the [Organization admin guide](org-admin-guide.md). A Super Admin can do those things too, in any organization they belong to.

## Who it's for

The people who run the server, usually the IT administrator who installed it. There are usually one or two Super Admins per server.

## Prerequisites

- A server installed with the [installer](install-new-server.md).
- Your email address listed as a Super Admin in `AGENTZ_ADMIN_EMAILS` in `/srv/agentz/.env` on the server. The installer's **Super Admin email** question sets it to one address.
  - To replace the Super Admin, run `sudo bash /srv/agentz/install.sh` again and enter the new address.
  - To have more than one, edit the line to a comma-separated list (for example `AGENTZ_ADMIN_EMAILS=it@contoso.example,ops@contoso.example`), then run `sudo AGENTZ_FORCE=1 bash /srv/agentz/install.sh --update` to restart the server on the same release. Running the full installer again resets the list to the single address you enter.
- A verified email address. An address in the list only counts once its account has verified it; the account the installer creates is verified already.

## Roles at a glance

AgentZ has three levels of access:

| Role | Who | Can manage |
|------|-----|------------|
| Super Admin | Verified accounts whose email is in `AGENTZ_ADMIN_EMAILS` | The whole server, plus everything in the organizations they belong to |
| Organization owner or admin | Set per organization in **Settings → Organization → Members** | Their own organization: members, projects, agents, models, apps, knowledge sources, sign-in, its own domain, public link rules and the Archive |
| Member | Everyone else | Their own account, chats, files and devices |

Only a Super Admin can:

- Open the admin pages at `https://<your address>/admin`.
- Update the server from **Settings → Updates**.
- Create, suspend, expire, reset and delete any account on the server.
- Allow an organization's Microsoft Entra or Google Workspace sign-in, and manage any organization's sign-in without being a member of it.
- Configure the Knowledge Agent: its model, instructions, tools, limits and refresh schedule.
- Set the server's default model and key, the agent computer provider, and the MCP OAuth clients for everyone.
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

1. Open the account menu (your initial at the bottom of the sidebar) and choose **Settings → Updates**.
2. Under **Platform Updates**, choose **Check for updates**.
3. When **Release … is available** appears, choose **Update now**.
4. Wait while the page shows **Backing up the database...**, **Downloading the new release...** and **Restarting onto the new release...**. The page reloads onto the new release when it is done.

![Platform Updates: server version, Update now, and the Windows and Android downloads](images/super-admin/platform-updates.png)

The same page has **Download APK** and **Download Windows (.exe)** for the apps. If the page shows **Run this on the server to update it:** instead of **Update now**, the server needs one update from the command line first; see [Update](install-new-server.md#update).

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

## Manage users

1. Go to **/admin → Users**.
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
   - **Delete** permanently removes the account and all of its sessions, projects, agents, chats, files, secrets and computers. This cannot be undone.
4. Use **Filter by name or email…**, **All statuses**, **All organizations** and **Any expiry** to find accounts.

![Users: create an account and manage existing ones](images/super-admin/users.png)

People who sign in with their organization's Microsoft or Google account are created automatically; you do not need to create them here.

## Create an organization

An organization holds a company's or department's members, projects, agents, models and sign-in. Anyone who manages settings can create one; the creator becomes its owner. As Super Admin you typically create the organization for a new customer and then hand it over.

1. At the bottom left of the sidebar, choose your name to open the account menu.
2. Point to or choose the organization row (the building icon with the current organization's name). The organization menu opens beside it.
3. Choose **+ New organization**.
4. Enter a **Name** and choose **Create**.
5. Open **Settings → Organization → Members** and invite the person who will run it. After they join, open the **…** menu on their row and choose **Make admin**.

![Create organization](images/super-admin/new-organization.png)

New organizations start with personal projects turned off: members join the organization's shared project. The owner can change this under **Settings → Organization → Apps and branding**.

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

## Configure the Knowledge Agent

The Knowledge Agent reads the documents and websites an organization adds as knowledge sources, builds drafts for review and keeps them up to date. Organization admins add the sources; only a Super Admin configures the agent itself.

1. Go to **/admin → Knowledge Agent**.
2. Under **Settings**:
   1. **Knowledge Agent on** turns it on or off for the whole server.
   2. Turn **Microsoft 365**, **Website** and **Google Drive** on or off to choose which kinds of source organizations can add.
3. **Model**: enter a model as `provider/model`, or leave it empty to use this server's default model.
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

## Troubleshooting

- **/admin sends me back to the app**: your email is not in `AGENTZ_ADMIN_EMAILS`, or your account has not verified it. Check `/srv/agentz/.env` and that you signed in with the exact address.
- **No Updates item in Settings**: only Super Admins see it on the web. Check you are signed in with the Super Admin account.
- **Update now is missing; a command is shown instead**: run `sudo bash /srv/agentz/install.sh --update` on the server once.
- **An organization's people cannot sign in with Microsoft or Google**: check the organization shows **Allowed** in **/admin → Organization sign-in**. If it changed its settings since, allow it again.
- **The organization I want is not in the Organization list when creating a user**: you can only add people to organizations you own or administer. Join the organization first, or ask its owner to invite the person.
- **The Knowledge Agent does nothing**: check **Knowledge Agent on**, that the source type is turned on, and that a model is set here or in **Server defaults**.
- **Admins only** errors on an admin page: the page was opened by an account that is not a Super Admin.
