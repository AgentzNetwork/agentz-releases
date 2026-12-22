# Microsoft 365, Teams and voice setup playbook

This playbook connects one AgentZ organization to Microsoft 365. Work through it top to bottom. It matches AgentZ 26.1218.7 (server, Windows and Android).
Each part ends with tests, so you know it works before you move on.

| Part                                                                                | What it turns on                                                                    | Needs                                                             |
| ----------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- | ----------------------------------------------------------------- |
| [1. Entra ID app](#part-1-entra-id-app-sharepoint-onedrive-outlook-and-teams-chats) | SharePoint, OneDrive, Outlook mail and calendar, Teams chats and channels from bots | Entra ID admin                                                    |
| [2. Teams bot](#part-2-teams-bot-direct-messages-group-chats-and-channels)          | People message a bot in Teams: direct messages, group chats, channels               | Azure subscription, Teams admin                                   |
| [3. Voice](#part-3-voice-phone-and-teams-calls)                                     | People call a bot by phone or from Teams, and bots place calls                      | Azure subscription, a phone number, Teams Phone for Teams calling |
| [4. Per-agent accounts](#per-agent-accounts)                                        | An agent acts as its own Microsoft 365 user, Teams contact and phone number         | A licensed user per agent; parts 2 and 3 for its Teams app and number |

Parts 2, 3 and 4 are optional. Part 1 is needed for the bot tools, and its Entra app is also how
each agent's own account signs in.

Sign-in and Microsoft 365 are separate. **Sign-in** (Settings → Organization → Sign-in) lets people
sign in to AgentZ with their Microsoft account; see the
[Organization admin guide](org-admin-guide.md#set-up-microsoft-entra-sign-in). **Microsoft 365**
(Settings → Organization → Microsoft 365) gives agents access to mail, calendar, files, Teams and
calls. You can set up either one without the other.

## Before you start

You need:

- **AgentZ:** an organization owner or admin account.
- **Microsoft 365:** a Global Administrator, or both an Application Administrator (for consent) and a
  Teams Administrator (for parts 2 and 3).
- **Azure:** a subscription where you can create resources (parts 2 and 3). Use the same Entra tenant
  as Microsoft 365.
- **A service account:** a licensed Microsoft 365 user the bots act as, for example
  `agentz@yourcompany.com`. Bots read and send mail, files and messages as this account, so give it
  access only to what the bots should see. A dedicated account is safer than an administrator's own.
- **Voice (part 3):** an ElevenLabs connection for the organization, set up by a Super Admin under
  **Settings → Organization → Services**. Calls use ElevenLabs live transcription and its voices.

### Step 0: pick the address and copy the four URLs

1. In AgentZ, open **Settings → Organization → Microsoft 365** (right after **Sign-in**; owners and
   admins only). **Connect apps → Integrations → Microsoft 365 & Teams** opens the same page.

   ![Settings, Organization, Microsoft 365](images/org-admin/m365-settings.png)

2. If this organization uses its own hostname (for example `ai.yourcompany.com`), set it up first:
   see [Use your organization's own domain](org-admin-guide.md#use-your-organizations-own-domain).
   The URLs below then use that hostname.
3. Copy the four URLs under **Azure & Entra ID Callback Endpoints** into a note:
   - **Entra ID OAuth Redirect URI**: `https://<host>/api/oauth/microsoft/callback`
   - **Teams Bot Messaging Endpoint (Per-Org)**: `https://<host>/api/messaging/teams/webhook/<org-id>`
   - **ACS Voice Event Grid Webhook**: `https://<host>/api/telephony/acs/events/<org-id>?token=…`
   - **ACS Voice Media WebSocket**: `wss://<host>/api/telephony/acs/media/<org-id>?token=…`

   The two ACS URLs include a secret token. Keep it: Azure must call the URL exactly as shown, and
   anyone with it can send call events for this organization.

## Part 1: Entra ID app (SharePoint, OneDrive, Outlook and Teams chats)

### 1.1 Register the app

1. Go to [Microsoft Entra admin center](https://entra.microsoft.com) → **Identity → Applications →
   App registrations → New registration**.
2. **Name:** `AgentZ` (or `AgentZ - <organization>`).
3. **Supported account types:** _Accounts in this organizational directory only (Single tenant)_.
4. **Redirect URI:** platform **Web**, value = your **Entra ID OAuth Redirect URI** from step 0.
5. Click **Register**. On the **Overview** page copy:
   - **Application (client) ID**
   - **Directory (tenant) ID**

### 1.2 Create a client secret

1. **Certificates & secrets → Client secrets → New client secret**.
2. Description `AgentZ`, expiry **24 months**. Put a reminder in your calendar to rotate it before it
   expires: Microsoft 365 tools stop working on that date.
3. Copy the secret **Value** now (not the Secret ID). It is shown once.

### 1.3 Add the Microsoft Graph permissions

**API permissions → Add a permission → Microsoft Graph → Delegated permissions**, then add every one
of these:

| Permission                                         | Used for                                                           |
| -------------------------------------------------- | ------------------------------------------------------------------ |
| `offline_access`, `openid`, `profile`, `User.Read` | Signing in and staying signed in                                   |
| `Sites.ReadWrite.All`                              | SharePoint: open a link, search, upload                            |
| `Files.ReadWrite.All`                              | OneDrive and SharePoint files: list, read, upload                  |
| `Mail.ReadWrite`                                   | Outlook: list and search mail                                      |
| `Mail.Send`                                        | Outlook: send mail                                                 |
| `Calendars.ReadWrite`                              | Outlook calendar: list and create events, including Teams meetings |
| `Chat.ReadWrite`                                   | Teams: list and post to 1:1 and group chats                        |
| `ChannelMessage.Send`                              | Teams: post to a channel                                           |
| `Team.ReadBasic.All`                               | Teams: list the teams the account is in                            |
| `Channel.ReadBasic.All`                            | Teams: list a team's channels                                      |

Then click **Grant admin consent for <tenant>** and confirm. Every row should show a green tick under
**Status**.

These are delegated permissions: bots can only reach what the service account itself can reach.

### 1.4 Connect AgentZ

1. Back in **Settings → Organization → Microsoft 365**, section **1. SharePoint, OneDrive & Outlook**.
2. Choose **Bring Your Own Entra App**.
3. Enter **Tenant ID**, **Application (Client) ID** and **Client secret**, then choose
   **Save M365 Configuration**. Once a secret is saved, the field shows **Saved** ("Saved. Enter a new
   one to replace it."); leave it as is to keep the secret.
4. Click **Connect Microsoft 365**, sign in as the **service account**, and accept.
5. The section shows **Connected** with the account's email.

If you connected before this playbook added `Team.ReadBasic.All` and `Channel.ReadBasic.All`, click
**Connect Microsoft 365** again so the new permissions are granted.

### 1.5 Test

First click **Test SharePoint & Graph**. It should say _Connected as <service account> (N SharePoint
sites visible)_.

Then, in a chat with any bot in this organization, ask it each of these. Each should answer with real
data, not an error.

| Ask the bot                                                     | Expect                                                |
| --------------------------------------------------------------- | ----------------------------------------------------- |
| "List the files in my OneDrive."                                | File and folder names                                 |
| "Search SharePoint for _<a document you know exists>_."         | That document, with a link                            |
| "Show my last five emails."                                     | Subjects and senders                                  |
| "Send a test email to _<your address>_ saying hello."           | The email arrives (it asks first if approvals are on) |
| "What's on my calendar tomorrow?"                               | Tomorrow's events                                     |
| "List my Teams chats and teams."                                | Chats, then teams                                     |
| "Post 'hello from AgentZ' in the _<team>_ _<channel>_ channel." | The message appears in Teams                          |

## Part 2: Teams bot (direct messages, group chats and channels)

This lets people message a bot inside Teams. Messages go to the **Default Teams Bot** you choose, and
its reply is posted back in the same chat.

### 2.1 Create the Azure Bot

1. In the [Azure portal](https://portal.azure.com), **Create a resource → Azure Bot**.
2. **Bot handle:** `agentz-<organization>`. **Pricing tier:** Standard (Free is fine for testing).
3. **Type of App:** _Single Tenant_.
4. **Creation type:** _Use existing app registration_, and enter the **Application (client) ID** from
   step 1.1. You can reuse the same app and secret, or register a separate app for the bot; a
   separate app keeps chat and file permissions apart.
5. Create it, then open the bot resource:
   - **Settings → Configuration → Messaging endpoint:** your **Teams Bot Messaging Endpoint** from
     step 0. Save.
   - **Settings → Channels → Microsoft Teams:** accept the terms, choose **Microsoft Teams
     Commercial**, and **Apply**.

### 2.2 Make it a Teams app

1. Open the [Teams Developer Portal](https://dev.teams.microsoft.com) → **Apps → New app**.
2. Fill in **Basic information** (name, short and long description, developer name, website, privacy
   and terms URLs: your company's pages are fine).
3. **App features → Bot → Enter a bot ID**: the Application (client) ID. Under **scopes**, tick
   **Personal**, **Team** and **Group Chat**. Save.
4. **Publish → Publish to your org**.

   **Download Teams App Manifest (JSON)** on the AgentZ Microsoft 365 page gives a manifest already
   filled in with the bot ID and your hostname. In the Developer Portal you can paste its values, or
   zip it with a 192×192 colour icon and a 32×32 outline icon and use **Apps → Import app**.
5. A Teams administrator approves it: [Teams admin center](https://admin.teams.microsoft.com) →
   **Teams apps → Manage apps**, find the app, **Publish** (or **Allow**). Check that your app
   permission policy allows it for the people who should use it.

### 2.3 Connect AgentZ

1. In **Settings → Organization → Microsoft 365**, section **2. Microsoft Teams Messaging**, turn the
   switch on.
2. **Teams Bot App ID:** the bot's Application (client) ID.
3. **App password:** the client secret **Value** of that app.
4. **Default Teams Bot:** the AgentZ bot that should answer.
5. **Save**.

### 2.4 Test

| Do this in Teams                                                                         | Expect                                                         |
| ---------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| Open **Apps**, find the AgentZ app, **Add**, and send "hello"                            | The default bot replies in the chat within a few seconds       |
| Add the app to a group chat and send "@AgentZ what can you do?"                          | A reply in the group chat                                      |
| Add the app to a team, then in a channel send "@AgentZ summarise this channel's purpose" | A reply in the channel thread                                  |
| In AgentZ, open your private chat with the default bot                                   | Your 1:1 Teams message shows, labelled `[Microsoft Teams: <name>]` |

From 26.1218.5, group chat and channel messages are answered only, from knowledge shared with external people, and are written to the agent's External messages. From 26.1218.5-rc2, when everyone in the chat is a member of the agent's project, the agent works as the person who wrote (see the [Organization admin guide](org-admin-guide.md#teams-messages-to-agents)).

No reply? See [Troubleshooting](#troubleshooting).

## Part 3: Voice (phone and Teams calls)

Calls run through Azure Communication Services (ACS). AgentZ answers each call with the **Default
Voice Bot**: it transcribes the caller live, predicts when they have finished speaking, replies in
the bot's voice, and stops talking the moment the caller talks over it. Background noise is filtered
out, so a TV or office chatter does not interrupt the bot.

There are two ways in. Do 3.1, then 3.2 **or** 3.3 (or both), then 3.4 to 3.6.

### 3.1 Create the Communication Services resource

1. Azure portal → **Create a resource → Communication Services**.
2. **Data location:** _Europe_ (keep call data in the EU).
3. Create it, then open the resource and copy:
   - **Settings → Keys → Primary connection string**
   - **Overview → JSON View → `immutableResourceId`** (a GUID). Teams calling needs it.

### 3.2 Option A: a phone number on ACS (existing ACS customers only)

> **Microsoft is retiring this option.** Only customers with a Communication Services resource created before 23 October 2026 can still get ACS phone numbers, and the service ends on 30 September 2028. Everyone else uses option B. See Microsoft's [retirement guide](https://learn.microsoft.com/en-us/azure/communication-services/acs-retirement-and-breaking-changes-guide).

People dial a number that rings the bot.

1. In the ACS resource, **Telephony and SMS → Phone numbers → Get**.
2. Choose a country, **Toll-free** or **Geographic**, and **Inbound and outbound calling**. Which numbers
   are available depends on the country and on your Azure billing address; if Ireland is not offered,
   use option B, which uses Teams Phone numbers.
3. Note the number in `+E.164` form (for example `+3531…`).

### 3.3 Option B: Teams Phone (calls to and from Teams)

This routes a Teams resource account to the bot, so people call it from Teams or from a Teams phone
number, and the bot can call Teams users. Microsoft lists Teams Phone extensibility as **preview**.

You need a **Teams Phone Resource Account** licence (free with Teams Phone) and, for a phone number
on it, a Calling Plan, Operator Connect or Direct Routing.

1. Teams admin center → **Voice → Resource accounts → Add**. Name `AgentZ voice`, type **Auto
   attendant**. Assign the licence and, if wanted, a phone number.
2. Open PowerShell with the
   [MicrosoftTeams module](https://learn.microsoft.com/microsoftteams/teams-powershell-install) and run,
   replacing the values:

   ```powershell
   Connect-MicrosoftTeams
   # Route the resource account's calls to your ACS resource.
   Set-CsOnlineApplicationInstance -Identity agentz-voice@yourcompany.com -AcsResourceId <immutableResourceId>
   Sync-CsOnlineApplicationInstance -ObjectId (Get-CsOnlineApplicationInstance -Identity agentz-voice@yourcompany.com).ObjectId
   # Let the ACS resource call Teams users (outbound calls from the bot).
   Set-CsTeamsAcsFederationConfiguration -EnableAcsUsers $True -AllowedAcsResources @('<immutableResourceId>')
   ```

3. Authorise the ACS resource to receive the resource account's calls, with Microsoft's
   [Teams Extension access assignments API](https://learn.microsoft.com/azure/communication-services/quickstarts/tpe/teams-phone-extensibility-answer-teams-calls):

   ```http
   PUT https://<acs-resource>.communication.azure.com/access/teamsExtension/tenants/<tenant-id>/assignments/<resource-account-object-id>?api-version=2025-03-02-preview
   Content-Type: application/json

   { "principalType": "teamsResourceAccount" }
   ```

   Sign the request with the ACS access key as Microsoft's page describes. A `201 Created` response
   means it worked.
4. Changes can take up to 24 hours to reach Teams. Note the resource account's object ID: in AgentZ
   the caller ID is `8:orgid:<object-id>`.

### 3.4 Send incoming calls to AgentZ

1. In the ACS resource, **Events → + Event Subscription**.
2. **Name:** `agentz-incoming-call`. **Event schema:** _Event Grid Schema_.
3. **Filter to Event Types:** only **Incoming Call**.
4. **Endpoint type:** _Web Hook_. **Endpoint:** your **ACS Voice Event Grid Webhook** URL from step 0,
   including `?token=…`.
5. **Create**. Azure validates the endpoint on the spot; AgentZ answers the check automatically. If
   creation fails, check that the URL is reachable from the internet over HTTPS.

The **ACS Voice Media WebSocket** URL needs no setup in Azure: AgentZ hands it to ACS when it answers.

### 3.5 Connect AgentZ

1. Make sure the organization has an **ElevenLabs** voice connection. A Super Admin connects it in
   **Settings → Organization → Services** (see the
   [Super Admin guide](super-admin-guide.md#connect-organization-services)). Without it calls are
   answered but cannot hear or speak.
2. In **Settings → Organization → Microsoft 365**, section **3. Microsoft Teams Voice Calls**, turn the switch on and enter:
   - **ACS connection string** from 3.1
   - **Teams Resource Account / Caller ID**: the ACS phone number (`+…`) from 3.2, or
     `8:orgid:<object-id>` from 3.3
   - **Default Voice Bot**: the bot that answers calls
   - **Teams and phone calls go to**: **Caller's private chat** (the default) or **Agent's shared chat**,
     for Teams callers who are members. Callers who aren't members, and for now every call to a phone
     number, go to the bot's **External calls**, which only admins can see.
3. **Save**.

### 3.6 Test

| Do this                                                                         | Expect                                    |
| ------------------------------------------------------------------------------- | ----------------------------------------- |
| Call the number (or the resource account from Teams)                            | The bot answers within two rings          |
| Say "Hi, what can you help me with?" and stop                                   | A spoken reply within about two seconds   |
| Pause mid-sentence ("I need a meeting on… Thursday")                            | The bot waits for the end of the sentence |
| While it talks, say "Stop, wait a second"                                       | It stops talking at once and listens      |
| Play music or talk quietly near the phone while it speaks                       | It keeps talking                          |
| Say "Goodbye"                                                                   | It says goodbye and hangs up              |
| In a bot chat, ask "Call me on Teams" (with your Teams user ID) or "Call +353…" | The call rings                            |
| Open the caller's private chat with the bot, or its **External calls**          | Each spoken turn is in the transcript     |

## Per-agent accounts

By default every bot acts as the organization's service account from part 1. An agent can instead
have its own Microsoft 365 user, so its mail, calendar, files and Teams messages are its own, plus
its own Teams contact and phone number. Agents without their own setup keep using the
organization's.

Rules AgentZ enforces:

- Each Microsoft 365 account belongs to one agent only, and is never the organization's own account.
- An agent only ever acts as its own account or the organization's, never another agent's.
- Only organization owners and admins connect, change or disconnect an agent's account. Each change
  is written to the audit log. Disconnecting deletes the agent's stored tokens.
- Every Microsoft 365 tool result records which account it ran as (`actingAs`).

### 4.1 Create the agent's user

1. In the [Microsoft 365 admin center](https://admin.microsoft.com), **Users → Active users → Add a
   user**, for example `ava@yourcompany.com`, with a licence that includes Exchange, OneDrive and
   Teams (Business Basic or higher).
2. Give it access to the mailboxes, SharePoint sites and Teams it should use, and nothing else.
3. Sign in once as that user in a private browser window to set its password and MFA.

No new Entra app is needed: the agent signs in through the app from part 1, using the admin consent
already granted.

### 4.2 Connect the agent's account

1. In AgentZ, open the agent, then its **Microsoft 365** section.
   The section appears only after Part 1 (**Tenant ID**, **Application (Client) ID** and **Client secret**) is
   saved and connected. Until then, owners and admins see a **Microsoft 365** card that says "Set up
   Microsoft 365 for your organization first", with **Open Microsoft 365 settings**. On Android, the
   same line appears under **Microsoft 365** in the agent's settings, with "Organization owners and
   admins set it up in Organization settings on the web."

   ![The agent's Microsoft 365 card before Part 1 is set up](images/org-admin/m365-agent-setup-card.png)

2. **Connect its own account**, and sign in as the agent's user (not your own).
3. The section now shows **Uses its own account: ava@yourcompany.com**. **Test** confirms it.

### 4.3 Optional: the agent's own Teams contact

1. Create an Azure Bot for the agent as in 2.1, for example `agentz-ava`, with its own app
   registration and secret.
2. **Messaging endpoint:** copy **Messaging endpoint for its Azure Bot** from the agent's Microsoft
   365 section. It ends in `/agents/<agent-id>`.
3. Turn on the Microsoft Teams channel, as in 2.1.
4. In the agent's section, open **Own Teams app and phone number**, enter the **Teams app (Azure
   Bot) ID** and **Teams app password**, and **Save**.
5. **Teams app manifest** downloads a manifest with the agent's name. Publish it as in 2.2.

People then find the agent in Teams by its own name, and its messages go to that agent only.

### 4.4 Optional: the agent's own phone number

1. Get another number on the ACS resource from part 3 (3.2), or another Teams resource account (3.3).
2. In the agent's section, enter it under **Phone number or resource account** (`+353…`, or
   `8:orgid:<object-id>`), and **Save**.

No Azure change is needed: the Event Grid subscription from 3.4 already sends every incoming call to
AgentZ, which hands calls to this number to the agent. Calls the agent places show this number.

### 4.5 Test

| Do this                                                        | Expect                                                              |
| -------------------------------------------------------------- | ------------------------------------------------------------------- |
| Ask the agent "What's in my inbox?"                            | It reads the agent's own mailbox; the tool result names its account |
| Ask another agent the same                                     | It reads the organization's service account mailbox                 |
| Message the agent's Teams app                                  | That agent replies, not the default Teams bot                       |
| Call the agent's number                                        | That agent answers                                                  |
| Ask the agent to call your mobile                              | The call shows the agent's number                                   |
| **Use the organization's** in the agent's section              | It goes back to the organization's account, Teams app and number    |
| Connect the same user for a second agent                       | AgentZ refuses: the account already belongs to the first agent      |

## Troubleshooting

| Symptom                                                                 | Likely cause and fix                                                                                                                                                                      |
| ----------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Connect Microsoft 365** returns _redirect URI mismatch_               | The app's redirect URI differs from the one in step 0. Copy it again, including `https://` and no trailing slash. With a custom domain, the redirect URI uses that hostname.              |
| _Microsoft 365 Entra ID Client ID and Client Secret are not configured_ | Part 1.4 step 3 was not saved, or the secret was the Secret ID instead of its Value.                                                                                                      |
| A bot tool fails with _403 Forbidden_                                   | A permission is missing or not consented. Recheck the table in 1.3, grant admin consent, then **Connect Microsoft 365** again.                                                            |
| Tools stop working on a date                                            | The client secret expired. Create a new one (1.2) and save it in AgentZ.                                                                                                                  |
| Teams messages get no reply                                             | The messaging endpoint is wrong, the Teams channel is not enabled on the Azure Bot, the app password is not the app's secret Value, or no Default Teams Bot is set.                       |
| The Teams app is not found in Teams                                     | It is not approved in Teams admin center, or a permission policy blocks it.                                                                                                               |
| Calls ring but are not answered                                         | The Event Grid subscription is missing or filtered to other events, the Voice switch is off, or the connection string is wrong.                                                           |
| Calls connect but stay silent                                           | The organization has no ElevenLabs voice connection (3.5 step 1). Ask a Super Admin.                                                                                                      |
| The bot cannot call Teams users                                         | `Set-CsTeamsAcsFederationConfiguration` was not run with your immutable resource ID, the change has not propagated yet (allow 24 hours), or the person called has no Teams Phone licence. |
| A member's call to the bot's phone number lands in **External calls**  | Known limit: calls to a phone number (DDI) always go to the bot's **External calls**, because members have no phone numbers in AgentZ to match. Teams calls from members follow **Teams and phone calls go to**. |

## Security notes

- The client secret, Teams app password and ACS connection string are stored encrypted. Only
  organization owners and admins can see or change them.
- Bots act as the service account, or as their own account when one is connected (part 4). Remove
  each account's access to anything its bots should not read.
- To limit SharePoint to chosen sites, replace `Sites.ReadWrite.All` with `Sites.Selected` and grant
  the app each site. Search across all sites then stops working.
- To disconnect, click **Disconnect** in AgentZ, then in Entra remove the app's consent (**Enterprise
  applications → AgentZ → Permissions**) or delete the app registration.
