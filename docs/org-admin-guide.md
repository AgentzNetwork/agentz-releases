# Organization admin guide

## Purpose

This guide covers what an organization's owner or admin does after a Super Admin has created the organization: invite people, turn on Microsoft Entra or Google sign-in and user sync, organize Spaces and sections, create and configure agents, share models and apps, add knowledge sources, and set the organization's branding. It matches AgentZ 26.1214.5.

## Who it's for

Owners and admins of an organization on an AgentZ server. Members only need the [Member guide](member-guide.md). Server-wide tasks (updates, all accounts, allowing sign-in, the Knowledge Agent's own settings) are in the [Super Admin guide](super-admin-guide.md).

## Prerequisites

- An account that is the **Owner** or an **Admin** of the organization. Your role is shown next to your name in **Settings → Organization → Members**.
- For Microsoft sign-in: an Entra ID administrator who can register an app and grant admin consent.
- For Google sign-in: a Google Workspace administrator with access to Google Cloud and the Admin console.

Most steps start in **Settings**: open the account menu (your initial at the bottom of the sidebar) and choose **Settings**, then **Organization**.

![Settings, Organization: name, members, models, sign-in, knowledge and branding](images/org-admin/org-settings.png)

## What admins can do that members cannot

In an organization's Spaces, only owners and admins (and Super Admins) can:

- Create, configure, clone, archive and delete agents, and transfer an agent to a new owner.
- Change an agent's setup through chat (from version 26.1214.5). When a member asks an agent to change its own or another agent's setup, the agent refuses with "Only your organization's admins can change this bot's setup — ask an admin.", and a member cannot approve such a change.
- Invite and remove members, and change roles.
- Create Spaces and sections, and pin, move or reorder agents in the sidebar.
- Add organization models, apps and knowledge sources.
- Add, move and lock files in a Space's Artifacts.

Agents in a member's own Personal Space are the exception: there the member manages their own agents.

## Invite members

1. Open **Settings → Organization → Members**.
2. Enter the person's **Email** and choose **Invite**. They get an email with a **Join** button that names your organization. You can also choose **Copy invite link** and send the link yourself.
3. The person appears as **Invited** until they accept.
4. To change a role, open the **…** menu on a member's row and choose **Make admin** or **Make member**.
5. To remove someone, choose **Remove**. Spaces only they use pass to you.

![Members: invite by email](images/org-admin/members-invite.png)

If the organization uses Microsoft or Google sign-in, you do not need to invite people one by one: they are added when they first sign in or when the daily sync runs.

## Set up Microsoft Entra sign-in

People sign in with their Microsoft 365 account, and AgentZ keeps the member list in step with Entra.

### Register the app in Entra

1. In AgentZ, open **Settings → Organization → Sign-in** and choose **Set up** next to **Microsoft Entra ID**. Copy the **Redirect URI** shown at the top (it ends in `/api/auth/callback/entra`).
2. Sign in to the [Microsoft Entra admin center](https://entra.microsoft.com) as an admin.
3. Open **Identity → Applications → App registrations** and choose **New registration**.
4. Enter a name, for example `AgentZ`. Under **Supported account types**, choose **Accounts in this organizational directory only**.
5. Under **Redirect URI**, choose **Web** and paste the redirect URI from step 1. Choose **Register**. The web app, the Windows app and the Android app all use this one address.
6. Open **API permissions → Add a permission → Microsoft Graph → Application permissions** and add **User.Read.All**. If you will limit sign-in to groups or map groups to Spaces, also add **GroupMember.Read.All**. Choose **Grant admin consent** and confirm.
7. Open **Token configuration → Add optional claim**, choose **ID**, tick **email** and **xms_edov**, and choose **Add**.
8. Open **Certificates & secrets → Client secrets → New client secret**, choose an expiry and **Add**. Copy the secret's **Value** now; Entra shows it only once.

### Enter the values in AgentZ

1. Back in **Settings → Organization → Sign-in → Microsoft Entra ID**, fill in:
   1. **Directory (tenant) ID** and **Application (client) ID** from the app's Overview page.
   2. **Client secret**: the secret's Value. AgentZ encrypts it and never shows it again.
   3. **Email domains**: one per line, for example `contoso.com`. Each must be a verified domain in your tenant.
2. Optional: under **Only these groups can sign in**, add each security group's Object ID, one per line. Leave it empty to let everyone with an allowed domain in.
3. Choose the **Space for new people**: the Space new members land in.
4. Optional: under **Groups that choose a Space**, choose **Add group**, enter a group's Object ID, and pick its **Space** and **Role** (Member or Admin).
5. Choose **Save**. Then open the **…** menu next to Microsoft Entra ID and choose **Test sign-in** to check the secret, permissions, groups and domains.
6. Ask your Super Admin to allow the organization's sign-in. Sign-in and new members only start after that.

![Entra sign-in setup: redirect URI, tenant and client IDs, secret](images/org-admin/entra-setup.png)

![Entra sign-in setup: group restriction, Space for new people and group-to-Space mapping](images/org-admin/entra-setup-groups.png)

If you later change the tenant ID, client ID or email domains, the approval ends and the Super Admin must allow it again.

## Set up Google Workspace sign-in

1. In AgentZ, open **Settings → Organization → Sign-in** and choose **Set up** next to **Google Workspace**. Copy the **Sign-in redirect URI** and the **Directory redirect URI**.
2. In the [Google Cloud console](https://console.cloud.google.com), pick or create a project, open **APIs & Services → Library** and enable **Admin SDK API**.
3. Open **OAuth consent screen**, choose **Internal**, and fill in the app name and support email.
4. Open **Credentials → Create credentials → OAuth client ID**, choose **Web application**, and add both redirect URIs under **Authorized redirect URIs**. Choose **Create** and copy the **Client ID** and **Client secret**. Use a new client for this, not one used for Google Drive.
5. In the [Google Admin console](https://admin.google.com), open **Account → Account settings** and copy the **Customer ID**.
6. In AgentZ, enter the **Customer ID**, **Client ID**, **Client secret** and **Email domains**. Optionally list group email addresses under **Only these groups can sign in**, choose the **Space for new people**, and map groups under **Groups that choose a Space**. Choose **Save**.
7. Choose **Connect directory** and sign in as a Workspace admin. AgentZ asks only for read-only access to users, group members and domains.
8. Ask your Super Admin to allow the organization's sign-in.

## Keep users in sync

Once sign-in is allowed:

1. Open **Settings → Organization → Sign-in**. The page shows **Last sync** (added, updated, removed) and **Next sync**. The sync runs once a day.
2. Choose **Refresh users now** in the provider's **…** menu to sync at once.
3. Under **People**, see everyone the providers manage, where they come from, and whether they are still pending their first sign-in.
4. Optional: turn on **Require Microsoft sign-in for** your domain (or Google) so people on that domain cannot use a password. The owner and Super Admins can still use their password.

![Sign-in configured: last and next sync, require Microsoft sign-in](images/org-admin/sign-in-configured.png)

![People synced from Entra](images/org-admin/sign-in-people.png)

A person who is removed or disabled in Entra or Google is removed from the organization through the normal removal process. Only people the sync added are removed by it.

## Organize Spaces and sections

A Space is a shared area with its own members, agents, chats and files. A section groups agents in the sidebar.

1. To create a Space, choose **+** at the top of the sidebar and **New space**, then name it.
2. To manage a Space, open **Settings → Spaces** and choose it, or use the settings icon next to its heading in the sidebar. There you can rename it, choose **Invite** to add organization members (or **Invite by email** and **Copy invite link** for people outside the organization, who then see only this Space), and **Customize** its models, voice, approvals, vault and memory provider.
3. To create a section, right-click an agent in the sidebar, choose **Move to → New section**, and name it. Drag agents between sections, or use **Move to**.
4. To rename or delete a section, right-click its heading.
5. To choose the Space new people land in, set **Space for new people** in **Settings → Organization → Sign-in**.

![Space settings: members, invite and per-Space settings](images/org-admin/space-settings.png)

## Create and configure agents

Only owners and admins configure agents in the organization's Spaces.

1. Choose **+** at the top of the sidebar and **New bot**. Choose a name and, if offered, a template.
2. Open the agent's chat and choose its name at the top to open the agent panel.
3. Under **Settings**, set:
   - **Model** and **Thinking** level.
   - **Notifications** for when it finishes or needs input.
   - **Own computer**: off uses the Space's Team computer; on gives the agent a private computer.
   - **Instructions**: what the agent does and how. **Instruction history** lets you restore an earlier version.
   - **Tools**: turn individual tools on or off.
   - **Voice**, **Call instructions** and **How other bots see it**.
4. Changes save as you make them.

![The agent panel: computer, routines and settings](images/org-admin/bot-settings.png)

![Agent settings: model, thinking, notifications and instructions](images/org-admin/bot-settings-lower.png)

Other actions are in the agent's right-click menu in the sidebar: **Pin**, **Move to**, **Mark as Unread**, **Snooze**, **Edit Profile**, **Duplicate**, **Clone…** (copies its setup to another Space or section; chats, files and routines stay behind), **Transfer ownership…**, **Export chat**, **Clear conversation**, **Archive** and **Delete**. Members see only **Mark as Unread**, **Snooze**, **Export chat** and **Clear conversation**.

![An agent's right-click menu](images/org-admin/bot-menu.png)

## Transfer ownership of an agent

Available from version 26.1214.5. Every agent has an owner, shown as **Owner:** and their name, under the agent's name in the agent panel. An agent acts for its owner: it uses the owner's computer, phone and calendar.

1. Right-click the agent in the sidebar and choose **Transfer ownership…**. You can also open the agent panel, choose **More actions** (**…**) and **Transfer ownership…**. On Android, use **Transfer ownership…** in the agent's Chat settings.
2. The dialog shows who owns it now. Under **New owner**, choose a member of the agent's Space and choose **Continue**.
3. Read what changes and choose **Transfer** (or **Back** to pick someone else). Nothing changes until you choose **Transfer**.

![The agent panel shows its owner](images/org-admin/bot-owner.png)

![Transfer ownership: choose the new owner](images/org-admin/transfer-pick.png)

![Transfer ownership: what changes](images/org-admin/transfer-confirm.png)

After the transfer:

- The agent is the new owner's: it uses their computer, phone and calendar, and calls go to them.
- A dedicated agent computer moves with it; the Space's Team computer stays with the Space.
- On the previous owner's computers it counts as someone else's agent, so it can use them only where they allow other people's agents.
- Chats and memory stay with the agent. Routines stay with whoever created them.
- The new owner is notified, and the change is recorded in the organization's audit log.

Only owners, admins and Super Admins can transfer agents. Guests cannot own agents, and agents in a Personal Space cannot be transferred ("Bots in a Personal Space can't be transferred."). If no one else can own it, the dialog says "No one else in this Space can own it. Guests can't own bots."

## Share organization models

Organization models let every member's agents use the same model and key, without each person adding their own.

1. Open **Settings → Organization → Models** and choose **Add model**. Pick the provider and model and enter the API key.
2. Open **Settings → Models**. Under **Main model**, choose the organization model. Members in your Spaces use these models and see them read-only.
3. Under **Approval model**, choose the model that checks agents' actions before they run (the approval checker). It can be an organization model too.

![Organization models](images/org-admin/org-models.png)

![Settings, Models: choosing the approval model](images/org-admin/approval-model.png)

The approval model is used by the **Auto** approval mode ("A model approves routine actions and asks you about the rest"). Without one, Auto shows "Add a model in Settings to use this." Members see the models you choose under **Settings → Models**, with the note "Organization admins choose the models used here."

## Connect apps for members

1. Choose **Connect apps** at the bottom of the sidebar, pick an app, set **Available to** to your organization, and connect it. Every member's agents can use it; members see it as **Organization** and cannot change or remove it.
2. To let each member connect their own account instead, open **Settings → Organization → Apps and branding** and turn the app on under **Apps members connect themselves**.

## Add knowledge sources

The Knowledge Agent reads your documents and websites and builds knowledge your agents can search. You add the sources; the Super Admin configures the Knowledge Agent itself. Nothing reaches Artifacts until an admin approves it.

1. Open **Settings → Organization → Knowledge** and choose **Add source**.
2. Choose what to read: **Microsoft 365** (a SharePoint site, library, folder or OneDrive folder), **Website** (a public site from a start page) or **Google Drive**. Microsoft 365 and Google Drive need the organization's connection first (**Connect Microsoft 365**, **Connect Google Workspace**).
3. Enter the link or **Start page** and choose **Check**. For a website, set **Paths to skip**, **Link depth** and **Most pages**. For a folder, tick the **Folders to read** or leave all unticked to read everything.
4. Fill in **What it is** and the **Brief for the Knowledge Agent**: who will ask about it, what matters most and what to leave out.
5. Choose the **Space that gets it** and the **Folder in Artifacts**, or **Let the agent suggest**. Optionally tick **Lock this folder to the Knowledge Agent** so nobody adds or moves files there by hand.
6. Choose **Start reading**.
7. When a draft is ready, **Knowledge** shows **Waiting for review (N)**. Choose **Review**, then **Approve and publish**, **Request changes** (with what should change) or **Reject**.

![Add a knowledge source: Microsoft 365, website or Google Drive](images/org-admin/knowledge-add.png)

Each source shows its versions, last and next check, and **Refresh now**, **Pause** and **Remove**. Project members can add sources to their project; the project's owners review them.

## Organize Artifacts in folders

Each Space has an Artifacts library (the files icon in the left rail). Only admins add, link or move files in a Space's library; members use the files and keep their own in projects.

1. Open **Artifacts** and choose **Manage folders**.
2. Enter a **New folder** name, choose where it goes (top level or inside another folder; one level of subfolders), and choose **Create folder**.
3. To file something, choose **Move to folder** on the file, pick the folder and choose **Move**. All of its versions move with it.
4. To lock a folder to the Knowledge Agent, choose the lock icon next to it in **Manage folders**. A locked folder takes files only from its knowledge sources; nobody can add or move files there by hand until it is unlocked.
5. Use **Filter by folder** to show one folder.

![Manage folders](images/org-admin/artifact-folders.png)

Files published by the Knowledge Agent carry a **Knowledge Agent** badge with when they were published and last checked. Under **Assigned Artifacts & Resources**, items kept by the agent show **Managed by Knowledge Agent**.

## Projects

Projects are open to members too. A project has its own chat, board, **Knowledge & Artifacts** and **Team**.

1. Open **Projects** in the left rail and choose **New** (**New project** when the list is empty). Enter a **Name**, choose **Public** or **Private** under **Visibility**, add **Teammates** and **Agents**, and choose **Create project**.
2. On **Team**, add members. Every owner has the same rights; choose **Make owner** or **Make member** on a row. The last owner cannot leave until someone else is an owner.
3. On **Knowledge & Artifacts**, members add files and knowledge sources for the project. Choose **Share to workspace** to share a file with the whole Space.

## Branding and personal spaces

1. Open **Settings → Organization → Apps and branding**.
2. **App name**: what members' Android and Windows apps are called once they sign in here.
3. **App icon**: used for the Windows shortcut.
4. **Give members a personal space**: on gives each person a private space of their own with an assistant; off puts them in the default Space, and unused personal spaces are removed.

![Apps and branding: app name, icon, personal spaces and member apps](images/org-admin/apps-branding.png)

## Troubleshooting

- **The Sign-in page says a personal organization cannot use organization sign-in**: sign-in works only in an organization created for a company or team. Ask your Super Admin to create one.
- **People cannot sign in after setup**: check that the Super Admin has allowed it, that their email domain is listed, and, if you limit sign-in to groups, that they are in one of them. Use **Test sign-in**.
- **The sync removed nobody, or someone is still listed**: a person is removed only when they are inactive in every provider that links them, and only if the sync added them.
- **A member says the agent refused to change its setup**: that is expected. Make the change yourself in the agent panel, or make the person an admin.
- **Auto approval is not available ("Add a model in Settings to use this.")**: choose an organization model as the **Approval model** in **Settings → Models**.
- **Add or Move to folder is missing in Artifacts**: you are not an admin of that Space, or the folder is locked to the Knowledge Agent.
- **A knowledge source never starts**: check that the organization's Microsoft 365 or Google connection is set up and that your Super Admin has the Knowledge Agent and that source type turned on.
