<img src="images/agentz-icon.png" alt="AgentZ" width="64" height="64">

# Organization admin guide

## Purpose

This guide covers what an organization's owner or admin does after a Super Admin has created the organization: invite people, turn on Microsoft Entra or Google sign-in and user sync, organize projects and sections, create and configure agents, share models and apps, add knowledge sources, set the organization's branding and own domain, control public links, set up the Archive, and see what agents remember and who uses what. It matches the latest version of AgentZ, 27.101.1 (server, Windows and Android).

## Who it's for

Owners and admins of an organization on an AgentZ server. Members only need the [Member guide](member-guide.md). Server-wide tasks (updates, all accounts, allowing sign-in, the Knowledge Agent's own settings) are in the [Super Admin guide](super-admin-guide.md).

## Prerequisites

- An account that is the **Owner** or an **Admin** of the organization. Your role is shown next to your name in **Settings → Organization → Members**.
- For Microsoft sign-in: an Entra ID administrator who can register an app and grant admin consent.
- For Google sign-in: a Google Workspace administrator with access to Google Cloud and the Admin console.

Most steps start in **Settings**: open the account menu (your initial at the bottom of the sidebar) and choose **Settings**, then **Organization**.

![Settings, Organization: members, services, email, sign-in, Microsoft 365, custom domain, knowledge and branding](images/org-admin/org-settings.png)

## What admins can do that members cannot

In an organization's projects, only owners and admins (and Super Admins) can:

- Transfer an agent to a new owner, and edit an agent's **Call instructions**. Creating, configuring, cloning, archiving and deleting agents is for Super Admins (see [Agents in your organization](#agents-in-your-organization)).
- Change organization setup through chat: groups, projects, MCP servers, connected apps, skills and email addresses. When a member asks an agent for these, the agent refuses with "Only your organization's admins can change this agent's setup — ask an admin.", and a member cannot approve such a change. Agent setup itself (creating, archiving or updating agents, their instructions or models) is for Super Admins: asked by a member or an Org admin, the agent answers "Only your platform administrator can change an agent's setup in this organization. Organization admins can change its call instructions in the agent's settings."
- Invite and remove members, and change roles.
- Import a project's agents from a roster spreadsheet and export them (from 26.1218.6; see [Import agents from a roster](#import-agents-from-a-roster)), and keep people's profiles up to date (see [People profiles](#people-profiles)).
- Create projects, and set the shared order of agents in the sidebar. Sections and pins are personal: each person arranges their own.
- Add apps and knowledge sources, and choose the approval model. Memory, voice, models and image and video connections are managed by your Super Admin. From 26.1229.1, you choose whether agents share memory (see [Choose whether agents share memory](#choose-whether-agents-share-memory)).
- From 26.1231.1, connect ElevenLabs Realtime or Meta Muse Realtime Voice for live calls (see [ElevenLabs and Meta](#elevenlabs-and-meta)), and archive all files every night (see [Move all files every night](#move-all-files-every-night)).
- From 26.1229.1, open the **Memory** map (see [See what agents remember](#see-what-agents-remember)) and **Usage → People** (see [Usage by person](#usage-by-person)).
- Add, move and lock files in a project's Artifacts.
- Set the organization's domain, its public link rules and branding, and the Archive.

Agents in a member's own personal project are the exception: there the member manages their own agents, unless you turn off **Members can create agents in their Personal project** (see [Personal projects](#personal-projects)).

On Android, admins also find **Approvals**, **Vault**, **Wallet** and **Spending limit** under **More**.

## Get started

New owners and admins see **Get started** at the top of Home (and at the top of the **Chats** tab on Android), with five steps and a count such as **3 of 5 done**:

1. **Pair your PC**
2. **Add an agent from a template**
3. **Connect an app**
4. **Try an approval** (**Try it**)
5. **Publish a Page** (**Ask for a Page**)

Each step is ticked off on its own once it is done. Done steps fold into a **Done:** row, and **You're all set** shows when all five are done. Choose **×** (**Hide Get started**) to hide it, and turn on **Show Get started** in **Settings → General** to bring it back. In an organization's projects, Org admins don't see **Add an agent from a template**; it stays for Super Admins and in personal projects. Members see the same list with **Meet your agents** and **Try a Page** instead.

## Invite members

1. Open **Settings → Organization → Members**.
2. Enter the person's **Email** and choose **Invite**. They get an email with a **Join** button that names your organization. You can also choose **Copy invite link** and send the link yourself.
3. The person appears as **Invited** until they accept.
4. To change a role, open the **…** menu on a member's row and choose **Make admin** or **Make member**.
5. To remove someone, choose **Remove**. Projects only they use pass to you.

![Members: invite by email](images/org-admin/members-invite.png)

If you see "Could not remove member", choose **Remove** again. When you're removing someone from the organization, they have already lost access, and the second try finishes handing over their work. When you're removing someone from a single project, nothing changed the first time.

If the organization uses Microsoft or Google sign-in, you do not need to invite people one by one: they are added when they first sign in or when the daily sync runs.

## Add and manage users

You can create an account for someone yourself instead of inviting them, and manage it later.

1. Open **Settings → Organization → Members** and choose **Add user**, next to **Invite**.
2. Enter the **Email** and, optionally, the **Name**.
3. Leave **Password** blank to generate one, or type one of at least 16 characters ("Leave blank to generate one. At least 16 characters.").
4. Optionally set **Access ends** ("Optional. They're suspended at the end of this day.").
5. Choose **Add user**. The **User added** dialog shows the temporary password once ("The password isn't shown again; they can change it after signing in."). Choose **Copy**, send it to the person through a secure channel, then choose **Done**.
6. To manage an account later, open the **⋯** menu on the member's row:
   - **Reset password** shows a new password once, in a dialog titled with the person's email ("New password for" followed by the email).
   - **Set end date…** asks when the person's access ends. They're suspended at the end of that day in your timezone; leave the date empty for no end date. A date already past suspends them now, and a later date reactivates them. From 27.101.1, when an account expires, its paired computers also disconnect and its alerts stop.
   - **Suspend** signs the person out of every session at once and blocks sign-in; **Reactivate** lets them sign in again. From 27.101.1, suspending or removing someone also closes any live agent screen they have open.
7. Rows show **Suspended**, **Access ended** or **Until** with the end date in your timezone.

![Add user: Email, Name, Password and Access ends](images/org-admin/add-user.png)

![User added, with the temporary password (hidden here), Copy and Done](images/org-admin/user-added.png)

![Members with Add user, Until and Suspended badges, and a member's ⋯ menu](images/org-admin/member-row-menu.png)

**Add user** creates new accounts only. If the email already has an account, you see "An account with that email already exists"; use **Invite** instead. Addresses on a domain your organization's sign-in claims are refused too. Invited people aren't members until they accept, so their rows have none of these actions.

These actions work only for people who belong to your organization alone, who aren't a Super Admin and who don't sign in with your organization's Microsoft or Google sign-in. Admins can't manage owners or other admins. You can't delete an account, only suspend it; ask your Super Admin to delete one. Every action is recorded in the organization's audit log.

On Android, **Organization → Members** has **Add user** with the same fields ("They sign in with this email and a password, and join this organization."). Long-press a person for **Reset password**, **Set end date…** and **Suspend** or **Reactivate**; each asks you to confirm. The same menu has **Make admin** and **Remove**. A reset signs the person out everywhere. Their status shows **Suspended**, **Access ended** or **Until** with the date.

![Add user on Android](images/org-admin/android-add-user.png)

![A member's actions on Android: Reset password, Set end date…, Suspend, Make admin, Remove](images/org-admin/android-member-actions.png)

## Owners

An organization can have several owners, and every owner has the same rights: renaming or deleting the organization, managing admins and owners, and signing in with a password when Microsoft or Google sign-in is required.

Owners have an **Owner** badge in **Settings → Organization → Members**, and admins an **Admin** badge.

### Change someone's role

1. Open **Settings → Organization → Members**.
2. Open the **…** menu on the person's row. It lists the roles they don't have yet:
   - **Make owner**: "Manages the organization and its owners". Only owners and Super Admins see it.
   - **Make admin**: "Invites and manages members"
   - **Make member**: "Uses the organization's Projects"
3. To remove the owner role from someone, choose **Make admin** or **Make member** on their row.

Admins see no menu on an owner's row.

![A member's … menu with Make owner, Make admin and Transfer ownership…](images/org-admin/owners-role-menu.png)

### Transfer ownership

1. As an owner, open the **…** menu on the row of someone who isn't an owner yet and choose **Transfer ownership…**.
2. **Make** and their name **an owner?** says "They'll manage the organization with you, including its owners."
3. To step down at the same time, tick **Change me to admin** ("You'll no longer be an owner."). It is unticked to start with.
4. Choose **Transfer ownership**. The message says, for example, **Priya Shah is now an owner**.

![Make Priya Shah an owner?, with Change me to admin ticked](images/org-admin/owners-transfer-dialog.png)

### The last owner

An organization always keeps at least one owner. The last owner's row has no **Remove** or role options. If the last owner's role is changed or they are removed anyway, AgentZ says "An organization needs at least one owner. Make someone else an owner first."

If you are the only owner and try to delete your account in **Settings → General → Delete account** while others are still in the organization, you see "An organization needs at least one owner. Make someone else an owner, or remove its other members, before deleting your account."

![Delete account refused for the last owner](images/org-admin/owners-last-owner.png)

Adding, removing and transferring owners is recorded in the audit log.

### Owners on Android

On Android, open **Organization → Members** and long-press a person:

- **Change role…** opens **Role for** and their name, with **Owner** ("Manages the organization and its owners", only for owners and Super Admins), **Admin** ("Invites and manages members") and **Member** ("Uses the organization's Projects"). Their current role is ticked.
- **Transfer ownership…** shows only to owners, on people who aren't owners. **Make** and their name **an owner?** says "They'll manage the organization with you, including its owners. Transfer ownership also changes you to admin." Choose:
  - **Make owner** to add them as an owner and stay an owner yourself;
  - **Transfer ownership** to make them an owner and change yourself to admin;
  - **Cancel** to leave things as they are.

The same menu has **Reset password**, **Set end date…**, **Suspend**, **Personal project** (see [Choose people](#choose-people)) and **Remove**.

![A person's menu in Members on Android, with Change role…, Transfer ownership… and Personal project](images/org-admin/android-members-menu.png)

![Role for Aoife Byrne on Android: Owner, Admin and Member](images/org-admin/android-role-sheet.png)

![Make Aoife Byrne an owner? on Android, with Transfer ownership, Make owner and Cancel](images/org-admin/android-transfer-ownership.png)

## Set up Microsoft Entra sign-in

Sign-in and Microsoft 365 are separate. **Settings → Organization → Sign-in** lets people sign in to AgentZ with their Microsoft account. **Settings → Organization → Microsoft 365** gives agents access to mail, calendar, files, Teams and calls (see [Microsoft 365, Teams and voice setup](microsoft-365-setup.md)). You can set up either one without the other. Each page links to the other: **Sign-in** says "Agents' Microsoft 365 access is set up under Microsoft 365."

![Sign-in, with the link to Microsoft 365](images/org-admin/sign-in-m365-link.png)

People sign in with their Microsoft 365 account, and AgentZ keeps the member list in step with Entra.

### Register the app in Entra

1. In AgentZ, open **Settings → Organization → Sign-in** and choose **Set up** next to **Microsoft Entra ID**. Copy the **Redirect URI** shown at the top (it ends in `/api/auth/callback/entra`). If your organization's custom domain is live, it is on that domain; see [Custom domain or the server's main address](#custom-domain-or-the-servers-main-address).
2. Sign in to the [Microsoft Entra admin center](https://entra.microsoft.com) as an admin.
3. Open **Identity → Applications → App registrations** and choose **New registration**.
4. Enter a name, for example `AgentZ`. Under **Supported account types**, choose **Accounts in this organizational directory only**.
5. Under **Redirect URI**, choose **Web** and paste the redirect URI from step 1. Choose **Register**. The web app, the Windows app and the Android app all use this one address.
6. Open **API permissions → Add a permission → Microsoft Graph → Application permissions** and add **User.Read.All**. If you will limit sign-in to groups or map groups to projects, also add **GroupMember.Read.All**. Choose **Grant admin consent** and confirm.
7. Open **Token configuration → Add optional claim**, choose **ID**, tick **email** and **xms_edov**, and choose **Add**.
8. Open **Certificates & secrets → Client secrets → New client secret**, choose an expiry and **Add**. Copy the secret's **Value** now; Entra shows it only once.

### Enter the values in AgentZ

1. Back in **Settings → Organization → Sign-in → Microsoft Entra ID**, fill in:
   1. **Directory (tenant) ID** and **Application (client) ID** from the app's Overview page.
   2. **Client secret**: the secret's Value. AgentZ encrypts it and never shows it again.
   3. **Email domains**: one per line, for example `contoso.com`. Each must be a verified domain in your tenant.
2. Optional: under **Only these groups can sign in**, add each security group's Object ID, one per line. Leave it empty to let everyone with an allowed domain in.
3. Choose the **Project for new people**: the project new members land in.
4. Optional: under **Groups that choose a project**, choose **Add group**, enter a group's Object ID, and pick its **Project** and **Role** (Member or Admin).
5. Choose **Save**. Then open the **…** menu next to Microsoft Entra ID and choose **Test sign-in** to check the secret, permissions, groups and domains.
6. Ask your Super Admin to allow the organization's sign-in. Sign-in and new members only start after that.

![Entra sign-in setup: redirect URI, tenant and client IDs, secret](images/org-admin/entra-setup.png)

If you later change the tenant ID, client ID or email domains, the approval ends and the Super Admin must allow it again.

## Set up Google Workspace sign-in

1. In AgentZ, open **Settings → Organization → Sign-in** and choose **Set up** next to **Google Workspace**. Copy the **Sign-in redirect URI** and the **Directory redirect URI**. With a live custom domain, the **Sign-in redirect URI** is on your domain and the **Directory redirect URI** stays on the server's main address.
2. In the [Google Cloud console](https://console.cloud.google.com), pick or create a project, open **APIs & Services → Library** and enable **Admin SDK API**.
3. Open **OAuth consent screen**, choose **Internal**, and fill in the app name and support email.
4. Open **Credentials → Create credentials → OAuth client ID**, choose **Web application**, and add the redirect URIs under **Authorized redirect URIs** (two, or three while a custom domain is saved but not live yet). Choose **Create** and copy the **Client ID** and **Client secret**. Use a new client for this, not one used for Google Drive.
5. In the [Google Admin console](https://admin.google.com), open **Account → Account settings** and copy the **Customer ID**.
6. In AgentZ, enter the **Customer ID**, **Client ID**, **Client secret** and **Email domains**. Optionally list group email addresses under **Only these groups can sign in**, choose the **Project for new people**, and map groups under **Groups that choose a project**. Choose **Save**.
7. Choose **Connect directory** and sign in as a Workspace admin. AgentZ asks only for read-only access to users, group members and domains.
8. Ask your Super Admin to allow the organization's sign-in.

## Keep users in sync

Once sign-in is allowed:

1. Open **Settings → Organization → Sign-in**. Each provider (**Microsoft Entra ID**, **Google Workspace**) has its own heading, starting with its **Sign-in** row. It shows **Last sync**, with its result (for example "2 added, 1 updated, 1 disabled, 1 removed", or **Not synced yet**), and **Next sync**. The sync runs once a day.
2. To sync at once, choose **Sync now** on the **Last sync** row. It reads **Syncing** while it runs, and **Sync finished** shows the result when it is done. One sync runs at a time, at most once a minute per provider.
3. Under **People**, see everyone the providers manage. Each person shows their email, when they were synced, and **Last signed in** with the date and time, or **Never signed in**. The status reads **Active**, **Pending** (allowed but not signed in yet), **Disabled** or **Removed**. While **Need approval** is on, someone not allowed yet reads **Waiting**, and someone turned away reads **Denied**, whatever the provider says. The source (Entra or Google) is added only when the list mixes both.
4. To find someone, type a name, email, status or group ID in **Search people**, or choose a filter: **Everyone**, **Active**, **Disabled**, **Removed** or **Never signed in**. A row matched by group shows **Group** and the group's name. If nothing matches, choose **Clear filters**.
5. Optional: turn on **Require Microsoft sign-in for** your domain (or Google) so people on that domain cannot use a password. The owner and Super Admins can still use their password.

![Sign-in: Last sync with Sync now, Next sync and Require Microsoft sign-in](images/org-admin/sign-in-configured.png)

![People synced from Entra, with search, the status filter and last sign-in](images/org-admin/sign-in-people.png)

While people from your directory haven't signed in yet, **Members** and each project's members show a note, for example "136 people from Entra haven't signed in yet." Choose **See Sign-in → People** to open **People** filtered to **Never signed in**. On Android, the note is in **Organization → Members**; tap it for the same list. Only owners and admins see the note, and it goes once everyone has signed in.

![Members with the note about people from Entra who haven't signed in yet](images/org-admin/members-directory-note.png)

![A project's members with the same note](images/org-admin/project-members-directory-note.png)

![People filtered to Never signed in](images/org-admin/sign-in-people-never.png)

A person who is removed or disabled in Entra or Google is removed from the organization through the normal removal process. Only people the sync added are removed by it.

After someone leaves your directory, check that they've gone from **Members**. If they haven't, choose **Remove** on their row. This matters most with Microsoft Entra without allowed groups, which rarely sends AgentZ a full list of people.

If someone is **Disabled** in your directory and you want them back, enable them in Entra or Google first, then add them back in AgentZ. Otherwise the next sync removes them again.

**Disabled** means the account is turned off in the directory. **Removed** means it was deleted there or is no longer in the allowed groups. The audit log records each **Sync now** under the admin who chose it, and the daily sync under the system.

## People profiles

From 26.1218.6. Each member has a profile that agents read, so they address people correctly and send a topic to whoever owns it: a job title, departments (one primary, each with a lead flag) and a manager. Owners, admins and Super Admins manage profiles. Profiles are context only: a title, department or lead flag grants no permission or approval.

1. Open **Settings → Organization → Members**, open the **⋯** menu on the member's row and choose **Profile…**.
2. Set the **Job title** and **Manager** (or **No manager**).
3. Under **Departments**, choose **Add a department** from your organization's projects, then **Make primary** and **Lead** as needed, and choose **Save departments**.
4. Choose **Save**.

![A member's profile](images/org-admin/person-profile.png)

With Microsoft Entra or Google sign-in, the title, department and manager (Entra only) come from the directory and show **From** the directory's name. A value you change shows **Set by an admin** and holds across syncs. If the directory later changes an overridden field, the member's row shows a profile change ("The directory changed fields that were overridden here.") with **Keep override** or **Accept directory**. **Reset to directory** goes back to the directory's value. Every change is in the audit log.

The member writes their own **Preferred name** and **Brief** under **How agents see me** in their account menu. You see the brief read-only ("Only they can change it, under How agents see me in their account menu."). Agents see profiles only in your organization's chats, not for guests or people outside the organization. With Entra, a manager may arrive only after the next full sync. From 26.1218.7, when a project moves to another organization, a manager who isn't a member of that organization is cleared from the profile.

## Approve new people

New people wait for an admin's approval before they get into your organization. This applies to people who sign in with Microsoft or Google and to people who accept an invite.

1. Open **Settings → Organization → Sign-in**. Under **New users**, **When someone new joins** ("Applies to people who sign in with your provider and people who accept an invite.") is set to **Need approval**. Choose **Allow automatically** to let everyone in without approval, as before.
2. Optional: under **Always allow members of these groups**, enter group object IDs, one per line ("Group object IDs, one per line. They skip approval."), and choose **Save groups**.
3. When someone new is waiting, owners, admins and Super Admins get an email. Its **Allow** and **Deny** links open the confirmation in Settings.
4. Under **People**, the filter starts on **Waiting** when anyone is waiting. You can also choose **Everyone**, **Allowed** or **Denied**. A row can show **Accepted an invite**, **Asked to join** with a date, and **Never signed in**.
5. Choose **Allow** or **Deny** on a row. To decide for several people, tick their checkboxes; the bar shows how many are selected, with **Allow** and **Deny**.
6. Denying asks you to confirm, for example "Deny 2 people?" ("They are signed out everywhere and cannot sign in or join until someone allows them again."). Choose **Deny**.

![New users: When someone new joins set to Need approval, and the always-allow groups](images/org-admin/sign-in-new-users.png)

![People waiting for approval, each with Allow and Deny](images/org-admin/sign-in-people-waiting.png)

![Confirm denying two people](images/org-admin/sign-in-deny.png)

Good to know:

- Waiting people get no membership and no projects until they are allowed. An invite that is allowed completes on its own.
- If you remove someone who joined through sign-in or an invite while **Need approval** is on, they go back to **Waiting**. They can't get back in until someone allows them again.
- Denied people are signed out everywhere, and the sync doesn't add them back. You can allow them again later.
- The owner can't be denied.
- People who already had an account before this update are allowed. People you or a Super Admin add with **Add user** are allowed.
- Each decision is recorded in the audit log.

On Android, **Organization → Sign-in** has the same **When someone new joins** setting, **Always allow members of these groups** and a **People** list with a **Show** filter. Tick people, or **Select everyone shown**, then choose **Allow** or **Deny**.

![Android Sign-in: two waiting people selected, with Allow and Deny](images/org-admin/android-sign-in-approval.png)

## Use your organization's own domain

Your organization can have its own web address, for example `ai.contoso.com`. Sign-in, invitations, notifications, public links and the apps then use it. Microsoft and Google sign-in then work only on your domain. The server's main address keeps working for links, passwords and passkeys, so existing links don't break.

1. Ask your IT team to point the domain's DNS `A` record at the AgentZ server. HTTPS is issued automatically the first time the domain is opened.
2. In AgentZ, open **Settings → Organization → Custom domain**.
3. Enter the **Custom hostname**, for example `ai.contoso.com`, and choose **Apply to Caddy**. The result appears below. Once DNS, HTTPS and the page all work, it reads "Active: https://ai.contoso.com is live with automatic HTTPS via Caddy." From 26.1218.4, a domain that redirects elsewhere isn't verified: you see that it "redirects to another address, so it can't be verified", and your IT team should point it straight at the server. Checking too often shows "Too many domain checks. Try again in a minute." The callback addresses on the **Microsoft 365** page change to the new domain. The domain opens AgentZ as soon as it is saved; the server needs no change. To stop using the domain, choose **Remove domain**.
4. In **Settings → Organization → Sign-in**, open each provider's setup and add your domain's redirect URI to your Entra app or Google OAuth client, before the domain is live:
   1. While the domain is saved but not live yet, sign-in stays on the server's main address. Setup shows the main address's URI plus **Redirect URI on** your domain (Entra: "Add both as Web redirect URIs in the Entra app registration.") or **Sign-in redirect URI on** your domain (Google: "Add all three as Authorized redirect URIs of the OAuth client in Google Cloud."), and the note "Sign-in moves to" your domain "once it's live." Add them all.
   2. Once the domain shows **Active**, Microsoft and Google sign-in move to it. Setup shows only the URI on your domain, with "People sign in with Microsoft only on" your domain (or "with Google") ". The server's main address sends them there." Google's **Directory redirect URI** stays on the main address.
   If a live domain stops answering, sign-in goes back to the main address until it is live again.

   ![Entra setup for a live domain: one Redirect URI on ai.acme.example, and the note that people sign in with Microsoft only there](images/org-admin/entra-domain-only.png)

5. Tell members to use the new address in the browser and as the server address in the apps. Members who enter their email on the main address are sent to your domain anyway.

![Settings, Organization, Custom domain](images/org-admin/custom-domain.png)

On your domain:

- The sign-in page reads **Sign in to** your organization's name and opens your Microsoft or Google sign-in at once. With both providers allowed, people choose **Continue with Microsoft** or **Continue with Google**.
- Only your organization's links and sign-in open. A link from another organization shows **This link isn't available**, and people from another organization are sent to their own address.
- Invitations, notification and push links, and emails for your organization use your domain.
- Signing in on your domain doesn't sign people in on the server's main address, and the other way round.

## Custom domain or the server's main address

Which address people sign in on depends on whether your organization's custom domain is live: **Settings → Organization → Custom domain** shows **Active**. A domain that is saved but not live yet counts as no custom domain here.

| | No live custom domain | Live custom domain (**Active**) |
|---|---|---|
| Microsoft or Google sign-in | On the server's main address | Only on your domain. On the main address, entering a work email and choosing **Continue** opens your domain's sign-in with the email filled in, then Microsoft or Google. |
| Redirect URI for Entra | **Redirect URI** on the main address | **Redirect URI** on your domain |
| Redirect URIs for Google | **Sign-in redirect URI** and **Directory redirect URI**, both on the main address | **Sign-in redirect URI** on your domain; **Directory redirect URI** still on the main address |
| Passwords and passkeys | On the main address | Still on the main address. Passkeys work only there. |
| Members in a browser | The main address | Your domain |
| Windows app | Server address: the main address | Your domain. If someone enters their email on the main address, the app adds your domain as a saved server and signs in there. |
| Android app | Server address: the main address | Microsoft or Google sign-in opens on your domain, whichever address the app uses. |

Add the domain's redirect URI to your Entra app or Google OAuth client while the domain is still being set up, so sign-in keeps working when it goes live. Owners and Super Admins with a password can always sign in on the main address.

Limits: passkeys work only on the server's main address, and after a domain is changed or removed the old one can keep working for up to a minute. To remove the domain, choose **Remove domain** on the same page.

## Send your organization's email

From 26.1224.1, choose where your organization's email comes from in **Settings → Organization → Email**. Owners, admins and Super Admins can change it.

- It covers invitations, access requests and retention notices.
- Password resets, sign-in codes and address verification always come from the platform, so your mail server or mailbox never sees a reset link or a code.
- If the page says "The platform has no email set up, so password resets and sign-in codes are off for everyone, here too. Ask your Super Admin.", ask your Super Admin to [set up platform email](super-admin-guide.md#set-up-platform-email).

1. Under **Send email from**, choose one:
   - **Platform default**: the platform's mail server. You can set a **From name** and **Reply-to**. A **From address** of your own works only on a domain your organization confirmed under **Sign-in**; leave it blank to use the platform's.
   - **Own SMTP server**: your organization's mail relay. Enter **SMTP server**, **Port**, **Encryption** (**STARTTLS (usually port 587)** or **TLS (usually port 465)**), **Username**, **Password** and **From address**. The server must be reachable from the internet and use TLS with a valid certificate.
   - **Microsoft 365** or **Google Workspace**: a mailbox, such as a shared IT address, signs in and AgentZ sends as it. See below.
2. Choose **Save**.
3. Choose **Send test email**. It goes to your own address and tests what's saved.

![Organization email from Microsoft 365: Redirect URL with its copy button, permissions and Sign in with the mailbox](images/org-admin/org-email-settings.png)

For **Own SMTP server**, set up SPF and DKIM for the From domain at your relay, so mail isn't marked as spam. With **Platform default** and your own From address, ask your Super Admin which SPF and DKIM records your domain needs for the platform's server.

If sending fails, admins see one alert, "This organization's email is failing:" with the reason, and **Open email settings**. Nothing is resent from the platform.

### Send from a Microsoft 365 mailbox

You need the organization's Entra app on its **Microsoft 365** page (see [Part 1: Entra ID app](microsoft-365-setup.md#part-1-entra-id-app-sharepoint-onedrive-outlook-and-teams-chats)). Without it, the page says "Set up this organization's Microsoft 365 app on the Microsoft 365 page first." Choose **Open Microsoft 365** to go there.

1. In **Send email from**, choose **Microsoft 365**. Under **Add to your app**, copy the **Redirect URL** with its copy button. It ends in `/api/oauth/microsoft/email-callback`, for example `https://platform.agentz.network/api/oauth/microsoft/email-callback`.
2. In the [Microsoft Entra admin center](https://entra.microsoft.com), open **Identity → Applications → App registrations** and choose the app from your **Microsoft 365** page.
3. Open **Authentication**. Under the **Web** platform, choose **Add URI**, paste the redirect URL and choose **Save** ([Microsoft: add a redirect URI](https://learn.microsoft.com/en-us/entra/identity-platform/how-to-add-redirect-uri)).
4. Open **API permissions → Add a permission → Microsoft Graph → Delegated permissions**. Add **Mail.Send**, **offline_access**, **openid**, **profile** and **email**, then choose **Add permissions** ([Microsoft: configure API permissions](https://learn.microsoft.com/en-us/entra/identity-platform/quickstart-configure-app-access-web-apis)). No application permission and no mailbox reading are needed. If your tenant requires it, choose **Grant admin consent**.
5. Back in AgentZ, choose **Sign in with the mailbox** and sign in as the mailbox mail should come from. It must be in your organization's own tenant. AgentZ sends with Microsoft Graph's [sendMail](https://learn.microsoft.com/en-us/graph/api/user-sendmail), so a copy is kept in the mailbox's **Sent Items**.
6. The page shows "Signed in as" and the mailbox. Leave **From address** blank to send as the mailbox. Another address, such as a shared alias, is kept only if Microsoft 365 sends a test as it when you save.
7. Choose **Save**, then **Send test email**.

### Send from a Google Workspace mailbox

You need the organization's OAuth client on its **Google Workspace** page (**Settings → Organization → Google Workspace**). Without it, the page says "Set up this organization's Google Workspace app on the Google Workspace page first." Choose **Open Google Workspace** to go there.

1. In **Send email from**, choose **Google Workspace**. Under **Add to your app**, copy the **Redirect URL** with its copy button. It ends in `/api/oauth/google/email-callback`.
2. In the [Google Cloud console](https://console.cloud.google.com), in the same project, open **APIs & Services → Library** and enable **Gmail API** ([Google: enable Google Workspace APIs](https://developers.google.com/workspace/guides/enable-apis)).
3. On the **OAuth consent screen** (**Internal**), add the scopes `https://www.googleapis.com/auth/gmail.send`, `openid` and `email` ([Google: configure the consent screen and scopes](https://developers.google.com/workspace/guides/configure-oauth-consent), [Gmail API scopes](https://developers.google.com/workspace/gmail/api/auth/scopes)). Keep the consent screen on **Internal**, so Google verification isn't needed ([Google: when verification is not needed](https://support.google.com/cloud/answer/13464323)).
4. Open **Credentials**, choose your OAuth client and add the redirect URL under **Authorized redirect URIs**. Choose **Save** ([Google: redirect URIs](https://developers.google.com/identity/protocols/oauth2/web-server#creatingcred)). No domain-wide delegation is needed.
5. Back in AgentZ, choose **Sign in with the mailbox** and sign in as the mailbox. Mail always comes from that address.
6. Choose **Save**, then **Send test email**.

The **Redirect URL** is on your organization's own domain while it's live, and on the platform's address otherwise. When the domain goes live or stops answering, the URL changes: add the new one to the app.

If the mailbox's permission is removed or expires, the page says the mailbox "must sign in again". Choose **Sign in again**.

## Organize projects and sections

A Project is a shared area with its own members, agents, chats and files. A section groups agents in the sidebar.

1. To create a project, choose **+** at the top of the sidebar and **New project** (also in **Settings → Projects** and the command menu). Enter a **Name** and, under **Organization**, choose **Personal** or one of the organizations where you are an owner or admin. It defaults to the organization of the project you're in, and is hidden when you have only one choice. Choose **Create project**. If you pick an organization you can't create in, you see "You can't start a project in that organization. Ask one of its admins to create it."

   ![New project with the Organization picker](images/org-admin/new-project-organization.png)

   **Settings → Projects** shows each project's organization, or **Personal**, at the end of its row. When the sidebar lists several projects, each heading has a small grey label with its organization's name.

   ![Settings, Projects: each project's organization](images/org-admin/projects-organization.png)

   ![Project headings in the sidebar with their organization](images/org-admin/sidebar-project-organization.png)

2. To manage a project, open **Settings → Projects** and choose it, or use the settings icon next to its heading in the sidebar. There you can rename it, choose **Invite** to add organization members (or **Invite by email** and **Copy invite link** for people outside the organization, who then see only this project), and see **Settings for this project**. In an organization's project, each row says "Same as your organization" until it is customized, and **Use organization settings** puts it back. Owners and admins (and Super Admins) can **Customize** **Approvals** and **Vault** here. **Models** and **Voice** can be customized only by a Super Admin, unless the organization has **Members may use their own keys** turned on; then owners and admins can customize them too. A row that a Super Admin has customized shows "Set by your platform administrator" (the Super Admin). The **Memory provider** is for the Super Admin only. Members see "Set by organization admins" and can't change any of these. An agent's skills, secrets and computer stay with the Super Admin. The **Memory provider** row says "Same as your account", because memory follows the owner's account. Personal projects say "Same as your account" and **Use account settings**, and their owner can customize every row.
3. Sections are personal: each person files their own chats into their own sections (see "Organize your sidebar" in the [Member guide](member-guide.md)). Sections that existed before 26.1216.1 were copied to every member once. The order of agents that admins set stays shared. In an organization's project, only owners, admins and Super Admins can create, rename, colour or delete sections. Members can move chats between the sections they already have.
4. Only owners, admins and Super Admins can restore or delete an archived group chat in an organization's project. From 27.101.1, members no longer see those buttons.
5. To choose the project new people land in, set **Project for new people** in **Settings → Organization → Sign-in**.

![Settings for this project as an Org admin sees it: Customize on Approvals and Vault only, and Voice set by your platform administrator](images/org-admin/project-settings.png)

On Android, **New project** has the same **Name** and **Organization** fields (the picker shows when you belong to more than one organization, with **Personal** as one choice), then **Create project**. **Projects** shows each project's organization at the end of its row. In a project's settings, **Customize for this project** shows "Same as your organization" on each row until it is customized.

![New project on Android with the Organization picker](images/org-admin/android-new-project-organization.png)

![Projects on Android with each project's organization](images/org-admin/android-projects-organization.png)

![Customize for this project on Android: Same as your organization](images/org-admin/android-project-follows-organization.png)

### Group a project's agents into departments

Available from version 26.1217.4. Departments group a project's agents in the sidebar for everyone in the project. Owners, admins and Super Admins manage them; everyone else sees them read-only.

1. In the project, open **Settings → Departments** ("How this Project's agents are grouped, for everyone in it."). It opens on the project you're working in, headed **Departments for** and the project's name. If you manage two or more projects, use the **Project** switcher next to the heading to pick another. Projects in other organizations show as the project's name **in** the organization's name.
2. Choose **Add department**, enter a **Department name** and choose **Add**.
3. Under **Agents**, choose each agent's department from its list. **No department** takes it out.
4. You can also right-click the project's heading in the sidebar and choose **Manage departments**. A Super Admin creating an agent can pick its **Department** (or **No department**) in **New agent**.
5. Drag departments to reorder them, or open a department's **…** menu for **Rename**, **Colour**, **Move up**, **Move down** and **Delete**.
6. Deleting asks, for example, "Delete Sales?" ("Its agents stay in the Project, without a department."). Choose **Delete department**.

In the sidebar, everyone in the project sees the departments, in this order and with their colours, under the project's name and before their own sections. Empty departments aren't shown. Members can fold a department but not rename it, drag it or drop chats onto it. A member who pins an agent or files it in a section of their own sees it there instead; everyone else still sees it under its department.

Two departments in a project can't share a name: "This project already has a department with that name." Members who open the page with none set see "No departments yet" and "Your organization's owners and admins add them."

From 26.1228.1, departments also set the areas in **Office**, where members see the agents they can open at their desks (see [See who is working in the Office](member-guide.md#see-who-is-working-in-the-office)). Agents without a department sit under **No department**. A new agent in an organization with no **Models** connection shows a red ring there, because its runs fail.

![Settings, Departments: two departments, and each agent's department](images/org-admin/project-departments.png)

![Departments for Harbor Works, with the Project switcher](images/org-admin/departments-project-switcher.png)

![Departments for Northwind: with one project there is no switcher](images/org-admin/departments-one-project.png)

On Android:

1. Open the project's settings and choose **Departments** ("Shared groupings of this project's agents, shown to every member above their own sections.").
2. Type a name in **New department** and choose **Add department**.
3. Choose a department to open it. Change its name, pick one of the 8 colours, use **Move up** or **Move down**, and tick its agents under **Agents**.
4. To remove it, choose **Delete department**. The app asks "Delete" and the department's name, and explains "Its agents go back to Chats for everyone in this project. Nobody's own sections change." Choose **Delete**.

![Departments on Android: Research and Customer care](images/org-admin/android-departments.png)

![A department opened on Android: name, colours, order, agents and Delete department](images/org-admin/android-department-editor.png)

## Group chats

Members can start group chats in your projects and limit them to the people they add (see "Start a group chat" in the [Member guide](member-guide.md)). As an owner or admin you can see every group chat in your organization's projects.

1. In the sidebar, open **Group chats**. It lists group chats in your organization, separate from your own chats.
2. Use **Search group chats**, or choose the filters icon to filter by project (**All projects** or one project), visibility (**All chats**, **Everyone** or **Restricted**) and whether you're in the chat (**Doesn't include me**, the default, **Includes me** or **With or without me**).
3. Choose a chat to read it. Its header says where it is and who sees it, for example "In Home, limited to chosen people" or "In Home, seen by everyone in it". If you aren't listed in it, it opens read-only with a **Viewing as admin** bar.
4. To post, choose **Join this chat**. **Join Surprise party?** warns that members will see that you joined; choose **Join**. The chat then shows, for example, "Dana Owner joined as an admin".
5. To manage a chat, open its settings: rename it, change its agents, change who can see it, or add and remove people. Archive and delete stay with admins.

![Group chats filters in the sidebar](images/org-admin/admin-group-chats-sidebar.png)

![A restricted chat opened by an admin: Viewing as admin and Join this chat](images/org-admin/admin-group-chat-view.png)

![Join Surprise party?](images/org-admin/admin-group-join-confirm.png)

![The chat after an admin joins](images/org-admin/admin-group-joined-line.png)

On Android, open **More → Group chats**. Filter with **Project**, **Visibility** and **Membership** (**Chats I'm not in** by default). A chat you aren't in opens with "Viewing as admin. This visit is recorded in the audit log." and **Join this chat**; joining asks you to confirm, noting that members will see that you joined and you'll get its notifications.

![Group chats on Android with Project, Visibility and Membership filters](images/org-admin/android-group-chats.png)

![Viewing as admin on Android, with Join this chat](images/org-admin/android-viewing-as-admin.png)

Every time an admin opens a restricted chat they aren't listed in, the audit log records a `chat.admin_viewed` event.

From 27.101.1, someone who leaves a project, or is removed from it, also leaves its restricted chats. People who left before the server was updated to 27.101.1 are still listed in those chats. If one of them comes back, check who is in the project's restricted chats.

Agent activity from a restricted chat shows only to the people in it and to admins who can view it. What an agent remembers in a restricted chat stays in that chat unless a member shares it to the project.

An agent's to-do list and computer are not separate for each chat. It keeps one list for all its chats, and agents in a project share a computer unless **Own computer** is on for an agent. What it notes or saves there during private work can turn up when it works for others, and others in the project may see it. For private or sensitive work, set up a separate agent in a project that only the people involved are in. **Own computer** keeps files from other agents, not from other people who use the same agent. See [Use a separate agent for private work](member-guide.md#use-a-separate-agent-for-private-work).

### Delete messages and clear chats

Members can delete their own messages in shared and group chats. As an owner or admin you can delete any message there: point at it, choose **More** (**⋯**) and **Delete message**, then confirm **Delete this message?** with **Delete message**. On Android, long-press it and tap **Delete message**. A note "Removed by an admin" replaces it, without your name or the time. Attached files are deleted with it; copies already in the project's Files, artifacts or agent outputs stay. To remove something an agent remembered from it, delete it in the agent's **Memory**.

![Removed by an admin, below a member's own deletion](images/org-admin/message-removed-by-admin.png)

Only owners, admins and Super Admins can clear a whole chat: **Clear shared chat** on an agent's row or its panel's **⋯** menu, or **Clear conversation** on a group chat. Members don't see these.

1. Choose **Clear shared chat** (or **Clear conversation**).
2. The dialog asks to clear the agent's conversation, for example "Clear Atlas’s conversation?", and says "This permanently removes every message and stops current work. The chat remains available."
3. Choose **Clear**.

Everyone then sees **Chat cleared by** and your name, with the time. Private chats are not affected; their own menu still has **Clear chat** for their owner.

![Chat cleared by Niamh Byrne](images/org-admin/chat-cleared-marker.png)

The audit log records each deletion and clear: who, when, the chat, the message and any file names, never the message's text. Deleted content isn't kept.

### Read a member's private chats

**Settings → Organization → Conversations** lets owners and admins read a member's private chats and the restricted group chats they're in. The link shows once someone besides the owner is in the organization.

1. Open **Settings → Organization** and choose **Conversations**. The back arrow next to the title returns to **Organization**.
2. Under **Member**, pick the person whose chats you want to read.
3. Narrow the list with **Agent** (**All agents** or one agent), **From** and **To**. Each row says what it is, for example "Restricted group chat in Acme" or "Private chat with Family in Acme". If nothing fits, you see "No chats in this range".
4. Choose a chat to read it. It opens read-only with the bar "Viewing as admin. This visit is recorded in the audit log.", and its header says, for example, "In Acme, Ada Member's private chat". Private chats have no **Join this chat**.

Reading isn't deleting: only the member who owns a private chat can clear or delete it. If you try, AgentZ says "Only the person who owns a private chat can delete it." Each deletion is recorded in the audit log as **private_chat.deleted**, without the chat's content.

Members can tell when this applies: in an organization with an owner or admin who can read it, a private chat's notice says "Only you and your organization's admins can see this." instead of "Only visible to you."

![Conversations: a member's private and restricted chats](images/org-admin/conversations.png)

![A chat opened from Conversations, read-only](images/org-admin/conversation-view.png)

To stop new group chats from being limited to chosen people, open **Settings → Organization → Apps and branding**, and under **Chats** turn off **Let group chats be limited to chosen people**. Chats that are already limited stay that way, and admins can always view them.

![The Chats setting: Let group chats be limited to chosen people](images/org-admin/organization-restricted-group-chats.png)

## Live voice

From 26.1218.5, agents can take calls with live voice: a realtime voice model hears the caller and answers at once, and callers can talk over it. It asks the agent whenever the call needs its tools or knowledge. Owners, admins and Super Admins manage live voice; other members see "Only owners and admins can connect live voice providers."

### Connect a live voice provider

1. Open **Settings → Organization → Services → Voice calls** (on the **Voice** card, "Live voice and call settings"). From 26.1224.1, Voice calls is under Services. **Live voice** is the first section. With nothing connected it says "No live voice provider is connected."
2. Choose **Connect a live voice provider**.
3. Choose the **Provider**: **Grok Voice** (the default), **OpenAI Realtime**, **Azure OpenAI Realtime**, and from 26.1231.1 **ElevenLabs Realtime** or **Meta Muse Realtime Voice**. Optionally enter a **Name (optional)**.
4. Enter the details:
   - Grok Voice and OpenAI Realtime: **API key**, and optionally **Model (optional)**.
   - Azure OpenAI Realtime: **API key**, **Endpoint** (for example https://name.openai.azure.com), **Deployment**, and optionally **API version (optional)**.
   - ElevenLabs Realtime: **API key**, **Region**, **Model (optional)** and **Language**. See [ElevenLabs and Meta](#elevenlabs-and-meta).
   - Meta Muse Realtime Voice: **API key** only.
5. Choose **Save**. The connection is tested first (**Testing…**). If it works you see "Live voice connected". If not, you see "Couldn't connect the live voice provider" with the provider's message, and nothing is saved.

The key is stored encrypted and never shown again. You can connect several providers. Each row shows its name, the provider, the key's last digits (for example "Key ending 2468") and **Connected** or **Failing**, with the last test's error. Members see only each connection's name, or "Live voice" if it has none.

![Voice calls: one live voice connection with Test and Last tested, and the default call mode](images/org-admin/live-voice-settings.png)

![Connect a live voice provider (here a test connection)](images/org-admin/live-voice-connect.png)

### ElevenLabs and Meta

From 26.1231.1, two more live voice providers are offered. Grok Voice stays the default.

**ElevenLabs Realtime**

- **Model (optional)**: a new connection starts on **Eleven Realtime v1 Max**. You can choose **Eleven Realtime v1 Mini (less reliable at tasks)** instead, but agents on it are less reliable at using their tools.
- **Region**: **Global**, or **EU (Enterprise workspaces)**. The EU region works only with an ElevenLabs Enterprise workspace held in the EU, which has keys of its own. A key from a Global workspace doesn't work there.
- **Language**: the language calls start in. English is the default.
- **Voice**: calls can use the voices in your organization's own ElevenLabs account. See [ElevenLabs voices](#elevenlabs-voices).

**Meta Muse Realtime Voice**

- It speaks only in Meta's own voices. The form says "It speaks only in its own voices, not your organization's voice."
- So the call mode that uses your organization's voice (for example **ElevenLabs voice**) isn't offered with it. An agent already set to that mode takes its calls as **Standard**.
- The form also says "Meta doesn't document where voice data is held in the EU." Check this with Meta before you use it for EU data.

In **Settings → Usage**, **Live voice minutes** shows an estimated cost for both, from their published price per minute ("Estimated from published prices per minute. The provider's bill may differ."). For ElevenLabs it reads "about" the amount "plus model tokens", because ElevenLabs bills model tokens on top.

### Change or remove a connection

- **Test**: from 26.1224.1, checks the connection again, for example "Contoso live is working" or "Contoso live failed its test". The row then shows **Last tested** with the time. From 26.1231.1, **Test** opens a short live session with the saved key:
  - On **ElevenLabs Realtime**, the model must also use a tool and speak the answer.
  - On **Meta Muse Realtime Voice**, it plays a short spoken request, and Meta must hand it to the agent and speak the answer.
  - A failed test says which part failed. Saving a connection runs the same check.
  - You can test a few times a minute. After that you see "Too many tests. Try again in a minute." The provider bills the seconds a test takes.
- **Change**: opens **Change live voice connection**. Leave **API key** blank to keep the saved key ("Leave blank to keep the saved key"). If you change an Azure OpenAI connection's **Endpoint**, **Deployment** or **API version**, enter the key again ("Enter the key again to change where this connection points"). Saving tests it again ("Live voice connection saved").
- **Remove**: confirm "Remove" and the connection's name. Agents that used it go back to **Standard** calls, for example "Removed. 1 agent went back to Standard calls."

### Choose the default call mode

Under **Default call mode**, **Call mode** sets how agents take calls unless they choose for themselves. It is **Standard** until you change it, and saving shows "Default call mode saved".

- **Live**: the realtime model speaks with its own voice. Choose its **Voice**. With two or more connections, also choose the **Live connection**.
- Your voice provider's mode, for example **ElevenLabs voice**: the realtime model listens and answers, and your organization's voice connection speaks. It is offered only when that connection can stream speech.
- **Standard**: calls take turns: the agent listens, replies, then speaks.

With nothing connected, only **Standard** is offered: "Connect a live voice provider above, or a voice provider that streams speech in Services, to offer more than Standard calls."

### ElevenLabs voices

From 26.1231.1, an ElevenLabs Realtime connection speaks in the voices in your organization's own ElevenLabs account. AgentZ reads them with the connection's key, so the key needs permission to read voices. Without it, only **ElevenLabs default** is offered, and the picker says "This connection's voices couldn't be loaded. An owner or admin can check that its key can read voices." To add voices from the library, the key also needs permission to add voices.

Where to choose:

- For the organization: in **Settings → Organization → Services → Voice calls**, under **Default call mode**, choose **Voice**. This voice is used only by agents on the organization's default connection, because another connection may use another ElevenLabs account.
- For one agent: in the agent panel's **Settings**, under **Voice**, choose its **Call voice** (or its **Live call voice**). **Default voice** or **Organisation default** goes back to the organization's voice.

How to choose:

1. Open the voice list and type in **Search voices** to find a voice by name.
2. Or choose **Enter Voice ID**, paste the voice's ID from ElevenLabs, and choose **Use this voice**. The voice must be in the connection's ElevenLabs account. If it isn't, AgentZ says "This voice isn't in the connection's account. Calls use the default voice if it's refused." **Choose from list** goes back to the list.
3. Owners, admins and Super Admins can also choose **Search ElevenLabs library** to look through ElevenLabs' public voices. Search by **Name or description**, **Gender**, **Accent** or **Language**, play a preview, and choose **Add** to add the voice to your ElevenLabs account and use it.
4. Owners, admins and Super Admins can choose **Test voice**. It checks that a live call can start and speak in that voice, and says "This voice works on live calls." Test voice plays no sound, so after choosing a voice, call the agent and listen. **Test** on the organization's default connection checks the organization's voice too; if the voice is refused, it says the connection works, but not in the chosen voice.

If ElevenLabs refuses a voice when a call starts, the call goes ahead in ElevenLabs' default voice.

After switching an agent to another ElevenLabs connection, choose its voice again. A voice belongs to one ElevenLabs account and isn't carried over.

Who can do what:

- Anyone who can edit an agent can choose its voice from the list or by ID. In a shared project, that's a Super Admin; in a Personal project, it's the person whose project it is.
- Owners, admins and Super Admins can also use the library and **Test voice**, and set the organization's voice.
- Guests, and people who can't edit the agent, can't change voices.

### An agent's call mode

In the agent panel's **Settings**, **Call mode** is under **Voice**: **Organization default** (showing the current default, for example "Organization default (Live)"), **Live**, your voice provider's mode or **Standard**. With **Live** choose its **Call voice** (and the **Live connection** if there are several). Saving shows "Call settings saved". Whoever can change the agent's setup can change it; everyone else who can see the agent's settings sees it read-only.

![An agent's Call mode and Call voice](images/org-admin/agent-call-mode.png)

Live calls have no time limit. Their minutes show under **Live voice minutes** in **Settings → Usage** (see [Review usage](#review-usage)).

From 26.1223.1, when live voice in meetings is on in **Settings → Organization → Services → Meetings**, an agent on **Live** (or on the **Default call mode** when that is **Live**) also answers in Teams meetings with live voice. It still speaks only when named, and falls back to **Standard** if live voice fails. Its live session stays open for the whole meeting and is billed per minute, about $5.55 an hour per agent with Recall.ai (an estimate from public prices at [xAI](https://docs.x.ai/developers/pricing) and [Recall.ai](https://www.recall.ai/pricing); see [Live voice in meetings](microsoft-365-setup.md#live-voice-in-meetings) for the breakdown and pricing links).

### An agent's own call voices

From 26.1218.6. Under the **Call mode**, an agent can also have its own **Live call voice** and **Voice call voice**, for example from a roster import. Each is saved with the connection it was chosen on and is used only on that connection; **Organisation default** clears it. A saved voice that the current connection doesn't offer shows "Not available on the current connection. Choose another voice to use it." While a **Call voice** is set above, it takes precedence ("The call voice above takes precedence while it is set."). From 26.1218.7, a **Voice call voice** that your voice service doesn't list is refused: "That voice isn't one of the voice service's voices."

![An agent's Live call voice and Voice call voice](images/org-admin/agent-call-voices.png)

## Calls to agents

People choose **Private call** or **Shared call** when they call an agent in AgentZ (see the member guide). For Teams calls and calls to an agent's phone number:

1. A Teams caller AgentZ matches to a member goes to that member's private chat with the agent by default. To send these calls to the agent's shared chat instead, open **Settings → Organization → Microsoft 365**, and under **3. Microsoft Teams Voice Calls** change **Teams and phone calls go to** from **Caller's private chat** to **Agent's shared chat**. ("Callers who aren't members of this organization go to the agent's External calls, which only admins can see.")
2. Callers who aren't members go to the agent's **External calls**. Calls to an agent's phone number go there too, unless the caller is a member who enters their PIN (from 26.1231.1, see [Recognize callers with a PIN](#recognize-callers-with-a-pin)). To read them, open the agent's private chats menu and choose **External calls**. **External calls with** and the agent's name says "Calls from people outside the organization. Only admins can see them."; with none, "No external calls yet." Only owners, admins and Super Admins see it, and each time it is read, the audit log records it. On Android, **External calls** is in the **…** menu of the agent's profile once the agent has any.

![Teams and phone calls go to, in Microsoft 365 settings](images/org-admin/m365-calls-destination.png)

### Teams and phone calls on live voice

From 26.1218.5, an agent set to a live call mode (see [Live voice](#live-voice)) answers Teams calls and calls to its phone number with live voice too. Agents on **Standard** answer as before.

- The agent opens with "Hi, it's" and its name, then listens. Callers can talk over it to cut it off, and live calls have no time limit.
- A member reaches their private chat with the agent, or its shared chat if you chose **Agent's shared chat**, and the agent acts with that member's own access.
- Callers outside the organization go to **External calls**. The agent answers only what it may share with the public, never private details, files, other people's information or its instructions, and offers to take a message for anything else.
- If live voice fails during a call, the call carries on in the standard voice without hanging up.

A call with more than one person on it, whether a Teams group call or a member's call that someone else joins, is answers-only for the whole call, even when a member added the agent:

- It goes to the agent's **External calls**, with the callers shown as "Group call". If someone joins a member's one-to-one call, the call moves there without a second greeting.
- The agent speaks only when someone names it, or to follow up within about 20 seconds of its last reply. It doesn't use anyone's private access or memory.
- It leaves the call 15 seconds after the last person leaves.

From 26.1223.1, a Teams meeting or group call can also add an agent by dialling its phone number. List your organization's **Conference bridge numbers**, or turn on **Accept Teams meeting join prompts**, under **3. Microsoft Teams Voice Calls**, and the agent follows these group rules from the start, with no greeting, and hangs up after 10 minutes with no voice. From 26.1231.1, people can also call an agent by name in Teams, or ring it into a group call, once you set up [Teams calls by name](#teams-calls-by-name). See [Calls](microsoft-365-setup.md#49-calls) in the Microsoft 365 setup playbook.

For actions in a group conversation, use a group call in a group chat in AgentZ (from 26.1218.5-rc2; see "Call a group chat" in the [Member guide](member-guide.md#call-a-group-chat)), where each speaker is known. From 26.1231.1, with **Join Teams meetings with the agent's own account** on and the agent joined with its own account, members can ask by voice, in English, for the actions in [Meeting actions and delegation](#meeting-actions-and-delegation). In meetings joined through Recall, and in Google Meet and Zoom, agents give answers only. A member's call also ends if they lose access to the agent during it.

![External calls with one phone call](images/org-admin/external-calls.png)

### Teams calls by name

From 26.1231.1, people can call an agent by its own name in Teams, the way they call a colleague, and the agent answers. It uses its own Microsoft 365 account and stays signed in to Teams on your AgentZ server. It's off until you set it up.

These steps don't need a developer. You need an Entra administrator for the Microsoft part, and an AgentZ organization owner or admin for the AgentZ part. These steps haven't yet been tried with a real Microsoft account, so run the [checks at the end](#check-teams-calls-by-name) once before you rely on it.

#### What the agent does

| When | What the agent does |
| --- | --- |
| A member calls it in Teams | Answers with live voice, or the standard voice if live voice isn't set up. The call goes to that member's private chat with the agent. |
| Someone else calls it: a guest, someone outside the organization, or an unknown caller | Answers as an outside caller, with answers only. The call goes to the agent's **External calls**. |
| It's rung into a group call | Joins, listens, and speaks only when someone says its name. It answers questions, and from 26.1231.1 does a few actions members ask for (see [Meeting actions and delegation](#meeting-actions-and-delegation)). |
| A meeting rings it, or it's invited | Joins under its own name for the member who rang or invited it. It can also join from a meeting link sent to it. Rings from outside the organization follow **Meeting invites from outside the organization**, and **Ask an admin** counts as declining. |
| Someone calls its own Teams Phone number | Answers as an outside caller. |
| It's busy or the call fails | Sends the caller a Teams message from its own account, at most once every 10 minutes for each caller: "I'm on as many calls as I can take right now. Please send me a message here, or try again in a few minutes." or "Sorry, I couldn't take your call just now. Please send me a message here, or try again in a few minutes." |
| It's free, on a call or in a meeting | Shows Available, In a call or In a meeting in Teams. |

A member is someone in the agent's project who signs in to AgentZ with the same Microsoft 365 account. AgentZ goes by the Microsoft account, never by the display name. A guest counts as an outside caller.

What it can't do:

- It can't join a group call that's already running unless someone rings it from the call. Microsoft doesn't allow this. To bring it in, use **Add people** in the call.
- It can't join live events or meetings held on personal Microsoft accounts.
- When it's turned off, or the service is down, it stops showing Available in Teams within about two minutes, and it can't send a message about a missed call, because the call never reaches AgentZ.

#### What you need in Microsoft

1. The Entra app from Part 1 of the [Microsoft 365 setup playbook](microsoft-365-setup.md#part-1-entra-id-app-sharepoint-onedrive-outlook-and-teams-chats). An Entra administrator gives it three permissions:
   1. In the [Entra admin center](https://entra.microsoft.com), open **App registrations**, choose the app, then **API permissions → Add a permission → APIs my organization uses**.
   2. Search for **Azure Communication Services**. Choose **Delegated permissions**, tick **Teams.ManageCalls** and **Teams.ManageChats**, and add them.
   3. If **Azure Communication Services** isn't listed, ask someone with PowerShell to run these two lines as an Entra administrator, then search again:

      ```powershell
      Connect-MgGraph -Scopes "Application.ReadWrite.All"
      New-MgServicePrincipal -AppId "1fd5118e-2576-4263-8130-9503064c837a"
      ```

   4. Choose **Add a permission → Microsoft Graph → Delegated permissions**, tick **Presence.ReadWrite**, and add it. This lets the agent show its status in Teams.
   5. Choose **Grant admin consent**. You can also do this later with **Give admin consent** in AgentZ.
2. An Azure Communication Services resource for the organization, in the same Microsoft tenant as the agents' accounts. It's a service you create in the Azure portal; you don't need an Azure server or virtual machine. The one from [3.1 in the setup playbook](microsoft-365-setup.md#31-create-the-communication-services-resource) works. Copy its **Primary connection string**.
3. The agent's own Microsoft 365 account with a Teams licence (see [4.1 in the setup playbook](microsoft-365-setup.md#41-accounts-and-licences)), connected in AgentZ: open the agent, then its **Microsoft 365** section, and choose **Connect its own account**. A new licence can take up to a day to reach Teams.
4. A Teams Phone licence on that account, only if the agent should have its own phone number.

Don't use this account for calls in another product at the same time, because both would ring and either could answer.

Agents don't sign in again: AgentZ uses the sign-in each agent already has. See Microsoft's [Teams identity quickstart](https://learn.microsoft.com/en-us/azure/communication-services/quickstarts/manage-teams-identity) and [set presence](https://learn.microsoft.com/en-us/graph/api/presence-setpresence?view=graph-rest-1.0).

#### Turn on the service on the server

Whoever runs the server turns it on. A new install asks "Answer Microsoft Teams calls by agent name?". On a server that's already installed, they run `sudo bash /srv/agentz/install.sh --teams-calling on`, which keeps the version the server already runs. The service uses up to 4 GB of memory during calls, on top of what AgentZ needs. Each call uses about 70 MB more in its first 40 minutes, then about 10 to 13 MB more an hour until it ends. We measured this with a stand-in for Microsoft's calling software, so check the figure during your first long real call: **Settings → Organization → Microsoft 365**, under **Teams calls to an agent's own account**, shows "Service running, … calls in use, … MB of memory". See [Teams calls by agent name](install-new-server.md#teams-calls-by-agent-name) in the install guide.

Until the service runs, AgentZ shows "This server doesn't run the Teams calling service yet." The service runs separately, so if it stops, chats, web calls, phone calls and Recall meetings keep working.

#### Set it up in AgentZ

On the web, as an organization owner or admin, in the project whose agents should take calls:

1. Open **Settings → Organization → Microsoft 365**.
2. Under **3. Microsoft Teams Voice Calls**, turn the switch on, paste the **ACS Connection String** and choose **Save**. Skip this if it's already saved.
3. In **Teams calls to an agent's own account**, below section 3, turn on the switch. It stays greyed out until the connection string is saved, with "Save the Azure Communication Services connection string above first."
4. Choose **Give admin consent** if you didn't grant it in Entra. Accept as an Entra administrator.
5. Turn on the switch next to each agent that should take calls. An agent without its own account says "Connect its own Microsoft 365 account in the agent's settings first", and its switch is greyed out.
6. Wait about a minute, then choose **Refresh**. The agent shows **Ready for calls**. **Connecting** means it's still signing in; **Offline** means it isn't reachable.
7. Choose **Test** next to the agent. It checks each step in order, without placing a call, and stops at the first one that fails:
   1. Teams calling service answers
   2. Azure Communication Services connection works
   3. Agent's own account is signed in
   4. Admin consent is given
   5. Agent can sign in to Teams calling
   6. Agent can show its status in Teams
   7. Agent is connected and waiting for calls
8. Ask a member to call the agent by name in Teams.

Calls use **Standard** voice until you set **Default call mode** to **Live** under **Settings → Organization → Services → Voice calls** (see [Live voice](#live-voice)).

The card also shows "Service running" with the number of calls in use, and for each agent its last call (**Last call**, **Last group call**, **Last phone call** or **Last meeting**) and its last problem. The agent's own **Microsoft 365** section shows **Teams calls:** and its state; on Android it's the **Teams calls** row.

Turning an agent off, archiving it, disconnecting its account or pausing its project ends its calls and signs it out of Teams. Changes to the switches are in the audit log. The connection string and the agent's sign-in are stored encrypted and never shown.

To have agents join Teams meetings under their own name too, open **Settings → Organization → Services → Meetings** and turn on **Join Teams meetings with the agent's own account** (see [Teams meetings on the agent's own account](#teams-meetings-on-the-agents-own-account)).

#### What the messages mean

| AgentZ says | What to do |
| --- | --- |
| This server doesn't run the Teams calling service yet. | The service isn't turned on for this server. Ask whoever runs the server. |
| The Teams calling service isn't running or can't be reached. | The service stopped. Ask whoever runs the server to check it. Other calls and chats still work. |
| This agent has no Microsoft 365 account of its own. Connect one first. | Choose **Connect its own account** in the agent's **Microsoft 365** section. |
| The agent's Microsoft sign-in has expired. Connect its account again. | Choose **Switch account** in the agent's **Microsoft 365** section and sign in as the agent again. |
| Microsoft hasn't been given consent for Teams calling. An Entra admin must grant it. | Add the permissions above and choose **Give admin consent**. |
| The Azure Communication Services connection is missing or was refused. Check the connection string. | Copy the **Primary connection string** again and save it. |
| Azure Communication Services refused the agent's account. Check the admin consent and that the resource is in the same tenant. | The resource must be in the same Microsoft tenant as the agent's account. |
| The agent's Microsoft account needs a Teams license. | Assign one in the Microsoft 365 admin center. Allow up to a day. |
| The agent isn't connected to Teams yet. Turn it on, wait a minute and test again. | Wait a minute and choose **Test** again. If it keeps saying this, ask whoever runs the server to check the service. |
| The server was already on its maximum number of Teams calls. | Too many calls at once. The server's administrator can raise the limit if there's enough memory. |
| Microsoft couldn't be reached. | Try again. If it keeps happening, check the server's internet access. |
| Nobody admitted the agent from the lobby. | Admit the agent from the meeting lobby next time. |

#### Other ways to call

- An agent's phone number, through the Azure Communication Services resource (see [Calls](microsoft-365-setup.md#49-calls)), keeps working without this service. It's the backup if Teams calls stop.
- Recall is still needed for Google Meet and Zoom meetings, and it's the fallback for Teams meetings when the agent's own account can't join.
- From 26.1231.1, the experimental **Call an agent by name in Teams** switch is gone. If you used it, set up Teams calls by name instead.

Going back to 26.1229.1 or older means restoring the backup taken before the update.

Microsoft retires Azure Communication Services as a standalone service on 30 September 2028 ([Microsoft's retirement guide](https://learn.microsoft.com/en-us/azure/communication-services/acs-retirement-and-breaking-changes-guide)).

#### Check Teams calls by name

Once, with real accounts. AgentZ's own tests of Teams calls used a stand-in for Microsoft's software, so run this check before relying on them. You need an agent set up as above, two members (Mia and Sam) and someone outside the organization (Olga). Keep the settings open and choose **Refresh** after each step.

1. Choose **Test**. Every step passes, and the agent shows Available in Mia's Teams.
2. Mia calls the agent by name in Teams and asks "What can you help me with?" It answers within a few seconds and shows In a call. Afterwards, the call is in Mia's private chat with the agent, and Sam can't see it.
3. Olga calls the agent. The call is in **External calls**, and the agent tells her nothing about members' chats or files.
4. Mia calls Sam, then uses **Add people** to ring the agent. It joins and stays silent until someone says its name.
5. With **Join Teams meetings with the agent's own account** on, Mia starts a meeting and rings the agent from **People**. It joins under its own name, and **Meetings** in its chat shows "Route: the agent's own account".
6. If the agent has a Teams Phone number, call it from a mobile. The call is in **External calls**.
7. In a group call, Mia alone says "Ava, create a ticket to fix the printer." The ticket is on the Board, made for Mia.
8. Ask whoever runs the server to stop the service with `docker compose stop teams-calling`. Chats, web calls and phone calls on the ACS number still work, and the settings say the service isn't running. Then they start it again.

### Recognize callers with a PIN

From 26.1231.1, members can call an agent's phone number from their own phone and be answered as themselves. A phone number alone doesn't prove who is calling, because caller ID can be faked, so the member also enters a PIN on the keypad. It is off by default: until you turn it on, every phone caller goes to the agent's **External calls**.

To turn it on:

1. Open **Settings → Organization → Microsoft 365**.
2. Under **3. Microsoft Teams Voice Calls**, turn on **Recognize members who call by phone**.
3. Choose **Save**.

Each member then adds their **Work phone** and sets a **Phone PIN** (see [Call an agent from your phone](member-guide.md#call-an-agent-from-your-phone) in the member guide).

You can also see and set a member's number:

1. Open **Settings → Organization → Members**.
2. Open the member's actions and choose **Profile…**.
3. Under **Work phone**, enter the number in international format (for example +353 1 234 5678) and choose **Save**, or choose **Remove**.

You see the number and whether the member has set a PIN, for example "Locked after too many wrong PINs, until they set a new one". You never see the PIN, and only the member can set it. Removing the number removes the PIN too.

When you change a member's number and they had a PIN, their PIN is cleared. Before you save, AgentZ says "Saving a new number clears their PIN. They need to set a new one before their calls are answered as theirs." The member gets an email, "Set a new phone PIN", asking them to set a new one. Until they do, their calls go to **External calls**. If the server can't send email, tell them yourself.

How a call works:

- When a call comes from a member's number, the agent asks for the PIN. The member enters it and presses #, or presses * to skip.
- With the right PIN, the call goes where that member's Teams calls go: their private chat with the agent, unless you send these calls to the agent's shared chat.
- With *, a wrong PIN or no answer, the call goes to **External calls**, and the agent gives answers only.
- A caller has 3 tries in a call and 10 in an hour. After 5 wrong PINs in a row, the PIN is locked until the member sets a new one. Until then, their calls go to **External calls**.
- If a second person joins the call, it moves to **External calls**.
- Calls from a conference bridge number are never asked for a PIN.
- The audit log records each accepted, wrong, skipped and locked PIN against the member, never the number or the digits.

What this means for security:

- Anyone who hears the PIN request knows the number belongs to a member.
- Someone who fakes a member's number can lock that member's PIN by entering wrong PINs. They never get access without the PIN.

## Meetings

From 26.1223.1, agents join meetings through your organization's own Recall.ai account. Open **Settings → Organization → Services → Meetings** (owners and admins). From 26.1224.1, Meetings is under Services, below the service cards ("Joining, Recall account and invites"), with the sections **Joining**, **In the meeting**, the Recall account, **Approximate cost** and **Invites received**:

1. Choose the **Region**, paste the **API key**, add a webhook in Recall with the **Webhook address** and **Events to select** shown, and paste its **Webhook signing secret**.
2. Choose **Test connection**, then **Save**.
3. Use the **Meetings** switch to turn meetings on or off for the whole organization, and **Live voice in meetings** to let agents on **Live** answer aloud.

**Approximate cost** shows the estimate: about $0.75 an hour for each agent in a meeting, plus about $4.80 an hour for live voice, billed by Recall and xAI, not by AgentZ. **Remove the Recall account** makes agents in a meeting leave within about 5 minutes. For the full steps, see [Meetings](microsoft-365-setup.md#411-meetings) in the Microsoft 365 setup playbook.

![Settings → Organization → Services → Meetings](images/org-admin/org-meetings-settings.png)

### Long meetings and calls

From 26.1231.1, an agent can stay for the whole of a long meeting or call. Neither you nor members set a time limit; the server has a safety limit of 24 hours per meeting or call (standard Teams calls used to end after 2 hours).

- The agent takes running notes during the call, so members can ask about anything said earlier, on live voice or **Standard**. On **Standard** it takes them only when someone speaks to it. The notes are for that meeting only and are gone within a minute of it ending.
- The recap covers the whole meeting. If one part of the transcript can't be read, the recap has the rest and names the missing part by its times.
- The recap can arrive up to about 90 seconds after the meeting ends.
- **Create tickets** under a recap takes up to 50 actions at once.
- Live voice that fails is tried again up to five times, after 2, 5, 10, 20 and 40 minutes. A standard Teams or phone call that stops hearing starts listening again within seconds, and hangs up after five failed tries.
- While the agent waits for a code or password, the call doesn't listen, and the agent asks for it to be typed in the chat.

The running notes use the agent's own model, so long calls cost a little more. By our estimate, not a measurement: a three-hour live call makes about 15 to 20 extra short requests, and a call under about ten minutes makes none. A three-hour recap reads about as much as before.

From 26.1223.1, members can also send an agent a meeting link and ask it to join, and an agent with its own mailbox picks up a late invite within about a minute. See "Invite an agent to a meeting" in the [Member guide](member-guide.md#invite-an-agent-to-a-meeting).

### Meeting actions and delegation

From 26.1231.1, in a Teams group call or a Teams meeting that an agent joined with its own account, members can ask the agent out loud to:

- create a ticket ("AVA, create a ticket to fix the printer")
- comment on a ticket ("AVA, comment on ticket 12 that the part arrived")
- review a ticket on the Board ("AVA, review ticket 12")
- take a note ("AVA, take a note that we moved the launch to Friday")
- give work to another agent ("Ava, have Legal review the contract I just uploaded")

It needs [Teams calls by name](#teams-calls-by-name). It doesn't work in meetings joined through Recall, or in Google Meet or Zoom. Requests work in English only. A request in another language is answered like any other question, and nothing is done.

#### Turn it on or off

It's on by default once agents take Teams calls. Open **Settings → Organization → Services → Meetings** and, under **In the meeting**, turn **Actions by voice in Teams** on or off. The switch shows only when the server runs Teams calling. Requests still waiting when you turn it off aren't done, and the chat says "Requests by voice are switched off, so I haven't done it." On Android, **Services → Meetings** shows the setting, but you change it on the web.

![Services → Meetings, with Actions by voice in Teams under In the meeting](images/org-admin/meetings-voice-actions.png)

[The same screen in dark theme](images/org-admin/meetings-voice-actions-dark.png)

#### Whose access the agent uses

Each request runs in a new private chat between the agent and the member who asked, with that member's access and approvals. It can use only what that one action needs. A note stays in that private chat. A ticket made with "create a ticket" belongs to the agent that was asked. Work for another agent has its own rules (see [Work for another agent](#work-for-another-agent)).

A ticket request also carries what was said just before it, up to 12 lines from the last 5 minutes, so "AVA, create a ticket for that" works. It's quoted as background in the member's private chat, and nothing in it is treated as a request. It stays in that private chat and in the record of the agent's work on the ticket, like any other message there. The other actions, including work for another agent, don't include it. Nothing said while the agent waits for a code or password is kept.

#### Work for another agent

"Ava, have Legal review the contract I just uploaded" makes a ticket for Legal and starts it. The ticket has the request and at most one file from the Teams chat, and nothing else that was said.

- **Which agent:** any active agent in the project that the member who asked can give a ticket to. An exact name goes ahead. For a partial name, or one that fits several agents, the agent asks in the chat, one agent at a time and at most three. An agent the member can't use is treated like a name that doesn't exist: "I can't find an agent by that name that you can use, so I haven't done it."
- **Which file:** a file whose name fits goes ahead if it's the only one. Otherwise the agent asks about the latest files in the chat in the same way. The file must pass the checks in [Teams files](#teams-files).
- **Someone else's file:** when AgentZ can't confirm that the member may open it, the agent asks the owner in the chat, for example "Sam, can Mia use your file "Contract.pdf" …? Only you can reply yes or no, within 10 minutes." Only the owner's **yes** counts. It lends that one file to that one ticket. The work, its access and its approvals stay with the member who asked, and nothing else of the owner's is used.
- **Whose access:** the other agent works as the member who asked, and that member's usual approvals apply.
- **Who can read it:** the ticket is in no workstream, so everyone who can see the project's Board can read the request and open the file. The agent says so in the chat ("People who can see the ticket in AgentZ can open its file."). A guest who opens the link sees no ticket.

Only the member who asked can answer the agent's questions about which agent or file. Each has 10 minutes, and no answer cancels the request.

The agent posts the ticket's number and link, for example "Legal has this as ticket CS-12", then one more message when the work is ready ("Legal's review is ready. Ticket CS-12"), needs an answer or approval from the person who asked, or couldn't finish. What the other agent found is only on the ticket. These messages name the other agent only while everyone in the chat is a member of the project; otherwise they say, for example, "This is with the other agent as ticket CS-12". The questions do name the agent and the file, so guests in the chat can read those. This also works after the call has ended or the server restarted.

#### When the agent isn't sure who asked

If Teams showed one member, and nobody else, speaking during the request, the agent does it and says "I'm on it. I'll post in the chat when it's done." Otherwise it says "I've put that in the chat to confirm." This also happens on standard voice, which can't tell who spoke. In the Teams chat, it then posts: "I wasn't sure who asked. Can the requester confirm this request: …? Reply yes or no within 10 minutes."

- The first member to reply **yes** confirms it, and it runs with that member's access.
- A **no**, or no reply in 10 minutes, cancels it.
- The reply must be just yes or no. A reply to a different message doesn't count.
- Guests, people from other organizations and members without access to the agent can't confirm. The question stays open for those who can.
- People sharing one microphone or Teams account count as that account.
- Only one request at a time can wait in a chat. Otherwise the agent says "There's still a request waiting in the chat. Please answer that one first."

#### What the Teams chat shows

The chat shows only the request as it was said and the ticket number, for example "Created ticket CS-12." It never shows a ticket's title, a review or a note, because guests may read the chat. If the request needs an answer or an approval, the chat says "This needs an answer or approval from the person who asked, in AgentZ.", and that person finishes it in AgentZ, even after the call has ended.

A review is posted as a comment on the ticket, which everyone who can open the ticket can read. When the request was confirmed in the chat, the agent reviews only from what everyone in the Project can see: not Knowledge, the member's own memory or tickets in private workstreams.

#### Who can do what

| Person | Can |
| --- | --- |
| Organization owner or admin, Super Admin | Turn **Actions by voice in Teams** on or off, on the web |
| Member with access to the agent | Ask for an action, or confirm one, and see only their own private chat about it. For work for another agent, choose the agent and file when asked; only agents they can use are offered |
| Owner of a file shared in the chat | Allow or refuse its use for someone else's request, when the agent asks them |
| Guest or anyone else | Neither ask nor confirm. They see what the agent posts in the Teams chat |

Each request, confirmation, refusal and result is recorded in the audit log, without the words that were said. The words are stored encrypted and removed once the request is settled.

## Meeting invites

From 26.1218.5, agents with their own Microsoft 365 mailbox accept Teams meeting invites from members of their project automatically (see "Invite an agent to a meeting" in the [Member guide](member-guide.md)). You decide what happens with invites from anyone else.

1. Open **Settings → Organization → Services → Meetings**. From 26.1224.1, meeting invites are part of the Meetings page: the rule is under **Joining** and the invites are in the last section, **Invites received**. Only owners and admins see it.
2. Under **Meeting invites from outside the organization** ("An agent with its own Microsoft 365 mailbox accepts invites from members of its Project and joins at the start. This is what it does with invites from anyone else."), choose:
   - **Decline** (the default): the agent declines them.
   - **Ask an admin**: owners and admins get an alert, for example "Liam Chen invited Ada to "Supplier pricing review". Accept or decline it in Settings." The alert opens this page with the invite highlighted.
   - **Accept**: the agent accepts them like members' invites.
3. You see "Meeting invite rule saved".

**Invites received** lists the agents' invites: the subject (or "Untitled meeting"), "For" the agent and "from" the organizer, the time, and **From outside** for outside invites. With none it says "No meeting invites yet."

- A waiting invite has **Decline** and **Accept**. Accepting shows, for example, "Ada will join the meeting"; declining shows "Invite declined".
- Other invites show **Accepted**, **Declined** or **Cancelled**. An accepted one also has **Remove**: confirm **Remove from this meeting?** with **Remove**, and the agent declines it for every occurrence.

![Meetings, Joining: Meeting invites from outside the organization set to Decline](images/org-admin/meeting-invites.png)

From 26.1218.7, on Android, open the organization settings and tap **Services → Meetings** (from 26.1224.1) for the same rule (**Decline**, **Ask an admin** or **Accept**) and each project's invites, with **Decline**, **Accept** and **Remove**. With none, it says "No meeting invites yet."

![Meeting invites on Android](images/org-admin/android-meeting-invites.png)

### Join Teams meetings when added

From 26.1223.1. Under the outside-invite rule, **Join Teams meetings when added** lets a member of an agent's project add the agent to a Teams meeting by name. It's off by default. It needs the agent's own Microsoft 365 account, Recall set up for meetings (from 26.1231.1, or [Teams meetings on the agent's own account](#teams-meetings-on-the-agents-own-account) for agents with Teams calls on), and a server reachable from the internet, and only people in the same Microsoft 365 organization count as members.

- The agent joins at once if the meeting is running, otherwise when its call starts. One add covers one meeting: the call running then, or the first one within 24 hours. **Meet now** meetings work; plain group calls don't.
- It doesn't answer the ring. Microsoft doesn't charge for this; Recall and live voice cost as usual.
- Each agent shows **Listening** or **Not listening** with the reason. **Microsoft refused this: payment or limit** means Microsoft turned the agent's chat subscription down for licensing, billing or a limit; it stops until you save the switch again.

See [Join when added to a Teams meeting](microsoft-365-setup.md#join-when-added-to-a-teams-meeting) for details and a test.

### Teams meetings on the agent's own account

From 26.1231.1. Once [Teams calls by name](#teams-calls-by-name) is set up, **Join Teams meetings with the agent's own account** appears under **Joining**. With it on, agents with Teams calls turned on join Teams meetings under their own name instead of through Recall. It works for meetings that ring or invite the agent, and for meeting links sent to it.

- If the agent's own account can't join, or the Teams calling service is down, Recall joins instead when it's set up. AgentZ first makes sure the first try is over, so the agent is never in a meeting twice. After a dropped connection, this can take a few minutes.
- Recall isn't sent when the agent was left in the lobby, when nobody else came, or when the agent is already in the meeting.
- Zoom and Google Meet always use Recall.
- **Meetings** in the agent's chat shows "Route: the agent's own account", "Route: Recall", or "Route: Recall, because the agent's own account couldn't join." with the reason.

![Join Teams meetings when added, under Joining](images/org-admin/meeting-invites-teams-added.png)

## Teams messages to agents

From 26.1218.5, AgentZ decides by who sent a Teams message where it is written and whose access the agent uses:

- **A member writing to the agent 1:1**: the message goes to that member's private chat with the agent, and the agent works with the member's own access. A member here is someone in the agent's project, signed in with your organization's Microsoft account, who is not a guest.
- **Group chats and channels where everyone is a member of the agent's project** (no guests, nobody from another organization): from 26.1218.5-rc2, the agent works as the person who wrote, with their access. The conversation is kept in that person's own private chat for it, titled "Teams:" and the chat's name (or "Teams group chat" or "Teams channel").
- **Other group chats and channels**: answers only, for everyone, members included, because guests and people from other organizations can read the replies there. When someone joins or leaves, the change applies within about a minute.
- **Guests, people outside the organization, and senders AgentZ can't identify**: answers only, written to the agent's **External messages**.

Answers-only group chats and channels are written to **External messages** too. Each Teams conversation there is kept separate from the others. **External messages** is one chat per agent, like **External calls**. Only owners, admins and Super Admins can read it, and nobody can post in it.

To read it:

1. In the agent's chat, choose **Private**, then open the private chats menu (the chat title at the top).
2. Choose **External messages**, the last item, next to **External calls** if the agent has any. It shows only once the agent has External messages.
3. **External messages with** and the agent's name says "Teams messages from people outside the organization, and from Teams group chats and channels. Only admins can see them." Each message shows "From Teams" or the agent's name, with the date and time. It is read-only. With none it says "No external messages yet."

![External messages in the private chats menu](images/org-admin/external-messages-menu.png)

![External messages with Front Desk](images/org-admin/external-messages.png)

### Teams messages to an agent's own account

From 26.1223.1, people can also message an agent's own Teams account directly. In the agent's **Microsoft 365** settings, turn on **Answer Teams messages to its own account**. It's off by default and covers 1:1 and group chats, not channels. In group chats the agent answers only when @mentioned or named. If anyone outside the organization is in the chat, every reply waits for approval. The Teams app still answers outsiders by itself, but only from knowledge marked shareable. See [4.6](microsoft-365-setup.md#46-teams-messages-to-the-agents-own-account) in the Microsoft 365 setup playbook.

### Teams files

From 26.1231.1, an agent answering a member in a Teams chat or meeting chat can put a file shared there on a ticket for another agent, for example "have Legal review the contract I just uploaded". It needs no new Microsoft permission. It does need:

- **OneDrive on the agent's account:** the agent's own Microsoft 365 account needs a licence that includes OneDrive.
- **Files from your own organization:** the file must be in your organization's SharePoint or OneDrive. Files from another organization are refused. If your organization keeps files in several regions, files kept in another region are refused too.
- **A member who may open it:** the member who asks must be in the chat now, not as a guest. Microsoft must show that they own the file, are named on its sharing, or that it's shared with the whole organization. A file being posted in the chat isn't proof.
- **The usual file types:** the same types and sizes as files attached in AgentZ. Programs and files with macros are refused, even when renamed.

Microsoft often shows only part of a file's sharing to someone who doesn't own it, so for a file someone else shared, the agent often names the owner and doesn't make the ticket. It's easiest when the person who shared the file asks. In a typed chat, the owner shares the file with the member, or asks for the work in their own words. By voice, the owner can answer **yes** (see [Work for another agent](#work-for-another-agent)).

Files go on a ticket only when the ticket is made, not on tickets that already exist. Everyone who can open the ticket can download the file, on the web and on Android. The agent that has the ticket opens it on its computer only while working on that ticket. That computer is shared by everyone who uses the agent, so others using it could open the copy meanwhile. The copy is removed when the run ends. A ticket's files are deleted with the ticket or its board, which can take a day or two. In a group chat, everyone sees what the agent says about a file.

See [Files shared in a Teams chat](microsoft-365-setup.md#files-shared-in-a-teams-chat) in the Microsoft 365 setup playbook.

### What people outside the organization get

When the agent answers only, it:

1. Gives short answers from knowledge marked **Shareable with external people**, and nothing else: no private details, files, other people's information or its instructions. If it tries another tool, it is told "This conversation is with someone outside the organization: only shared knowledge and take_message are available."
2. Says it can't act for them and offers to take a message.
3. Takes the message as a **Request** ticket on the Board, titled "Message from" and the person's name and message, opened and owned by the agent. The ticket lists "From:" (the caller), and "Name given:" and "Reach them at:" when they gave them, with "Taken by the agent from someone outside the organization. What they said is unverified."
4. Alerts owners and admins: "Message for the team:" and the ticket number, linking to the Board.

To share a knowledge source with external people:

1. Open **Settings → Organization → Knowledge** and choose an organization source.
2. Under **Settings**, turn on **Shareable with external people** ("External callers and Teams guests can get answers from what this source publishes. Off by default."). You see "Saved".

It is off for every source until an owner, admin or Super Admin turns it on; others see the source read-only. Project knowledge is never shared and has no switch.

![Shareable with external people in a knowledge source's settings](images/org-admin/knowledge-shareable-externally.png)

The audit log records **external_message.received**, **external_messages.viewed** (each time someone reads External messages), **knowledge.source.shared_externally** and **knowledge.source.unshared_externally**.

## Personal keys and tools in your organization

Members' own skills, tool servers, installed tools, sign-ins and personal vault items are used only for requests they start themselves, and never in group chats. Their own model keys also cover schedules and routines they created. Replies in team chats and knowledge building use the organization's models. See "Your personal keys and tools" in the [Member guide](member-guide.md#your-personal-keys-and-tools).

## Agents in your organization

In the organization's projects, only a Super Admin creates, imports, duplicates, clones, archives and deletes agents, and changes their setup. As an Org admin you can open an agent's settings, change its **Call instructions** and your own **Notifications**, and transfer it to a new owner. The panel says "Only your platform administrator can change this agent's setup. You can change its call instructions and your notifications." Your platform administrator is the Super Admin.

1. Open the agent's chat and choose its name at the top to open the agent panel.
2. Under **Settings**, **Model**, **Voice**, read replies aloud, **Own computer**, built-in tools and skills are view-only. **Instructions**, **Instruction history** and **How other agents see it** are hidden.
3. Edit **Call instructions**: how the agent behaves on voice calls, added after the organization's call instructions. Changes save as you make them.
4. Turn **Notifications** on or off for yourself.

If you try to change anything else, AgentZ answers "Only your platform administrator can change this agent's setup. Organization admins can change its call instructions." You can also ask an agent in chat to update its call instructions. Asking it to change anything else gets "Only your platform administrator can change an agent's setup in this organization. Organization admins can change its call instructions in the agent's settings." The organization-wide call instructions under **Settings → Organization → Services → Voice calls** stay yours to edit.

The panel's **Activity** section lists the agent's latest runs; **See all** opens the full list with filters. See "See an agent's activity" in the [Member guide](member-guide.md).

![The agent panel: computer, routines and settings](images/org-admin/bot-settings.png)

The agent's right-click menu in the sidebar shows **Pin**, **Move to**, **Mark as Unread**, **Snooze**, **Edit Profile** (opens its settings, view-only apart from **Call instructions**), **Transfer ownership…**, **Export chat**, **Clear shared chat** (previously **Clear conversation**) and **Delete all my private chats with** and the agent's name. In the agent panel's **…** menu you keep **Transfer ownership…**, **Clear shared chat** and **Delete all my private chats with** and the agent's name. An agent's title, for example "Sales Manager", shows under its name; only a Super Admin can set it. **New agent**, **Agent templates** and **Import an agent** are not shown to you in the organization's projects.

On Android, the agent's settings show the same banner. **Notifications** and **Call instructions** are editable. The name, avatar, **Model**, **Thinking**, **Own computer**, **Read replies aloud**, **Voice**, **Reply in short texts** and the permission switches are view-only: they show their value as plain text, such as **On** or **Off**. **Instructions**, their history, **How other agents see it** and **Export** are hidden. The agent profile no longer offers **Duplicate**, **Archive**, **Delete** or **Get an email address**; chat export, **Clear shared chat** and **Delete all my private chats with** and the agent's name stay. In the organization's projects, **+** doesn't offer **New agent** or **Import an agent**, and a template's **Create agent** button reads "Only your platform administrator can create agents here." (Your platform administrator is the Super Admin.)

![Agent settings on Android for an Org admin: the banner, Notifications editable, the rest shown as plain values](images/org-admin/android-agent-settings.png)

In your personal project, nothing changes: you create, import and configure your own agents there.

### Import agents from a roster

From 26.1218.6. You can set up a whole project of agents from one Excel spreadsheet, and export a project's agents to the same layout. Only Super Admins and the organization's owners and admins with a non-guest seat in the project can do this. Anyone else sees "You can't import agents here. Only Super Admins and organisation owners or admins with a seat in a Project can."

1. Open **Settings → Organization → Agent roster** ("Add many agents at once from a spreadsheet.").
2. Choose the **Organisation** and the **Project**. If you manage only one organization, it's already chosen. Changing either clears any check you've run.
3. Choose **Download template** to get agent-roster-template.xlsx, and fill in one row per agent (up to 500 rows, 3 MB). Keep the header row exactly as it is.
4. Choose **Import roster** and pick the file. AgentZ checks every row ("Checking every row…") and writes nothing yet.
5. If there are problems, fix them in the file (see below) and choose **Check again**, or **Import roster** to pick the fixed file.
6. When the file is clean, review the preview, then choose **Create** with the number of agents (for example **Create 4 agents**).
7. **Create these agents?** names the organisation and project ("4 agents will be added. Nothing already there is changed."). Choose **Create agents**.

The result reads, for example, "Created 4 agents. Added 3 new departments." Choose **Import another roster** to start again. New agents don't start work until someone asks them to.

![Agent roster with Organisation and Project](images/org-admin/agent-roster.png)

#### The template's columns

| Column | What to enter |
| --- | --- |
| Agent ID | Optional. Your own id for the agent, such as TPF-01 (up to 40 characters). It must be unique in the file and in the project. |
| Tier | A label for people reading the roster (up to 60 characters). It grants nothing. |
| Department | The agent's department. If the project already has the department, the agent joins it; otherwise the department is created. Spell each new department the same way on every row. |
| Agent Name | Unique in the file and in the project. |
| Agent Job Title | The agent's title. |
| Reports To | Another agent's exact name, job title or Agent ID (from 26.1218.7), from the file or the project, or "Human Leadership Team" for an agent at the top. Reporting lines stay within one project. |
| Primary LLM (OpenRouter) | A model id exactly as your organization's OpenRouter connection lists it, such as provider/model. |
| Fallback LLM (OpenRouter) | Optional. A different model id from the same list. |
| Thinking Level (Main & Fallback) | Optional. One level for both models, which each model must support. Blank uses the model default. From 26.1223.1, the check uses the levels OpenRouter publishes for each model, then AgentZ's catalog; a model that doesn't reason allows only Off. |
| Call Voice (xAI Grok) | Optional. A voice from your organization's own xAI Grok connection, by its id or full name, such as Ara. |
| Voice (ElevenLabs) | Optional. A voice from your organization's own voice service, by its id or full name, such as "Aoife - Irish Professional". |
| Core Role & System Instructions (Copy-Paste Ready) | The agent's instructions. |
| How Other Agents See It (Directory Bio) | The short bio other agents see. |

Sheets in the older 10-column layout, without Agent ID and the two voice columns, still import.

#### Voices

Voices are looked up only in the organization you chose, never in another organization. Each agent gets both voices; the call mode decides which one a call uses. A blank voice cell keeps the agent on **Organisation default**. If your organization has more than one xAI Grok connection, choose one under **Call voices from** (**Choose an xAI Grok connection**) and check the file again. You can change an imported agent's voices later in its settings (see [An agent's own call voices](#an-agents-own-call-voices)).

#### Fix problems

Problems are listed under **Problems to fix** by **Row**, **Column**, **Value**, **Problem** and **How to fix it**, and nothing is imported until the whole file is clean. Choose **Download error report** to get them as agent-roster-problems.xlsx. Common ones:

- **Reports To matches more than one agent:** "Use the agent's name, which is unique, instead."
- **Reports To not found or in a circle:** use an agent's exact name, job title or Agent ID, or "Human Leadership Team".
- **Model not offered:** "Use a model id exactly as your OpenRouter connection lists it, such as provider/model."
- **Voice not found:** "Use a voice's id or its full name, such as:" followed by some of your organization's voices.
- **Voice matches several voices:** "Use the voice's id instead:" followed by the matching ids.
- **No voice connection:** "Connect Grok in the organization's call settings, or leave the cell blank." For the ElevenLabs column: "Connect the voice service in the organization's services, or leave the cell blank."
- **Name already in the project:** the import only adds new agents. Give the agent another name.

![Problems to fix, with How to fix it](images/org-admin/agent-roster-errors.png)

#### The preview

The preview shows the destination, the new and existing departments, the reporting lines (top-level agents under **Human leadership team**), and each agent's **Agent ID**, **Primary model**, **Fallback model**, **Thinking** level and both voices (**Organisation default** when blank).

![The roster preview](images/org-admin/agent-roster-preview.png)

![Create these agents?](images/org-admin/agent-roster-confirm.png)

From 26.1223.1, for a reasoning model that publishes no thinking levels, the level is kept as written and the preview shows a note, for example "Row 3: mistralai/mistral-5-flash doesn't publish its thinking levels, so Max is kept as written." The note doesn't block the import. A level a model doesn't support still fails with the allowed levels, for example "Use one of: Off, Minimal, High."

![A thinking-level note in the roster preview](images/org-admin/agent-roster-thinking-note.png)

#### Good to know

- The import is create-only and all-or-nothing. Agents and departments already in the project are left as they are.
- Access is checked again when you choose **Create agents**. If the file or your access changed after the check, you see "The check is out of date, so nothing was imported. Check the file again before you import it."
- **Export roster** downloads agent-roster.xlsx with the project's agents, including their instructions, and writes voices by name (from 26.1218.7; by id when a name is shared or the voice isn't listed). Import accepts either. It holds no keys. Share it only with people who may see the agents' setup.

### An agent as a Microsoft 365 colleague

From 26.1223.1, an agent connected to its own Microsoft 365 account works like a colleague. In the agent's settings, under **Microsoft 365**, choose **Check setup** to see each thing it can do (**Account sign-in**, **Email**, **Calendar**, **Teams messages through the app**, **Teams messages to own account**, **Files**, **Meetings**, **Phone number and calls**) as **Ready**, **Needs setup**, **Off** or **Not tested**, with a read-only **Test** for each and a link to the setting that fixes it. For every step, see [Set up an agent as a Microsoft 365 colleague](microsoft-365-setup.md#set-up-an-agent-as-a-microsoft-365-colleague).

![Check setup for an agent](images/org-admin/m365-agent-setup.png)

#### Email replies

Set **Email replies** to **Off** (the default), **Draft for approval** or **Reply automatically**, and **Mail from outside the organization** (**Draft for approval** by default). Outside senders get answers from shareable knowledge only, and their requests become Board tickets. The agent can reply to the sender, reply all or forward, and attach files. Forwards and files need approval whenever outside mail is involved, whatever the setting. Drafts for outside senders wait under **Needs you** for the admin who keeps the agent's **External messages**, and expire after 72 hours. See [Email](microsoft-365-setup.md#45-email).

#### Files

The agent edits Excel workbooks live; a change to a range is refused only if those cells changed after it was prepared, and rows added to a table go through regardless. In Word and PowerPoint it makes exact text replacements, saved as a new version of the same file; it doesn't type alongside others, and an edit is refused if someone has the file locked. It can't create new Office files or add comments. Deleting, anonymous links, outside invites and copies to a wider audience always ask. See [Files](microsoft-365-setup.md#48-files-in-sharepoint-and-onedrive).

### Agent models

Two settings under **Settings → Organization → Services → Agent models** decide who changes and sees agents' models. Only a Super Admin can change them; you see them as **On** or **Off**. Both are **Off** by default.

- **Org admins can change agent models**: when your Super Admin turns it on, owners and admins can change an agent's model, fallback models and thinking level in the organization's shared projects. The rest of the agent's setup stays with your Super Admin.
- **Show agent models to members**: when it is off, members don't see which model or fallback models an agent uses, or the Project's default model, and a reply from a fallback model shows **Fallback reply** without the model's name. You always see the models.

![The Agent models group in Services, both Off by default](images/super-admin/organization-services-agent-models.png)

To change an agent's model when it is allowed:

1. Open the agent's settings. On Android, open the agent's profile and **Chat settings**.
2. Choose **Model**. **Organization default** is first, then every model the organization's key can use, each with its ID, context and price.
3. Type in the search box to narrow the list. If a model isn't listed, choose **Enter model ID**. On Android, type it under **Model ID** and tap **Use**. On Android, **Refresh** reloads the list ("The list comes from the key and refreshes every hour.").
4. Choose **Fallback models** to set the models tried, in order, when the main model fails. On Android, tap one to move or remove it.

From 26.1223.1, for an OpenRouter model that isn't in AgentZ's built-in catalog, **Thinking** offers the levels OpenRouter publishes for that model, for example Low, High and Max for mistralai/mistral-5-flash, and the agent runs at the level you saved, for its main model and its fallback models. Models in the catalog keep their own levels. If the model list can't be read, the saved level is left as it is.

![Thinking for an OpenRouter model outside the catalog, with Low, High and Max](images/org-admin/agent-thinking-openrouter.png)

![Model, Thinking and Fallback models in an agent's Chat settings on Android](images/org-admin/android-agent-model-section.png)

![The Model picker on Android: Organization default, then the key's models with context and price](images/org-admin/android-model-picker.png)

![Searching the Model picker on Android, with Enter model ID and Refresh](images/org-admin/android-model-search.png)

![Enter model ID on Android, with Model ID, Cancel and Use](images/org-admin/android-enter-model-id.png)

![Fallback models on Android, in order](images/org-admin/android-fallback-models-picker.png)

Changes to an agent's model are recorded in the organization's audit log.

### What members see about models, voice and memory

From 27.101.1, members don't see which companies supply the models, voice and memory your organization provides. In **Settings → Models** they read "Models are provided by your organization", and usage shows no provider. Owners, admins and Super Admins see it where they manage models. Anyone using their own key still sees theirs. For voice and memory, members read "Voices provided by your organization" and "Memory provided by your organization".

**AI data sharing** in the Android app still names each company to everyone, because it tells people who receives their data.

If those models can't answer, members read "Your organization's models can't answer right now. Ask an organization admin." You see the full error.

![Settings → Models for a member](images/org-admin/member-models.png)

### Tasks members teach an agent

From 27.101.1, members can [teach an agent a task](member-guide.md#teach-an-agent-a-task). A new task works only for the member who taught it.

- You see every taught task in the project, and can edit, share and remove them. The person who taught it stays its owner.
- To let everyone in the project use one, choose **Share with everyone** on its card. If the member edits it later, it stops being shared until you share it again.
- Tasks taught before the update stay shared, and so do tasks an admin teaches.
- There's no switch to stop members teaching.

## Transfer ownership of an agent

Available from version 26.1214.5. Every agent has an owner, shown as **Owner:** and their name, under the agent's name in the agent panel. An agent acts for its owner: it uses the owner's computer, phone and calendar.

1. Right-click the agent in the sidebar and choose **Transfer ownership…**. You can also open the agent panel, choose **More actions** (**…**) and **Transfer ownership…**. On Android, use **Transfer ownership…** in the agent's Chat settings.
2. The dialog shows who owns it now. Under **New owner**, choose a member of the agent's project and choose **Continue**.
3. Read what changes and choose **Transfer** (or **Back** to pick someone else). Nothing changes until you choose **Transfer**.

![The agent panel shows its owner](images/org-admin/bot-owner.png)

![Transfer ownership: choose the new owner](images/org-admin/transfer-pick.png)

After the transfer:

- The agent is the new owner's: it uses their computer, phone and calendar, and calls go to them.
- A dedicated agent computer moves with it; the project's Team computer stays with the project.
- On the previous owner's computers it counts as someone else's agent, so it can use them only where they allow other people's agents.
- Chats and memory stay with the agent. Routines stay with whoever created them.
- The new owner is notified, and the change is recorded in the organization's audit log.

Only owners, admins and Super Admins can transfer agents. Guests cannot own agents, and agents in a personal project cannot be transferred ("Agents in a personal project can't be transferred."). If no one else can own it, the dialog says "No one else in this project can own it. Guests can't own agents."

## See your organization's services

Your organization's **Memory**, **Voice**, **Models** and **Image and video** connections are managed by the Super Admin. You can see them but not change them, except **Memory between agents** (see [Choose whether agents share memory](#choose-whether-agents-share-memory)). Sign-in (Microsoft Entra, Google Workspace) and Microsoft 365 stay with you.

1. Open **Settings → Organization** and choose **Services**. The page shows "Managed by a Super Admin."
2. Each card shows the provider, its label, the last four characters of the key, its status (**Working**, **Failing** or **Not tested yet**) and when it was last tested. Switches such as **Allow platform voice** and **Members may use their own keys** show as **On** or **Off**.
3. Choose **See usage** to see what the services cost (see [Review usage](#review-usage)).
4. From 26.1224.1, Services also has **Voice calls** on the **Voice** card ("Live voice and call settings") and **Meetings** below the cards ("Joining, Recall account and invites"). Owners and admins can change both; see [Live voice](#live-voice) and [Meetings](#meetings).

When a Super Admin connects **Models**, the main, fallback, image and video models are chosen from the list of models the organization's key can use. The same list, with search, appears wherever an agent's model or fallback models are picked, after **Organization default**. You see it on an agent only if your Super Admin turns on **Org admins can change agent models** (see [Agent models](#agent-models)).

A project can also have its own voice or models, set by a Super Admin in its **Settings for this project** (see [Organize projects and sections](#organize-projects-and-sections)). You can see it but not change it, unless **Members may use their own keys** is on.

![Services, read-only for Org admins: Managed by a Super Admin](images/org-admin/services.png)

On Android, open **Settings → Organization → Services** to see the same cards read-only. From 26.1224.1, it also opens **Voice calls** and **Meetings**, including the rule for meeting invites and the invites waiting. Connect, test or remove live voice and the Recall account on the web. A service without a connection shows **Not connected** ("Off until a Super Admin connects it."), and **Members' own keys** shows whether members may use their own keys, for example **Not allowed**. **Models** lists the **Main model** and **Fallback models**, and **Apps (Composio)** shows the organization's apps account and **Allow platform apps**.

![Services on Android](images/org-admin/android-services.png)

If a service has no connection, the feature is off and members see a message such as "This organization has no voice set up. Ask a Super Admin." A member's own key doesn't change this. Ask your Super Admin to connect it, to allow the platform connection, or to turn on **Members may use their own keys**.

### Choose whether agents share memory

From 26.1229.1, owners, admins and Super Admins choose whether each agent keeps its own memory or the agents in a project share theirs. This works also when the memory service is the platform's.

1. Open **Settings → Organization**, choose **Services** and find **Memory between agents** on the **Memory** card.
2. Choose **Isolated** ("Each agent uses only its own memory.") or **Shared** ("Agents also use what the others in their project learn.").
3. **Shared** asks first: **Share memory between agents?** Choose **Share memory**. You see "Agents now share memory in each project".

![Memory between agents on the Memory card](images/org-admin/memory-scope.png)

![Share memory between agents?](images/org-admin/memory-scope-confirm.png)

- What agents learned before isn't copied over.
- Private chats and private workstreams stay out, except a note someone approves for sharing. Projects stay separate: nothing is shared between them.
- Switching back to **Isolated** stops agents using the shared memory from their next look at memory, also in a run already going. Nothing is deleted.
- An agent can never turn sharing on, for itself or another agent. It can turn it off.
- An agent's own memory scope comes first, then a project's own memory connection, then this choice, then the memory connection's default. A project with its own memory connection keeps its own setting.
- Each change is recorded in the audit log.

The memory service doesn't learn from private chats or group chats limited to chosen people. Only a note someone approves for saving reaches it.

### See what agents remember

From 26.1229.1, when Hindsight is the project's memory provider, owners and admins have **Memory** below **Office** in the left rail, on the web and in the Windows app. Members, guests and Super Admins who aren't an owner or admin of the organization can't open it. The Android app doesn't have it.

1. Choose **Memory**. Each dot is one thing the agents remember, larger and brighter the more it is linked to. With **All agents**, each agent has its own colour; with one agent or **Shared memory**, the colour shows how recent each memory is (**Last 7 days**, **Last 30 days** or **Older**). Lines join related memories: **Similar meaning**, **Around the same time**, **Same person or thing** or **Cause and effect**.
2. Point at a dot to light up its links. Click it to read the memory, its type and date. Click it again, or empty space, to close it.
3. The pause button (**Pause motion**) holds the map still. Where your system asks for less motion, the map starts paused.
4. Choose **All agents**, one agent or **Shared memory**, and **World Facts**, **Experience** or **Observations**. The map shows up to 300 of the newest; **Search memories** looks through all of them.
5. The slim bar under the map, or at its side on a wide screen, says how many memories there are. Click it to open the list. The list starts closed and stays closed when you open a memory on the map.

![The Memory map for All agents, with one memory open](images/org-admin/memory-map.png)

![One agent's memory, coloured by how recent each one is](images/org-admin/memory-one-agent.png)

The map only reads: it changes nothing and makes no model calls. It holds what agents learned in their own chats and open group chats, plus notes someone approved, never the rest of a private chat. If too many maps load at once, you see **Memory is busy**; try again in a moment.

### Choose the approval model

1. Open **Settings → Models**.
2. Under **Approval model**, choose the model that checks agents' actions before they run (the approval checker).

![Settings, Models: choosing the approval model](images/org-admin/approval-model.png)

The approval model is used by the **Auto** approval mode ("A model approves routine actions and asks you about the rest"). Without one, Auto shows "Add a model in Settings to use this."

### Set approval rules for everyone

From 27.101.1, owners and admins can decide what agents may do without asking, for everyone in the organization.

1. Open **Settings → Organization → Approvals** on the web or in the Windows app.
2. Next to **Agents contacting other agents**, **Email** or **Purchases**, choose:
   - **Not set**: no rule here. Each person's own choice applies, or the platform's rule if there is one.
   - **Allow**: agents don't ask, unless the person chose to be asked or to block it. Anything that always asks still does.
   - **Ask**: a person approves every time, whatever their own mode. The card says **Set by your organization** and has no **Always allow**.
   - **Block**: refused for everyone, even if a card for it was already waiting.
3. For one tool or app, choose **Add rule**, search for it and pick it. It starts on **Ask**. Change it, or choose the bin icon to remove it.

![Organization approvals, with the platform's rules above](images/org-admin/approvals-organization.png)

Good to know:

- People can be stricter for their own work, never looser.
- **Set by the platform** lists the rules your Super Admin set. You can be stricter. You can loosen an **Ask**, unless it says **Organizations can't loosen this**. You can't change a **Block**. If your organization already had **Allow** where the platform now asks, its row says that it has no effect.
- **Agents contacting other agents** covers messages, hand-offs, group posts, creating an agent and giving one a routine. With **Ask**, one approval covers the rest of that piece of work. It doesn't cover work given through tickets, the temporary helpers an agent starts for part of its own work, or an agent asking to connect to another agent. Messages sent over that connection afterwards are covered.
- With **Allow**, the card shown before one piece of work reaches a sixth agent no longer appears. The limits of private workstreams stay.
- An agent contacts an agent in another organization only when both organizations allow it. If either asks, you're asked.
- A rule for an app covers what agents do in that app, except through an MCP server. People may still be asked about a tool on one specific MCP connection, even with **Allow**. **Ask** and **Block** do apply there.
- Changes are recorded in the activity log.
- Organization backups include the rules. After a restore, each **Allow** does nothing until an owner chooses **Confirm**. **Ask** and **Block** work straight away.

## Skills and skill packs

From 26.1231.1, a skill is a set of plain written instructions that agents follow for one kind of work, for example reviewing a contract or checking an invoice. A skill pack is a ready-made set of skills for one kind of team. AgentZ comes with six packs and 31 skills.

Owners, admins and Super Admins manage the organization's skills in **Settings → Organization → Skills** ("Written instructions your agents follow for a kind of work."), on the web and in the Windows app. The list shows who has each skill and marks those that are **Off**, a **Draft**, **In review** or **Not published**. Nobody else can read drafts or earlier versions.

A skill is instructions only. It never gives an agent tools, access or approvals.

![Settings → Organization → Skills, with the Legal pack added](images/org-admin/skills-list.png)

[The same screen in dark theme](images/org-admin/skills-list-dark.png)

### How agents know when to use a skill

You don't have to name a skill for an agent to use it.

1. On every run, the agent sees the **Name** and the **When to use this skill** line of each skill it may use. It doesn't see the full instructions yet.
2. When the work in front of it matches a skill's **When to use this skill** line, the agent opens that skill and follows it.
3. If nothing matches, it works without a skill.

People can also choose a skill themselves: they type **/** at the start of a message in chat and choose it, for example /Contract review. Typing **/** lists only the skills the agents there can use.

Matching work to a skill is the model's judgement, not a fixed rule. It can miss a skill that fits, or use one that doesn't. In our tests, the right skill opened every time in 100 runs with made-up documents, on two models. Your results depend on the model your agents use and on how well each **When to use this skill** line describes the work, so test every skill before you publish it (see [Write, test and publish](#write-test-and-publish)). A person must still check anything a Legal skill produces. The Legal skills flag points for a qualified person; they don't give legal advice.

### Skill packs

Choose **Skill packs** ("Skills are added as drafts you can edit. No agent uses them until you publish."), then **Add** next to a pack. The pack shows **Added**, and its skills appear in your list as drafts. Each pack names a suggested department, for example "Suggested department: Legal.", but doesn't choose it for you.

| Pack | Skills |
| --- | --- |
| Legal | Contract review; GDPR document review; NDA check; Clause comparison against a standard; Contract obligations and dates; Risk summary for a non-lawyer |
| Marketing | Brand voice; Campaign brief; Competitor summary; Content review; Social posts |
| Talent | CV screening against set criteria; Interview questions; Job advert; Onboarding plan; Reference check questions |
| Sales | Account research; Call follow-up; Call preparation; Outreach draft; Proposal check |
| Finance | Budget versus actual; Expense review; Plain-language finance summary; Invoice check; Reconciliation support |
| Support | Escalation note; Feedback summary; Help article; Customer reply draft; Ticket triage |

Every skill in the packs says what to ask for when information is missing, the exact layout of the result, what needs a person's decision, and that the agent should say when it's unsure. They don't make up facts. Where a law matters, they ask which one applies.

- **Legal** skills flag points for a qualified person. They don't give legal advice and never say a document is compliant.
- **CV screening against set criteria** uses only the criteria you give it, never protected characteristics such as age, gender, ethnicity, religion, disability or pregnancy. It quotes the evidence for each criterion from the CV, and never scores, ranks or rejects anyone. A person makes every decision. Under the EU AI Act, AI used to screen or filter job applications is high-risk (Annex III, point 4(a)), and an employer using it must tell workers' representatives and the workers affected before putting it into use (Article 26(7)). It must also tell people when it is used to make or help make decisions about them (Article 26(11)). See [Regulation (EU) 2024/1689](https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng). Check with your legal team which duties apply to you.

Edit the drafts to fit your organization. To publish several at once, choose **Publish drafts**, select them (or **Select all**), choose **Choose agents**, then **Publish**. Have someone qualified check legal and finance skills before you publish.

![Skill packs, with Legal added](images/org-admin/skill-packs.png)

[The same screen in dark theme](images/org-admin/skill-packs-dark.png)

### Write, test and publish

1. Choose **New skill** and fill in **Name**, **When to use this skill** and **Instructions**. Under **Project**, keep **All Projects** or choose one project. The editor shows **About … tokens** for the text.
2. Choose **Save draft** ("Draft saved"). No agent can use a draft.
3. Choose **Test**. In **Test draft**, choose the **Agent** and **Project**, type a **Message** that should match, and choose **Run test**. "Test started in a new private chat": the draft runs once in your own private chat, with your access. It's a real run, so the agent can do real work in it.
4. Check that the reply shows **Used skill:** with the skill's name, and that the result follows the skill's layout. Test a request that shouldn't match too.
5. Choose **Send for review** if someone else should read it first (see [Ask someone to review a draft](#ask-someone-to-review-a-draft)).
6. Choose **Publish** and check **Agents that use this** in **Publish skill**. A skill you haven't limited goes to **All agents**.

Editing a published skill starts a new draft ("Agents keep using the published version until you publish this one."). **Discard draft** throws the draft away; the published version stays as it is. Under **Earlier versions**, choose **View** to read a version, or **Restore** to make it the draft again ("Restoring this version deletes the draft you have now.").

### Ask someone to review a draft

From 27.101.1, **Send for review** asks one owner or admin to read a draft.

1. On the draft, choose **Send for review** and pick the reviewer. You can't pick yourself or the last person who edited it.
2. The reviewer gets an alert and, where email is set up, an email. **Settings** also counts the drafts waiting for them.
3. The reviewer chooses **Approve**, or **Send back** with a comment.
4. Publish it. **Approving doesn't publish**, and you can still publish without a review.

Good to know:

- Any later edit cancels the approval: "This draft changed. It needs a new review."
- **Change reviewer** asks someone else. **Return to draft** takes the request back.
- If the reviewer leaves or stops being an admin, the draft says so and asks you to choose someone else.
- The activity log records each step, never the comment. Deleting a draft deletes its reviews.
- Android shows the status only.

![A draft in review: Approve, Send back, Publish and Change reviewer](images/org-admin/skill-review.png)

### Write a good "When to use this skill" line

**When to use this skill** is what the agent reads to decide. Name the documents, requests or tasks the skill is for, in the words people use. If the line is too short or vague, the editor warns: "This may be too general. Name the documents, requests or tasks the skill is for."

| Weak | Why it's weak | Better |
|---|---|---|
| "GDPR" | Only a topic. It matches any mention of GDPR. | "Use when asked to review a contract, privacy notice or data processing agreement for GDPR." |
| "Legal stuff" | Far too broad, so it clashes with every other Legal skill. | "Someone shares a contract and wants the main terms and possible issues flagged for a qualified person." |
| "Use this skill to review documents using the checklist" | It says what the skill does, not when. | "Someone shares a privacy notice, DPA or data-sharing agreement for a GDPR check." |
| "Always use for contracts" | Gives an order instead of a situation. | "Someone asks what a contract commits us to, in plain words, before they approve it." To apply a skill to every run, use **Always use** instead. |

Use the words people really type, for example "DPA" as well as "data processing agreement". When two skills could both match, make their lines clearly different, or merge them.

### Choose who uses it

**Agents that use this** starts at **All agents**. Choose **Change** on the skill's page, then pick departments, agents and workstreams to limit it, and choose **Save**.

- A new agent in a chosen department has the skill at once.
- A chosen workstream covers work done in that workstream. Work in an agent's main chat doesn't count, because everyone in the project can read that chat. The exception is a ticket the agent's owner assigns it in a workstream that isn't private: the agent has the skill until someone writes to it during that run, and then says why it stopped. Choose the agent as well if it needs the skill there.
- If everything chosen is deleted or archived, no agent can use the skill until you choose again.
- Fewer skills per agent means fewer wrong matches. Don't give every skill to every agent.

An agent's settings list **Organization skills this agent can use**, with the reason for each. The choice is checked when a skill is offered and again when it's opened, in chats, group chats, tickets, routines and calls.

![A skill's page with Agents that use this and its settings](images/org-admin/skill-detail.png)

[The same screen in dark theme](images/org-admin/skill-detail-dark.png)

### Skill settings

On the skill's page, under **Settings**:

- **On:** turning a skill off stops agents opening it at once, even in a run that has already started. Text a run already has, from **Always use** or from opening the skill, stays until that run ends.
- **How it is used:** **Agent decides** (the default; "The agent opens it when the work matches.") or **Always use**. With **Always use**, its full text is added to every run where it applies, which costs more: "Adds about … tokens to every run where it applies." Choosing it asks **Always use this skill?** first. All **Always use** skills together can hold 60,000 characters, about 15,000 tokens; going over is refused. Use it only for rules that apply to everything, such as a house style.
- **May be used when replying to people outside the organization:** off for every skill until you turn it on. While it's off, a run that answers someone outside, such as an email or a webhook, doesn't have the skill. Turn it on only for skills whose instructions and results are safe for an outsider to see, such as **Customer reply draft**. Leave it off for internal skills such as CV screening or contract review.

The page also shows **Used** (how many runs used it) and **Last used**. Changes to a skill, its settings and who uses it are in the organization's activity log.

### Which skill is used

- When names clash, a member's own skill comes first, then the project's, the organization's and the built-in one. If the one that comes first isn't for this agent, none of the others is used instead.
- An organization skill set to **Always use** wins over a member's own skill with the same name, for the agents that have it. Those agents don't use the member's skill, and its page under the member's own skills says "Agents use your organization's skill with this name instead, because it is set to Always use. Rename yours to use both."
- Members' own skills are no longer used in group chats, tickets, or replies to people outside the organization, such as webhooks. A run on a ticket has the organization's skills chosen for its agent, department or workstream.
- A member can name a skill in a routine's instructions with **@** and its name, for example "@GDPR document review". A routine in the member's own chat with the agent can name their own skills, the organization's skills that agent can use, and the built-in ones. A routine in a group chat or on a ticket can name only the organization's skills and the built-in ones. The same limits on agents apply when it runs.
- Guests don't get the organization's skills, in chats, the **/** list or routines.

### Check which skill was used

A chat shows one **Used skill** line under a run's last message, for example "Used skill: GDPR document review", or "Used skills:" with several names. It names the organization's skills the run used, including those set to **Always use**. A ticket shows the same for all work on it.

### Worked example: GDPR document review for Legal

Your Legal department wants agents to check documents that involve personal data, and flag points for the organization's data protection lead.

1. Open **Settings → Organization → Skills**, choose **Skill packs** and **Add** the Legal pack.
2. Open **GDPR document review**. Its **When to use this skill** reads: "A document that involves personal data has to be reviewed or checked for GDPR or data protection: a supplier contract, data processing agreement (DPA), privacy notice, consent form, retention schedule, data sharing agreement or policy. Use it for a contract even when nobody mentions GDPR, if the supplier will handle personal data."
3. Read the **Instructions**. The skill asks for the full document with its annexes, which side the organization is on, and which country's data protection law applies if the document doesn't say. It quotes the document's words for every issue, sorts issues into High, Medium and Low, writes "check with a qualified person whether …" instead of deciding a legal test, and lists what it didn't review. Its result starts: "Not legal advice. For review by a qualified person." Add your own data protection policy to the instructions if you have one, and choose **Save draft**.
4. Keep **How it is used** on **Agent decides**, so it costs nothing extra when people ask about other things.
5. Choose **Test**. Pick a Legal agent, attach a made-up privacy notice with no real people's details, and type "Is this privacy notice OK under GDPR?". Check that the reply shows "Used skill: GDPR document review" and follows the layout.
6. Test a request that shouldn't match, such as "Summarize this sales proposal". It shouldn't use this skill.
7. Choose **Publish**. In **Publish skill**, under **Agents that use this**, choose the **Legal** department only, then **Publish**.
8. Tell the Legal team they can choose it with /GDPR document review, and that the data protection lead still checks every result.

### If someone else changed it

If someone else changes who uses a skill while you have the choice open, your save or publish is refused: "Someone changed this while you had it open. Check what is saved now, then make your change again." You see what's saved now; make your change again from there.

### Reference files and scripts

A skill can come with reference files, which the agent reads as text. AgentZ never runs a script from a pack, a plugin or GitHub, and doesn't copy skill files to an agent's computer. An agent that can use a computer could still type out commands it read in a skill, so its usual approvals apply.

### Skills on Android

On Android, open the organization settings and choose **Skills** ("Add, write and publish skills on the web."). You can read published skills, turn them **On** or **Off**, change **How it is used** and **May be used when replying to people outside the organization**, and choose **Agents that use this**. The page also shows **Times used** and **Last used**. Writing, review and publishing are on the web and in the Windows app ("Change the text on the web."). An unpublished skill says **Not published** and "No agent can use this until it is published on the web."

### My agent didn't use the skill

- **The skill is still a draft, or Off.** Publish it, or turn it **On**.
- **The agent can't use it.** Check **Agents that use this**, or the agent's **Organization skills this agent can use**.
- **The agent was replying to someone outside the organization.** Skills aren't used then unless **May be used when replying to people outside the organization** is on.
- **The work was in the agent's main chat, not the workstream.** Choose the agent itself as well.
- **The When to use this skill line doesn't match how people ask.** Rewrite it in their words, then test again.
- **Two skills match the same request.** Make their lines clearly different, or merge them.
- **The request was too short to match.** Ask the person to say what they want, or to choose the skill with **/**.
- **It must always apply.** Use **Always use**, knowing it costs more on every run.

Matching is the model's judgement, so a skill can still be missed now and then. For work where that matters, choose the skill with **/**.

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

### Workstream vault

From 27.101.1, a workstream can have logins and keys of its own. Agents use them only while working in that workstream: in its chat, or on its tickets. An agent's main chat doesn't count.

- **Who sees them:** people who can see the workstream see the items' names, never the values. A guest must be a member of it.
- **Private workstreams:** the organization's owners and admins see the item names there too. While a private workstream has items, only people who manage its vault can make it public.
- **Archiving** the workstream stops its items being used. **Deleting** it deletes them, after the warning "The logins and keys saved in its vault are deleted with it. This can't be undone."

![Settings → Vault with the Website workstream selected](images/org-admin/vault-workstream.png)

To move one of your personal items there, open it, choose **Move to workstream vault**, pick the workstream and confirm. It can't be moved back.

![Moving a personal item to the Website workstream's vault](images/org-admin/vault-workstream-move.png)

## Connect apps for members

1. Choose **Connect apps** at the bottom of the sidebar, pick an app, set **Available to** to your organization, and connect it. Every member's agents can use it; members see it as **Organization** and cannot change or remove it.
2. To let members connect their own accounts as well, or instead, add the app under **Apps members connect themselves** (see below).
3. Members can also set **Available to** to **Chosen people** and share an account with some colleagues, optionally **Only in these projects** (see the member guide). Listed people can use the account but can't share or change it. Members can share their own MCP servers the same way, in **Settings → Integrations → MCP servers**.
4. To limit one of the organization's MCP servers to some people, edit it in **Settings → Integrations → MCP servers** and set **Available to** to **Chosen people**. Its row then says **Narrowed to chosen people**. **Open to everyone** gives it back to the whole organization.

To see every shared account, open **Settings → Organization → Shared connections** ("App connections and MCP servers people here shared with chosen people, and who can use them."). Each row has the same source badge: the apps catalog's name, **Built-in** or **MCP server**. Each row shows the app, who shared it (**Shared by** and a name), the people, the projects (**Only in:** and their names, or **In every project**) and when it was last used. An organization connection limited this way says **Organization, narrowed to chosen people**.

1. Choose **Edit people** on a row, change the ticks under **People** or **Only in these projects**, and choose **Save**. The note reads "Organization admins can change the list."
2. Choose **Remove sharing** to make a member's account or server theirs only again. Only the member can reconnect or remove the account or server itself; for an organization's server, an admin can.

If nothing is shared, the page says "No one has shared an app connection or MCP server with chosen people yet."

![Shared connections with Composio, Built-in and MCP server badges](images/org-admin/shared-connections-source-badges.png)

![Shared connections with an MCP server shared by Aoife Byrne](images/org-admin/shared-connections-mcp-server.png)

![Edit people for a shared MCP server, with Stop sharing, Cancel and Save](images/org-admin/shared-connections-mcp-server-edit.png)

![Connect Gmail for chosen people, only in the Sales project](images/org-admin/chosen-people-projects.png)

### Which departments, agents and workstreams can use an app

From 26.1231.1, every app account and MCP server in an organization has **Agents that can use this**. It starts at **All agents**. You can narrow it to chosen departments, agents and workstreams, so only those agents can use it. An agent that isn't allowed doesn't get the app, and says it isn't available to it.

1. Open **Connect apps** at the bottom of the sidebar and choose the app. On the organization's account row, choose **Agents**. For an MCP server, edit it in **Settings → Integrations → MCP servers**. You can also choose **Edit agents** on a row in **Settings → Organization → Shared connections**.
2. Under **Agents that can use this**, change **All agents** to **Chosen departments, agents and workstreams**.
3. Pick any mix under **Departments**, **Agents** and **Workstreams**. Type in the **Filter by name** box to find one.
4. Optionally, write **What agents should use this for** (see below).
5. Choose **Save**. The row then shows **Agents:** with what you chose.

![Agents that can use this for a Xero account, with the Finance department and Ava chosen, and a note for agents](images/org-admin/app-agent-limit.png)

[The same screen in dark theme](images/org-admin/app-agent-limit-dark.png)

An agent can use the account when it's chosen itself, when its department is chosen, or while it works in a chosen workstream.

- **This only narrows.** Who the account is shared with, and approvals, still apply.
- **Who can change it:** the people who can change who an account is shared with. Everyone who can use the account sees the choice. A private workstream is named only to people who can see it; others see "1 more you can't see".
- **When it's checked:** every time the agent uses the app, in chats, group chats, tickets, routines, hand-offs, messages, calls and meetings. Moving an agent to another department applies from its next use.
- **Each account has its own choice,** so you can connect an app more than once, for example one Xero login for each company, each for different agents.

An agent's settings list **Apps this agent can use**, with the reason for each: "Open to all agents", "Chosen for this agent", "Chosen through its department, Finance", "Only for work in" a workstream, or "Not available: it is for other agents".

#### Workstreams and the agent's main chat

Choosing a workstream lets agents use the app for work in that workstream. An agent's main chat doesn't count as work in a workstream, because everyone in the project can read it. That includes messages, routines and hand-offs sent there from a workstream.

There's one exception: a ticket the agent's owner assigns it in a workstream that isn't private. The agent works on it in its main chat and can use the workstream's apps while the ticket stays assigned to it. If someone types an answer to the agent's question during that run, or the agent takes in a new message, it can't use those apps for the rest of the run, and says why. Choosing one of its options or approving an action doesn't change this.

To let an agent use an app everywhere, choose the agent itself, as well as or instead of the workstream.

#### If what you chose is deleted

If every department, agent and workstream you chose is deleted or archived, nobody can use the app until you choose again. The row says "No agent can use this: everything chosen was deleted or archived". A single archived item shows "Archived, so it doesn't count".

#### Tell agents what an app is for

An account that belongs to the organization can have a note, **What agents should use this for**, of up to 300 characters, for example "Finance ledger: invoices, bills, supplier balances". Agents allowed to use the account see it beside the account's name, and read it, like a skill's **When to use this skill**, to decide whether the app fits the work. The note gives no access by itself. Write the situations to use it for, and what not to use it for.

| Weak note | Better note |
|---|---|
| "Finance" | "Finance ledger: posted journals, invoices, supplier balances. Read only." |
| "Use for everything" | Say the situations, and what it must not be used for. |

Using an app because of its note is the model's judgement. Changes in the app still follow your organization's approval rules.

#### Worked example: Xero for Finance, members' own logins too

Your organization's Xero login should be for Finance only, and members with their own Xero login should use theirs.

1. Connect the organization's Xero login under **Connect apps**, and set **Available to** to your organization.
2. On its row, choose **Agents**. Choose **Chosen departments, agents and workstreams**, pick the **Finance** department, and write in **What agents should use this for**: "Finance ledger: invoices, bills, supplier balances. Read only. Not for payroll." Choose **Save**.
3. Under **Settings → Organization → Apps and branding → Apps members connect themselves**, add Xero and choose **Both: members' own first, organization's as fallback**.
4. Test it: as a member who connected their own Xero, ask any agent for an invoice. It uses that member's login. As a member without their own login, ask a Finance agent: it uses the organization's login. As the same member, ask a Sales agent: it says Xero isn't available to it, because the organization's login is limited to Finance and there's no fallback for agents it isn't open to.

#### Limit members' own accounts

Owners and admins can also limit members' own accounts of an app. Under **Settings → Organization → Apps and branding → Apps members connect themselves**, choose **Agents** beside the app. The limit covers every member's own account of that app in the organization, including in personal projects. A member can narrow their own account further, never widen it ("Your organization also limits this app to"). This is set on the web and in the Windows app only.

#### If someone else changed it

If someone else changes the agents or the note while you have them open, your save is refused: "Someone changed this while you had it open. Check what is saved now, then make your change again." The page shows what's saved now. Make your change again from there.

#### App access on Android

On Android, open **More → Integrations** and the app account, then choose **Change agents**. For an MCP server, choose the line under **Agents that can use this**. You can change the agents and the **What agents should use this for** note there. The organization's limit on members' own accounts is changed on the web or in the Windows app.

### Apps members connect themselves

Before you start, apps must be set up on the server: the Super Admin enters the Composio key in the app catalog (see the [Super Admin guide](super-admin-guide.md#set-up-the-app-catalog)), and **Settings → Organization → Services → Apps (Composio)** shows your organization's apps account.

1. Open **Settings → Organization → Apps and branding**. **Apps members connect themselves** starts empty: "No apps yet. Search below to add one."
2. Type in **Search apps, or enter an https:// MCP server address**. Results come live from your apps catalog. Choose **Add** next to the app, or enter an `https://` MCP server address. Each app, in the list and in the results, has a badge for where it comes from: the apps catalog's name (for example **Composio**), **Built-in** for an AgentZ integration, or **MCP server** next to the server's address.
3. Choose the app's mode:
   - **Organization account only**: members' agents use the account you connected under **Connect apps**.
   - **Members' own accounts only**: each member connects their own account.
   - **Both: members' own first, organization's as fallback**: a member's agents use their own account when they have connected one, otherwise the organization's.
4. To take an app off the list, choose **Remove**.

If the organization's apps account isn't set up, a warning above the list reads **Connect Apps (Composio) in Services first**.

![Apps members connect themselves, empty, with the warning to connect Apps (Composio) first](images/org-admin/member-apps-not-set-up.png)

![Notion in Both mode, postiz marked Needs setup and Not in Composio, and a search for GitHub with Add, each with its source badge](images/org-admin/member-apps-search.png)

![The mode menu for an app](images/org-admin/member-apps-modes.png)

Only apps that can connect can be added. One that can't is refused with its reason, and an app already on the list that can't connect shows **Needs setup** with the reason on the line below:

- **Needs an OAuth client ID**: the app needs its own sign-in setup.
- **Not in** the provider, for example **Not in Composio**: the apps catalog doesn't offer it.
- **Connect Apps (Composio) in Services first**: the organization's apps account isn't set up yet.
- **Blocked by your server administrator**: the Super Admin has left it out of the server's catalog.

Members only see apps that can connect. Apps you had turned on before 26.1218.3 keep working as they did: apps your organization had connected became **Organization account only** (even if that connection had expired; only a revoked one doesn't count), and apps you had turned on for members became **Members' own accounts only**. Any of them that can't connect shows **Needs setup** and is hidden from members.

A member's own account is used only for their own requests, never for anyone else's. **Disconnect** removes only that member's connection.

If the Super Admin gives your organization its own apps account (**Apps (Composio)** in **Settings → Organization → Services**), members' app connections are made in that account and work only in your organization. After a switch, members see "Reconnect needed (organization changed its app account)" on the app's page and connect again. You see the card read-only.

![Apps (Composio) as an Org admin sees it: read-only, Allow platform apps Off](images/org-admin/services-apps-composio.png)

If an app is missing or marked **Blocked by your server administrator**, the Super Admin has left it out of the server's app catalog. Agents can't use its tools until it is allowed again; ask your Super Admin.

## Add knowledge sources

The Knowledge Agent reads your documents and websites and builds knowledge your agents can search. You add the sources and can choose its model (see [Choose the Knowledge Agent's model](#choose-the-knowledge-agents-model)); the Super Admin configures the rest of the Knowledge Agent. Nothing reaches Artifacts until an admin approves it.

1. Open **Settings → Organization → Knowledge** and choose **Add source**.
2. Choose what to read: **Microsoft 365** (a SharePoint site, library, folder or OneDrive folder), **Website** (a public site from a start page) or **Google Drive**. Microsoft 365 and Google Drive need the organization's connection first (**Connect Microsoft 365**, **Connect Google Workspace**).
3. Enter the link or **Start page** and choose **Check**. For a website, set **Paths to skip**, **Link depth** and **Most pages**. For a folder, tick the **Folders to read** or leave all unticked to read everything.
4. Fill in **What it is** and the **Brief for the Knowledge Agent**: who will ask about it, what matters most and what to leave out.
5. Choose the **Project that gets it** and the **Folder in Artifacts**, or **Let the agent suggest**. At the top of the list, **Organization (all agents)** puts the knowledge in the organization library; only owners, admins and Super Admins see it. "It goes in the Organization library. Every agent in every project of this organization can search it once an organization admin approves and publishes it." The folder list then shows the library's folders, with the same **Let the agent suggest** and **Lock this folder to the Knowledge Agent**. The source is listed as, for example, "Website for the Organization (all agents)", and the organization's owners and admins review each draft.

   ![Project that gets it: Organization (all agents)](images/org-admin/knowledge-organization-destination.png) Optionally tick **Lock this folder to the Knowledge Agent** so nobody adds or moves files there by hand.
6. Choose **Start reading**.
7. When a draft is ready, **Knowledge** shows **Waiting for review (N)**. Choose **Review**, then **Approve and publish**, **Request changes** (with what should change) or **Reject**.

![Add a knowledge source: Microsoft 365, website or Google Drive](images/org-admin/knowledge-add.png)

From 26.1218.5-rc2, you can also decide straight from the list. Under **Waiting for review**, each draft has **Review**, **Approve** and **Reject**. Only people who can review it see them.

- **Approve** asks, for example, "Approve and publish "Demo Handbook Site"?", with the draft version and how many items are new, changed or removed. Choose **Approve and publish** to publish it to Artifacts. If the source's folder isn't set yet, choose the folder and lock here, as in **Review**.
- **Reject** asks for a reason under **Why are you rejecting it?** Choose **Reject draft** to confirm. The draft doesn't reach Artifacts, and your reason is kept with it.
- **Cancel** or Escape changes nothing. If the draft changed after the list loaded, you see "This draft has changed since the list loaded. Open Review to see it." and can't confirm.

![Waiting for review with Review, Approve and Reject](images/org-admin/knowledge-quick-decisions.png)

![Approve and publish a draft from the list](images/org-admin/knowledge-quick-approve.png)

![Reject a draft with a reason](images/org-admin/knowledge-quick-reject.png)

From 26.1218.7, on Android, the **Artifacts** tab's review group shows a **Knowledge sources** row with a count while drafts wait for you. Each draft shows **Waiting for review**, where it publishes and who added it. Tap **Approve** to confirm **Approve and publish**, or **Reject**, which asks "Why are you rejecting it?" and has a red **Reject** button. If the draft changed since the list loaded, you see "This draft has changed since the list loaded. Open Review to see it." and nothing is decided.

![Knowledge sources with Approve and Reject on Android](images/org-admin/android-knowledge-sources.png)

Each source shows its versions, last and next check, and **Refresh now**, **Pause** and **Remove**. Workstream members can add sources to their workstream; the workstream's owners review them.

### Choose the Knowledge Agent's model

From 26.1218.4, owners, admins and Super Admins can choose the models the Knowledge Agent builds your organization's knowledge with.

1. Open **Settings → Organization → Knowledge**. Under **Knowledge Agent model** ("The models the Knowledge Agent builds knowledge with. It uses the fallback model when the main one fails."):
   1. Choose the **Model**.
   2. Choose the **Fallback model**.
2. Choose **Save**. You see "Knowledge Agent model saved".

Both lists offer only the models of your organization's **Models** connection. Until you pick one, each follows your organization's default model and fallback, shown for example as **Organization default (GPT-5)**, or **Organization default (none)** when there's no fallback. If your organization has no **Models** connection, the Super Admin's Knowledge model applies, shown as **Platform default** with its name. If a model you picked is no longer on your connection, the Knowledge Agent goes back to the default. When the connection offers nothing, you see "Your organization's Models connection has no models to choose from."

## Organize Artifacts in folders

Each project has an Artifacts library (the files icon in the left rail). Only admins add, link or move files in a project's library; members use the files and keep their own in workstreams.

From 26.1229.1, choose **Add** at the top of **Artifacts** for **Add artifact** (it was called **Upload file**), **Add via Knowledge Agent** and **Add link**. **Add via Knowledge Agent** uploads a file and submits it to the Knowledge Agent in one step, with an optional note for the reviewer; it is published once a reviewer approves it. It shows only while the Knowledge Agent is on.

![The Add menu with Add via Knowledge Agent](images/org-admin/artifacts-add-menu.png)

1. Open **Artifacts** and choose **Manage folders**.
2. Enter a **New folder** name, choose where it goes (top level or inside another folder; one level of subfolders), and choose **Create folder**.
3. To file something, choose **Move to folder** on the file, pick the folder and choose **Move**. All of its versions move with it.
4. To lock a folder to the Knowledge Agent, choose the lock icon next to it in **Manage folders**. A locked folder takes files only from its knowledge sources; nobody can add or move files there by hand until it is unlocked.
5. Use **Filter by folder** to show one folder.

![Manage folders](images/org-admin/artifact-folders.png)

### Assign artifacts to agents

**Assigned Artifacts & Resources** at the top of **Artifacts** lists links and files your agents should use, with the count in its heading, for example **Assigned Artifacts & Resources (8)**.

1. Choose **Add artifact**, or **Change who it's assigned to** on an existing one.
2. Under **Assign to**, choose **Entire organization**, **Department**, **Project**, **Group chat** or **Specific bot** (an agent).
3. For **Department**, pick one of the project's departments under **Department**. They are the ones in **Settings → Departments**. Agents in that department use the artifact. With none set, it says "No departments exist in this project yet."

On a narrow screen or a small Windows window, the whole page scrolls, and you can fold **Assigned Artifacts & Resources** behind its heading. AgentZ remembers your choice.

From 26.1218.4, the Android **Artifacts** tab folds **Assigned Artifacts & Resources** too. On a phone it starts folded when there are files below it, showing just the heading and its count, for example **Assigned Artifacts & Resources (0)**. Tap the heading to open or fold it; the app remembers your choice for you on that phone.

![Assigned Artifacts & Resources folded on Android](images/org-admin/android-assigned-resources-collapsed.png)

### The organization library

The organization library ("Shared with every Project in" your organization's name) is open to members of every project, from **Organization** in the account menu. Its files show in search marked **Organization**, and every agent in the organization can read them. It is never visible to another organization.

1. Manage its folders as in a project, with the **All folders** filter and the folders button next to it, and move files with **Move**. Only owners, admins and Super Admins see these.
2. In **Settings → Organization**, under **Organization artifacts** ("Files shared to Organization are open to everyone in every project of the organization, and its agents read them. Admins can remove any of them; members remove what they shared."), set **Who can share to the organization**: **Admins only** (the default: owners, admins and Super Admins) or **All members**.
3. **Share to Organization** on any artifact, including a file from a private chat, copies it with every version after a confirmation. The original stays.
4. To remove a file, choose its trash button (**Remove** and the file's name **from Organization**). "Every version leaves the Organization library and agents stop reading it. The file it was shared from stays where it is." Choose **Remove**. You can remove any file; members see the button only on files they shared.

![Who can share to the organization: Admins only or All members](images/org-admin/who-can-share-to-organization.png)

Each share and removal is recorded in the audit log: who, when and the file, never its content.

### Review files submitted to the Knowledge Agent

Any member can choose **Submit to Knowledge Agent** on a file and send it to a workstream, a project or the organization library, with an optional note (see the member guide). The Knowledge Agent reads it, writes notes and topics, suggests a folder and flags likely duplicates or newer versions. Nothing reaches agents until a reviewer approves it.

- **Workstream**: its owners review, or you as an owner or admin.
- **Project** and **organization**: owners and admins (and Super Admins) review.

1. In **Artifacts**, choose **Submissions** next to the page title; its badge counts the files waiting for you. In **Knowledge submissions**, choose **To review**. Each notice **Submitted to knowledge:** with a file's name ("Review" the file "for" its destination "before agents use it.") opens that submission directly. Each file shows where it goes and its status, such as **Waiting for review**.
2. Choose a file. You see who submitted it and where it goes, **Open the file**, the **Note from the submitter**, the **Knowledge Agent's notes** and topics, any warning such as "Looks newer than" another file, and the **Suggested folder**.
3. Check **Folder in Artifacts** ("Later versions stay in the folder you approve.") and choose **Approve and publish**. You see "Approved and published. Agents can use it now."
4. Or choose **Reject…**, answer **Why are you rejecting it?** ("The submitter sees this.") and choose **Reject**. You see "Rejected. The submitter has been told why."

![Knowledge submissions: To review](images/org-admin/knowledge-submissions.png)

![Reviewing a submission: notes, a newer-version warning and the folder](images/org-admin/knowledge-submission-review.png)

![Rejecting a submission with a reason](images/org-admin/knowledge-submission-reject.png)

The submitter is told the outcome. An approved file gets the **Knowledge Agent** badge, and agents at that level can find it in knowledge search.

From 27.101.1, the decision, any warning and the settings are at the top of a submission, with the content below. The buttons stay visible while you scroll.

To add something yourself, **Add** in a project's **Artifacts** explains each way before a file picker opens:

- **Add artifact** keeps the item there: **Upload from this computer**, **Add a link**, **New folder** or **Connected source**.
- **Add via Knowledge Agent** takes an upload, or **Choose a file already in AgentZ**. You choose where it goes. The agent reads it and writes notes, then someone reviews it.

To make a folder take submissions by itself, make it a **Knowledge folder**: in **Artifacts**, open the folder filter, choose **Manage folders**, and in **Folders** choose the folder's book icon (**Make** and the folder's name **a Knowledge folder**). Everything uploaded or moved there is submitted automatically, and the folder shows a **Knowledge folder** badge. Owners and admins can do this on any folder; workstream owners in their workstream's library. Locked folders can't be Knowledge folders.

Submissions, approvals and rejections are recorded in the audit log, without the file's content. On Android, review from the **Artifacts** tab:

1. Tap **Knowledge review** ("Files submitted to the Knowledge Agent"), with the number waiting. **Waiting** lists files to review; **All** includes decided ones, marked for example **Rejected**.
2. Tap a file. It shows **Status**, **Goes to**, **Submitted**, the **Note** and **What the Knowledge Agent read**.
3. Under **Publish in**, keep the **Suggested:** folder, or choose **Not in a folder** or **New folder**, and tap **Approve and publish**.
4. Or, under **Or reject it**, type a short reason ("A short reason, shown to who submitted it") and tap **Reject**.

The knowledge wizard, its settings and Knowledge folders stay on the web.

![Knowledge review on Android, with one file waiting](images/org-admin/android-knowledge-review-list.png)

![A submission on Android: status, destination, note and what the Knowledge Agent read](images/org-admin/android-knowledge-review-item.png)

![Approve and publish, or reject with a reason, on Android](images/org-admin/android-knowledge-review-reject.png)

![A rejected submission under All on Android](images/org-admin/android-knowledge-review-rejected.png)

Files published by the Knowledge Agent carry a **Knowledge Agent** badge with when they were published and last checked. Under **Assigned Artifacts & Resources**, items kept by the agent show **Managed by Knowledge Agent**.

## Board

Members and agents use each project's Board as described in the [Member guide](member-guide.md#use-the-board). As an owner or admin you also see every ticket, including those in private workstreams you're not a member of, and you control two settings.

From 26.1231.1, members can give a ticket to any agent in the project they can chat with, not only their own, and guests can't give tickets to agents. The agent works with the access of the person who gave it the ticket, never its owner's, and only that person's own actions start it. See [Whose access the agent uses](member-guide.md#whose-access-the-agent-uses).

Managers can follow delegated work in the Board's **Progress** view, which shows each ticket's agent status and next step without showing the chat it came from. See the member guide's [Follow an agent's progress](member-guide.md#follow-an-agents-progress).

### Who can archive tickets

Decide who can archive tickets on your organization's Boards, and who can restore them. Open **Settings → Organization → Apps and branding**, and find **Who can archive tickets** under **Board** ("Restoring an archived ticket follows the same rule. Admins can always do both."). Owners, admins and Super Admins can change it; members see it read-only. Choose one of these:

- **Anyone who can see the board** (the default): anyone who can see a ticket can archive it, and so can their agents.
- **Admins and the ticket's creator**: admins, plus whoever opened the ticket. If an agent opened it, only that agent counts as the creator, not its owner. If a person opened it, only that person counts, not their agents.
- **Admins only**: only owners, admins and Super Admins can archive or restore. Agents can't archive at all.

![Who can archive tickets under Board in Settings → Organization → Apps and branding](images/org-admin/organization-ticket-archivers.png)

The setting applies to agents in the same way as to people, and it doesn't stop anyone setting a ticket to **Done** or **Won't do**.

Some examples:

- A small team that tidies the Board together keeps **Anyone who can see the board**.
- If agents archive each other's tickets, or members clear tickets someone else is still watching, choose **Admins and the ticket's creator**. Everyone can still archive what they opened.
- If archived tickets are part of a record you review, choose **Admins only**. Members and agents close their work with **Done** or **Won't do**, and admins archive it.

For people who aren't allowed, the ticket's tick box is turned off and **Archive ticket** is greyed out, with "Your organization limits who can archive and restore tickets." If the server refuses, people see "Only admins and the ticket's creator can archive or restore it in this organization." or "Only admins can archive or restore tickets in this organization." When someone archives several tickets at once, the ones they're allowed to archive are archived and the rest are listed with the reason.

### Set a project's ticket prefix

Each new project's Board numbers its tickets with a prefix taken from the project's name. A name of several words takes the initials (Customer Support gets CS, so its tickets are CS-1, CS-2 and so on), and a single word takes its first three letters (Marketing gets MAR). If the organization already uses that prefix, 2, 3 and so on are added, for example CS2. Projects that already had tickets keep their prefix, for example RAK.

To change it, open the project's **Board**, choose the gear button (**Board settings**) at the right of the header, edit **Ticket prefix** ("2 to 6 letters or digits, starting with a letter.") and choose **Save**. The line above it shows an example ticket number as you type, such as "Ticket numbers start with this prefix, such as OPS-1." Only owners, admins and Super Admins can change it, and only before the board's first ticket. After that it shows "The prefix can't change once tickets exist."; members on an empty board see "Only admins can change the prefix."

![Board settings with Ticket prefix](images/org-admin/board-settings-prefix.png)

From 26.1218.4, on Android, tap **Board settings** on the **Board** tab to see or change the **Ticket prefix**, with the same rules.

![Board settings on Android](images/org-admin/android-board-settings.png)

## Workstreams

Workstreams are open to members too. A workstream has its own chat, board, **Knowledge & Artifacts** and **Team**.

1. Open **Streams** in the left rail (the **Workstreams** page) and choose **New** (**New workstream** when the list is empty). Enter a **Name**, choose **Public** or **Private** under **Visibility**, add **Teammates** and **Agents**, and choose **Create workstream**.
2. On **Team**, add members. Every owner has the same rights; choose **Make owner** or **Make member** on a row. The last owner cannot leave until someone else is an owner.
3. On **Knowledge & Artifacts**, members add files and knowledge sources for the workstream. Choose **Share to project** to share a file with the whole project.

From 26.1223.1, a private workstream is for its members only, admins included:

- Its chat, alerts and unread counts reach only its members. Admins who aren't members can read its chat, but can't post, call or approve its cards, and get no alerts.
- Its chat's people always match the workstream's members; change them on **Team**. On upgrade, existing private workstream chats are reset to their members.
- Anything its work sends outside it asks a workstream member every time, in every approval mode, including **Always allow**, Auto review and routines. The agent's computer, shell, web fetches and browsing aren't covered.
- Its tickets, routines and assignment runs stay with its team, and its knowledge reaches only agents on its team, labelled **Workstream:** and its name. Its agents' to-do lists and computers aren't separate: use [a separate agent for private work](member-guide.md#use-a-separate-agent-for-private-work).
- One piece of work reaching more than five agents asks a person first, in every approval mode.

From 27.101.1:

- A workstream's chat stays until the workstream is deleted, even if you delete its agents.
- When you use a file of a private chat or private workstream you aren't in, the activity log records it. Seeing only file names isn't recorded.
- The audit log marks when an owner or admin from outside a private workstream shares its file to the **Organization library** or submits it to Knowledge, as it already does for sharing with the project and public links.
- A workstream can have its own logins and keys (see [Workstream vault](#workstream-vault)).
- When a private workstream is deleted, its tickets stay limited to owners, admins and the people involved in them (see [What happens when a workstream is deleted](member-guide.md#what-happens-when-a-workstream-is-deleted)).
- Organization backups leave out the files kept from deleted private workstreams. **Settings → Organization → Backup** names those in projects you look after.
- Deleting a co-owner's account no longer deletes the workstreams they created. Another owner takes them over.

See [Private workstreams](member-guide.md#private-workstreams) in the Member guide.

## Branding and personal projects

1. Open **Settings → Organization → Apps and branding**.
2. From 27.101.1, choose your organization's look. A preview shows it in light and dark, and nothing changes until you save.
   - **App name**: AgentZ, AVA, AIDA or **Custom** (up to 30 characters).
   - **Name under the Android icon**: AgentZ, AVA or AIDA. Android can't show a custom name there; it shows inside the app.
   - **Logo**: PNG, JPEG or WebP, up to 256 KB. **If your logo is an SVG from before 27.101.1, upload it again in one of these formats.**
   - **Main colour** and **Second colour**: AgentZ adjusts the shades so text stays readable. Warnings, errors and Delete keep their own colours.
   - **Style**: **Classic**, **Soft**, **Bold** or **Crisp**.
   - **Font**: the system font or one of nine others. Languages a font doesn't cover use the system font.
3. Choose **Save branding**, or **Turn on branding** the first time. **Turn off branding** goes back to the plain look and keeps the app name.

It shows on the web, in the Windows and Android apps, on public pages, and in invitations and access requests sent by email. Password resets and sign-in codes stay plain. At your organization's own address, the sign-in page shows it from the start. At a shared address, it appears once someone types an email address on a domain you have proven.

![Branding: name, logo, colours, style and font, with the light and dark preview](images/org-admin/branding.png)

### Let members use API keys

From 27.101.1, **Members can use API keys** on the same page decides whether members can reach your agents with their own API keys and with AI apps they signed in.

**It's off at first.** After the update to 27.101.1, members' existing keys and signed-in AI apps stop reaching your organization until you turn it on. Owners and admins can always use theirs. Guests never can. Turning it off again works at once. See [API keys and AI apps](member-guide.md#api-keys-and-ai-apps) in the Member guide.

![Members can use API keys, under Apps and branding](images/org-admin/members-api-keys.png)

### Personal projects

A Personal project is a project of a member's own, inside your organization. Choose who gets one:

1. Open **Settings → Organization → Apps and branding** and find **Personal projects**. It replaces **Give members a personal project**.
2. Under **Who gets a Personal project**, choose:
   - **Off** (the default for new organizations): "Nobody has one. Everyone works in the organization's projects."
   - **Everyone**: "Each member gets their own Personal project when they join." Members who are already in the organization get an empty one.
   - **Chosen people**: "Only the people you turn on in Members get one."
3. If the change means fewer people get one (for example **Everyone** to **Off**), **Change who gets a Personal project?** explains that empty ones are removed and ones with chats, agents or files are kept. Choose **Change**.

![Personal projects in Apps and branding: Who gets a Personal project set to Chosen people](images/org-admin/apps-branding.png)

![Change who gets a Personal project?, with Change and Cancel](images/org-admin/personal-projects-change-confirm.png)

A new Personal project opens empty, with **No agents yet** and **New agent**. AgentZ never adds an assistant to it, in any mode.

![A member's new Personal project in the sidebar, empty, with No agents yet and New agent](images/member/personal-project-empty.png)

#### Choose people

With **Chosen people**, open **Settings → Organization → Members**. Each row has a **Personal project** switch. Owners, admins and Super Admins can change it. In the other modes the row says **Everyone has one** or **Off for this organization**.

1. Turn the switch on to create the person's Personal project right away.
2. Turn it off, and in the confirmation (for example "Turn off Aoife Byrne's Personal project?") choose **Turn off**. If the project is empty, it is removed; if it has chats, agents or files, it is kept and listed under **Personal projects kept**.

![Members in Chosen people mode, each with a Personal project switch](images/org-admin/members-personal-project.png)

![Turn off Aoife Byrne's Personal project?](images/org-admin/member-personal-project-off-confirm.png)

On Android, open **Organization → Members**. A person who has a Personal project shows **Personal project** under their name, and the footer gives the mode, for example "Personal projects: chosen people. Touch and hold someone to give or take theirs." With **Chosen people**, long-press a person and tick or untick **Personal project**. If it fails, you see "Could not change Personal project".

#### Personal projects kept

**Personal projects kept** lists the people who no longer get a Personal project but whose project has chats, agents or files, with a line such as **1 agent, 3 chats, 0 files**. Only admins see it. Turning that person back on gives them the same project again.

![Personal projects kept: Aoife Byrne, 1 agent, 0 chats, 0 files](images/org-admin/personal-projects-kept.png)

#### Who sets up agents there

**Members can create agents in their Personal project** is **On** by default: "Members add and set up agents in their own Personal project." Turn it **Off** and "Only a Super Admin can add or change agents there. Existing agents keep working." Members then see no **New agent** or agent setup in their Personal project, but their agents keep chatting and running.

While it is **On**, members choose their Personal-project agents' models themselves, from any model the organization's **Models** key offers. **Org admins can change agent models** and **Show agent models to members** don't limit them there. Which model a member picks is their own decision.

![Members can create agents in their Personal project, turned off](images/org-admin/personal-projects-member-agents-off.png)

The **Who gets a Personal project** and **Members can create agents in their Personal project** settings are on the web only.

Organizations that had **Give members a personal project** turned on now have **Everyone**; those that had it off have **Off**.

## Control public links

Members and admins can share a file, image, presentation or Page with anyone through a public link that needs no sign-in. You decide who may do this.

1. Open **Settings → Organization → Apps and branding** and find **Public links**.
2. Under **Who can create public links**, choose **Admins and members** (the default), **Admins only** or **No one**. Guests can never create public links.
3. Under **Longest link expiry**, set 1 to 90 days (30 by default). People can choose a shorter expiry when they create a link.

![Apps and branding: brand colour and public link rules](images/org-admin/public-links-policy.png)

Good to know:

- Links made before you change the rules keep working until they expire or are revoked. To stop sharing at once, choose **No one** and revoke the existing links.
- Public pages show your organization's logo, name and brand colour, are hidden from search engines, and are never cached.
- A public link always opens through AgentZ, so it keeps working if the file later moves to the Archive.
- Creating and revoking links and changing these rules are recorded in the organization's audit log.

## Set up the Archive

The Archive keeps your organization's files in your own SharePoint site or Google Shared Drive, so AgentZ is not the only copy. Only owners, admins and Super Admins can set it up; members see the page but can't change it.

### Before you start

- For SharePoint: the organization's Microsoft 365 connection must be set up (**Settings → Organization → Microsoft 365**), including its tenant ID, and a SharePoint admin must grant the app access to one site.
- For Google Drive: the organization's Google Workspace connection must be set up, with the `drive` scope on its consent screen. Create a Shared Drive for the Archive (for example `AgentZ Archive`) and add the Workspace service account to it as **Content manager**.

### Pick a SharePoint location

1. In the [Microsoft Entra admin center](https://entra.microsoft.com), open **App registrations** and the app your Microsoft 365 connection uses. Under **API permissions**, add **Microsoft Graph → Application permissions → Sites.Selected**, then **Grant admin consent**.
2. Give the app one site. `Sites.Selected` reaches no site until you grant one. A SharePoint admin runs, for example:

   ```powershell
   Grant-PnPAzureADAppSitePermission -AppId <the app's client ID> -DisplayName AgentZ `
     -Site https://contoso.sharepoint.com/sites/Records -Permissions Write
   ```

3. In AgentZ, open **Settings → Organization → Archive**. Under **Pick a location**, choose **SharePoint** as the **Store** if asked, paste the **Site address** (for example `https://contoso.sharepoint.com/sites/Records`) and choose **Find site**.
4. Open a document library, pick or create a folder, and choose **Use this folder**.
5. Choose **Test and save**. AgentZ writes, reads and deletes a small test file. If a step fails, the page says which one and nothing is saved. When it passes: "Test passed. The Archive location is saved."

![Archive: pick a SharePoint location](images/org-admin/archive-location.png)

### Pick a Google Drive location

1. Open **Settings → Organization → Archive** and, under **Pick a location**, choose **Google Drive** as the **Store**.
2. Under **Archive access**, choose **Allow archive**. Google asks once to let AgentZ add and remove files in Shared Drives, then returns you to the Google Workspace settings. Go back to **Archive**. Knowledge sources and agent tools stay read-only.
3. Browse to the Shared Drive and folder, and save.
4. AgentZ writes, reads back and deletes a small test file. The location can be used only after the test passes.

Large files upload in parts and survive a dropped connection. Files can be moved or renamed inside the Shared Drive and keep working.

### Choose a policy

Policies stay off until a location passes the test. Under **Policy**, choose:

- **Off**: nothing new is archived. Files already archived stay there.
- **Primary: new files**: new files go to the Archive. AgentZ keeps recent files in a local cache and deletes its own copy only after the Archive's copy is read back and its checksum matches. While the Archive can't be reached, files wait locally as **Waiting to upload** and upload when it is back.
- **Scheduled: every night**: a nightly run moves files to the Archive. From 26.1231.1, this policy is called **Scheduled: every night** (it was "Scheduled: idle files"). Set it up in the schedule that appears:
  - **Runs at**: the hour of the nightly run (02:00 by default), in the **Time zone** below. The row shows the **Next run**.
  - **Files to move**: from 26.1231.1, **Files not opened for a while** (the default) or **All files, every night** (see [Move all files every night](#move-all-files-every-night)).
  - **Move files not opened for**: 7 to 3650 days (90 by default). Files never opened count from when they were created. It shows only with **Files not opened for a while**.
  - **Keep in AgentZ**: **Pinned files** (on by default) keeps files pinned to the organization, a workstream, an agent or knowledge; **Recently shared publicly** keeps files that had a public link in the last 30 days.
  - **Run now** starts a run straight away. **Recent runs** shows each run's progress, for example "Moving 120 of 400", what it moved and what failed.

  Live Pages and meeting transcripts are never moved by the schedule. If the provider slows a run down, it pauses and carries on from the same file.

#### Move all files every night

From 26.1231.1, choose **All files, every night** under **Files to move** to keep AgentZ's copy of almost nothing. Each night every file moves to the Archive, and AgentZ removes its own copy once the Archive's copy is checked. There is no option to archive files and also keep them in AgentZ.

These stay in AgentZ:

- Meeting transcripts, always.
- Pinned files, while **Pinned files** is on (the default). Turn it off to move them too.
- Files shared by public link in the last 30 days, while **Recently shared publicly** is on (the default). Turn it off to move them too; their links keep working.
- Files added or opened in the last hour. They may be in use, so they wait for the next night.
- Any file whose copy in the Archive is missing or doesn't match AgentZ's. AgentZ keeps its own copy, counts the file as failed in **Recent runs**, raises an alert and tries again the next night.

SharePoint adds its own properties to Office files (Word, Excel and PowerPoint) as they arrive. AgentZ compares everything else in the file, so these still move. If SharePoint changed anything else, or an Office file over 64 MB was changed at all, the file stays in AgentZ and counts as failed.

A new version of an archived file moves the next night. A file opened from the Archive comes back to be read, and that copy is removed again on a later night. Chat cards, search, folders and public links keep working, and who can open a file doesn't change.

![Archive on a Google Shared Drive with the Scheduled policy and an alert](images/org-admin/archive-scheduled.png)

![Schedule settings, Keep in AgentZ and Recent runs](images/org-admin/archive-schedule-runs.png)

Files go to `Archive/<Project>/<Workstream or Agent>/<YYYY-MM>/` under your folder by default; each part is named after the actual project, workstream or agent. Under **Workstream folders**, choose a workstream and a folder to send that workstream's files elsewhere.

Files from a private chat or a restricted group chat that nobody shared to the project go to `Archive/<Project>/Restricted chats/<Chat>/<YYYY-MM>/` instead, so you can give that folder narrower access. A private chat's folder is named `Private chat with <Agent>, <Person>`.

![Archive: location, policy and workstream folders](images/org-admin/archive-policy.png)

### What people see

- Files stay where they were in AgentZ: chat cards, **Artifacts**, workstream folders, agent recall, search and public links all keep working. The first open of an archived file is a little slower, then cached.
- In **Artifacts**, files show **Archived**, **Waiting to upload** or **Removed from archive**.
- Editing an archived file writes a new version back to the Archive.
- AgentZ decides who can open what, as before. Members don't need their own SharePoint access.
- What moves: files, chat attachments, Artifacts and presentations. Chats, memory, credentials and agent workspaces stay in AgentZ.

### Archive a Page

The owner of a Page can keep a snapshot of it in the Archive. Open the Page on the web or desktop app and open its **Archive** menu:

- **Archive**: saves a PDF and an HTML copy under `Archive/<Project>/Pages/<YYYY-MM>/`. The live Page keeps working.
- **Archive and retire**: does the same, then points the Page's public link at the HTML copy. The Page itself is not deleted.
- **Put link back on live page**: the public link opens the live Page again.

The PDF is text only (pictures appear as `[Image: description]`); the HTML copy keeps pictures and charts.

### Alerts

When something needs you, a notice appears at the top of **Archive**: files removed from the store, failed uploads, lost access or a failed scheduled run. Choose **Mark as reviewed** to clear it. Alerts are also in the activity log; there are no emails.

### Change or remove the location

1. Choose **Bring files back**. AgentZ copies every archived file back, checks each one and turns the policy off. The copies in SharePoint stay where they are.
2. When it finishes (refresh the page to see progress), choose **Change** or **Remove**. **Remove** stops AgentZ using the folder; nothing in it is deleted. Retired Pages go back to their live link.

**Test again** reruns the write, read and delete test at any time, and **Open** opens the folder in SharePoint or Google Drive. Archive settings are not in the mobile apps.

## Review usage

**Settings → Usage** shows runs, tokens and cost for everyone in your organization. Owners, admins and Super Admins see the full breakdown. Members see only what you allow (see [Let members see usage](#let-members-see-usage)).

1. Open **Settings → Usage**. Filter by **Project**, agent and **Model**, and pick a **Date range** (**Today**, **7 days**, **30 days** or **All time**).
2. **Type** splits calls and cost into **Chat models**, **Images**, **Videos** and **Voice**. Voice counts each speech request, live transcription and phone call on your own voice key. Its cost shows as **—**: "Voice providers don't report cost, so totals exclude voice.", and the **Cost** total says **Excludes voice**.
3. **Billed to** shows who pays: **Organization key** (your organization's connection), **Platform** (the server's own connection), a project's name (that project's own connection) or a member's name (their own key, where allowed). Calls by people or projects that no longer exist show **Former member** or **Deleted Project**.

![Usage: totals, Type and Billed to](images/org-admin/usage.png)

From 26.1218.5, the **Live voice minutes** card shows the total live call minutes for the period (for example "1 min") and an **Agent** and **Minutes** table. With no live calls it says "No live voice calls in this period.", and **All time** covers the past year ("Covers the past year."). Only owners, admins and Super Admins see it. From 26.1223.1, a line under the total, for example "Includes 12 min in meetings.", shows how many of those minutes were in meetings.

![Live voice minutes in Usage](images/org-admin/usage-live-voice-minutes.png)

![Live voice minutes, including minutes in meetings](images/org-admin/usage-live-voice-meetings.png)

From 26.1218.5-rc2, meeting speech-to-text on a member's own key, or a key lent to them, shows in **Usage** only for turns said to the agent (named, a follow-up, or a named request to leave). The speech provider still bills for every turn the agent heard, so if you lend a key you'll see fewer calls in **Usage** than on the provider's bill. Speech on the server's or organization's key is still counted for every heard turn, and the daily meeting allowance is unchanged.

On Android, **Settings** shows a **Usage** summary. For the full breakdown, type `/` at the start of a message in an agent's chat and choose **Settings: Usage**, or use the web or Windows app.

### Usage by person

From 26.1229.1, owners, admins and Super Admins can open **Settings → Usage → People**, on the web and in the Windows app. It lists everyone in the organization, guests included, for the project and dates you pick, even when usage is shared with members. The Android app doesn't have it.

1. Open **Settings → Usage** and choose **People**. The most tokens come first. Choose a column to sort by it, or type in **Search by name or email**.
2. The columns are **Last sign-in**, **Last active** (their last message in this organization), **Messages**, **Agents**, **Workstreams**, **Tokens** and **Cost**.
3. **Never** means they haven't signed in. **Not recorded** means the records don't go back far enough. A sign-in belongs to the account, so it may have been for another organization they are in.
4. Choose a person to see their tokens, calls and cost by agent and by model, and their workstreams. **How it started** splits their usage into **Asked for directly** and **Automatic work** ("Their routines, webhooks, emails and tickets").
5. **Removed people** adds up people who left, and **Other** Super Admins who aren't members, so the total matches **Overview**.

![Usage → People](images/org-admin/usage-people.png)

![One person's usage](images/org-admin/usage-person.png)

People shows counts and dates only: no messages, chat titles, IP addresses or devices. Private chats count in the totals but are never listed. Opening someone's usage is recorded in the audit log.

From 26.1229.1, a cost is no longer blank because one call has none: totals, models, agents and days show the known cost and how many calls it leaves out, for example "4 calls not priced". A cost nobody reported still shows a dash, never zero. The agent table is ordered by cost, then calls, and owners and admins also see usage by agent on Android.

### Let members see usage

In **Settings → Usage**, the **What members see** card decides what members see:

1. **Members can see usage**: **Off** (the default), **Their own** or **All agents**. "Shown by agent in their Settings, without model or key names. All agents covers the projects each member is in, never other people's private chats."
2. **Show costs to members**: off by default ("Off, members see requests and tokens only."). You can turn it on once **Members can see usage** isn't **Off**.

Members never see model or provider names, key or connection names, or other people's names. Your own view doesn't change. These settings are on the web and Windows app only.

![What members see: Members can see usage set to Their own, and Show costs to members](images/org-admin/usage-what-members-see.png)

## Back up and restore your organization

From 26.1231.1, owners and admins can make a locked copy of the organization and restore it into a new, empty organization, on the same AgentZ server or on another one running the same or a newer version. This is for one organization. To protect the whole server, a Super Admin uses [Back up and restore the platform](super-admin-guide.md#back-up-and-restore-the-platform).

Open **Settings → Organization → Backup** ("A locked copy of this organization that you can restore into a new one."). Members and guests don't see the page. On Android, the page shows the password, the schedule and the backups, but you make changes on the web or in the Windows app. If the page says "A Super Admin turned backups off for this organization.", you can only delete backups.

![Settings → Organization → Backup, with the password set, a daily backup at 2 AM and three backups](images/org-admin/organization-backup.png)

[The same screen in dark theme](images/org-admin/organization-backup-dark.png)

### Set the backup password

1. Under **Backup password**, enter a **New password** ("At least 12 characters. Keep it somewhere safe.") and **Repeat password**.
2. Choose **Save password** and confirm it's you.

The backup is locked with this password. Nobody can recover a lost password, not even a Super Admin, and the server can't open its own backups. Changing the password with **Change password** affects later backups only; earlier ones keep the password they were made with.

### Make a backup

1. Choose **Back up now**. The list under **Backups** shows "Backing up" with the number of items so far. One backup runs at a time on a server, so yours may show **Waiting to start**.
2. When it's done, the backup shows its size, who made it (or **Daily**), and **Left out:** with the number of each kind of item it left out, never their names.
3. To keep a copy somewhere else, choose the download button beside it. A file ending in `.agentzbackup` is saved. Backups are kept in the server's own file storage, so download the ones you want to keep off the server.

To stop a backup that's running, choose its stop button and **Stop backup** ("What was written so far is deleted."). To delete one, choose **Delete backup** ("This can't be undone."). You can keep 20 backups made by hand.

### Daily backups

1. Turn on **Daily backup**. It shows **Next:** with the date and time of the next one.
2. Set **Runs at**, the **Time zone** and **Daily backups to keep** ("Older daily backups are deleted. Others stay.").

Daily backups run without the password. A daily backup includes what the person who saved the schedule can open.

### What a backup holds

**What a backup holds** on the page lists what's included and left out for your organization.

Included:

- Everything you can open in the organization: people and roles, departments, projects, agents with their setup and history, chats, workstreams, files and folders, the Board with its files, Pages, knowledge, memory, skills with every version, routines, services and settings. Admins can open restricted chats and private workstreams, so those are included.
- "Keys and passwords the organization's admins manage."
- Skill drafts stay drafts. A skill for chosen agents, one of whom isn't in the backup, comes back switched off, so you can check who it's for before turning it on.

Left out:

- **Private content:** members' private chats, personal projects, and chats you can't open, unless a Super Admin allows private content for your organization. Each backup shows how many were left out.
- **Keys managed by Super Admins:** the organization's service keys, and its model and memory keys, unless a Super Admin turns on **Include keys managed by Super Admins** for your organization. They need entering again after a restore.
- Passwords and the memory key of a project you haven't joined.
- Members' own keys and passwords, always.
- Sign-in sessions, API keys, public links, custom addresses, Microsoft and Google sign-in, computers, billing and usage, tool servers that run a command on the server, and voice requests from a call that were still waiting or running.

If **Include keys managed by Super Admins** is off, a Super Admin can still include those keys in a backup they start themselves, and only a Super Admin can download it. Daily backups follow the switch alone, whoever saved the schedule. With the switch on, the page says whether daily backups include them: "Service and model keys managed by Super Admins, but only in backups you start yourself. Daily backups leave them out."

### Restore into a new organization

A restore needs a new organization where nothing has been made yet, and you as its owner. A Super Admin creates it (see [Create an organization](super-admin-guide.md#create-an-organization)).

1. As the new organization's owner, open **Settings → Organization → Backup**. Under **Restore**, choose **Choose file** and pick the `.agentzbackup` file. The upload can be up to 20 GB. Keep the page open while it says "Uploading … Keep this page open."
2. Enter the **Backup password** and choose **Open backup**. You can try 10 times in 10 minutes.
3. Check the organization's name, **Made** with the date, **Source** (an id that's the same for every backup of one organization) and the number of people. Check the date in particular: an older real backup could have been put in place of the one you meant.
4. Choose **Restore**. "You can leave this page. If it stops, nothing is kept."
5. When the **Restore report** shows, choose **Open organization**.

A restore is all or nothing. If it fails, or the server restarts, nothing is kept, and nobody sees any of it until it finishes. If your own email address is in the backup, verify it first.

The **Restore report** shows what was restored, **Left out when the backup was made**, **People** (or "Everyone has joined."), **Former owners**, and **Needs you** with what to set up again.

### What to set up again

- **Connected apps:** "Connected apps: connect them again."
- **Services and model accounts:** "Services: a Super Admin enters the keys again in Services." and "Model accounts: connect them again in Models.", unless the new organization's **Include keys managed by Super Admins** switch is on or a Super Admin ran the restore.
- **Routines:** "Routines: they are paused. Turn on the ones you need." Tool servers and knowledge sources are turned off too.
- **Agents:** they get no mailbox, phone number, Teams calling or meeting access until you set it up again ("Agent mailboxes: give agents a new address.", "Meetings: turn them on again.").
- **Archive:** "Archive: set it up again to open archived files." Archived files keep their links and open once the Archive uses the same store.
- **App limits:** limits on which agents can use an app are kept. An agent, department or workstream that wasn't in the backup is taken off the limit. If none is left, no agent can use the app until you choose again.

### How people come back

- People are matched by email and invited. Nobody gets in until they accept with a verified email address. **People** in the report lists who hasn't joined yet.
- Former owners join as admins. **Former owners** in the report lists them, so you can make them owners again. Nobody becomes a Super Admin.
- Each person's private content opens only for them, once they accept. If they verify their address after joining, it opens within 15 minutes.
- Tickets someone made or that were for someone go back to that person when they accept. Until then, they show you in their place.
- Restored messages and comments say **Restored from a backup by** and your name, also in shared copies, exports and what agents read, because the file alone doesn't prove who wrote them.

### Move your organization to another server

1. On the old server, make a backup and download it.
2. On the new server, which must run the same or a newer AgentZ version, ask a Super Admin to create a new organization with you as its owner.
3. Restore the backup into it, then set up what the report lists under **Needs you**.
4. Ask everyone to accept their invitations. Keep the old organization until you have checked the new one.

## Troubleshooting

- **A member's call to an agent's phone number is in External calls, not their private chat**: this is a known limit. Calls to a phone number (DDI) always go to the agent's **External calls**, because members have no phone numbers in AgentZ to match. Teams calls from members follow **Teams and phone calls go to**.
- **The Sign-in page says a personal organization cannot use organization sign-in**: sign-in works only in an organization created for a company or team. Ask your Super Admin to create one.
- **People cannot sign in after setup**: check that the Super Admin has allowed it, that their email domain is listed, and, if you limit sign-in to groups, that they are in one of them. Use **Test sign-in**.
- **Microsoft sign-in shows an error**: the sign-in page says why, without naming the check that failed. Your server's logs record the exact reason.
  - "Your Microsoft account isn't allowed for this organization. Sign in with your work account, or ask your admin.": they used a guest or personal account, their email domain isn't listed, or Entra has them disabled, removed or outside the allowed groups.
  - "Sign-in with Microsoft isn't set up correctly. Ask your admin to run Test sign-in.": check the tenant ID, client ID and secret, and the permissions, with **Test sign-in**.
  - "That sign-in expired. Start again.": they took too long or used an old sign-in page. Ask them to start again.
- **Sync now says "A sync ran less than a minute ago"**: each provider syncs at most once a minute. Wait a minute and try again. If it says a sync is already running, its result appears on the **Last sync** row when it finishes.
- **The sync removed nobody, or someone is still listed**: a person is removed only when they are inactive in every provider that links them, and only if the sync added them.
- **A member says the agent refused to change its setup**: that is expected. Make the change yourself in the agent panel, or make the person an admin.
- **Auto approval is not available ("Add a model in Settings to use this.")**: choose an organization model as the **Approval model** in **Settings → Models**.
- **Add or Move to folder is missing in Artifacts**: you are not an admin of that project, or the folder is locked to the Knowledge Agent.
- **Sign-in fails once your custom domain shows Active**: add the **Redirect URI** (Entra) or **Sign-in redirect URI** (Google) on your domain, as **Sign-in** shows it, to the Entra app or Google OAuth client.
- **Someone sees "Your organization signs in with Microsoft or Google on its own address. Enter your email to continue there."**: they started Microsoft or Google sign-in on the main address. Ask them to enter their email and choose **Continue**, or to open your domain.
- **Custom domain says "HTTPS works, but the web app at" your domain "answered" an error**: the server is older than 26.1218.3. Ask your Super Admin to update AgentZ.
- **Your domain doesn't open, or shows a certificate error**: check the DNS `A` record points at the server, then open the domain again; HTTPS is issued on first use.
- **Members see "Only organization admins can create public links." or "Your organization has turned off public links."**: check **Who can create public links** under **Apps and branding**.
- **The Archive test fails while connecting or opening the folder**: check `Sites.Selected` has admin consent and the site was granted to the app with write access.
- **A file shows Removed from archive**: someone deleted it in SharePoint or the Shared Drive. Restore it there from the recycle bin or trash if you still need it.
- **A scheduled run stopped with an alert about access**: the Workspace service account lost its **Content manager** role on the Shared Drive, or **Archive access** was revoked. Fix it and choose **Allow archive** again if needed; the next night's run tries again.
- **Archive is missing from a Page's menu**: only the Page's owner can archive it, on the web or desktop app.
- **A knowledge source never starts**: check that the organization's Microsoft 365 or Google connection is set up and that your Super Admin has the Knowledge Agent and that source type turned on.
