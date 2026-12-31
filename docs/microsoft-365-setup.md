<img src="images/agentz-icon.png" alt="AgentZ" width="64" height="64">

# Microsoft 365, Teams and voice setup playbook

This playbook connects one AgentZ organization to Microsoft 365. Work through it top to bottom. It matches AgentZ 26.1231.1 (server, Windows and Android).
Each part ends with tests, so you know it works before you move on. The features new in 26.1223.1 haven't been tested against real Microsoft 365 services yet; [4.12](#412-test-with-real-microsoft-365-services) lists the tests to run.

| Part                                                                                | What it turns on                                                                    | Needs                                                             |
| ----------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- | ----------------------------------------------------------------- |
| [1. Entra ID app](#part-1-entra-id-app-sharepoint-onedrive-outlook-and-teams-chats) | SharePoint, OneDrive, Outlook mail and calendar, Teams chats and channels from bots | Entra ID admin                                                    |
| [2. Teams bot](#part-2-teams-bot-direct-messages-group-chats-and-channels)          | People message a bot in Teams: direct messages, group chats, channels               | Azure subscription, Teams admin                                   |
| [3. Voice](#part-3-voice-phone-and-teams-calls)                                     | People call a bot by phone or from Teams, and bots place calls                      | Azure subscription, a phone number, Teams Phone for Teams calling |
| [4. An agent as a Microsoft 365 colleague](#set-up-an-agent-as-a-microsoft-365-colleague) | An agent works as its own Microsoft 365 user: email, Teams messages, files, phone number, meeting invites and meetings, checked on one setup page | A licensed user per agent; parts 2 and 3 for its Teams app and number; a Recall.ai account for meetings |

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
| `Files.ReadWrite.All`                              | OneDrive and SharePoint files: list, read, upload, edit, share     |
| `Mail.ReadWrite`                                   | Outlook: list and search mail                                      |
| `Mail.Send`                                        | Outlook: send mail                                                 |
| `Calendars.ReadWrite`                              | Outlook calendar: list and create events, including Teams meetings |
| `Chat.ReadWrite`                                   | Teams: list and post to 1:1 and group chats, and answer messages to an agent's own account |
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
5. The section shows **Connected** with the account's email. From 26.1223.1, it shows **App details saved, sign-in needed** when the app details are saved but nobody has signed in, and **Sign-in expired, reconnect** when Microsoft no longer accepts the sign-in ("Microsoft no longer accepts the saved sign-in, so agents can't use Microsoft 365 until someone signs in again with Reconnect Microsoft 365 below."). The last failed sign-in and its reason are shown under it, and each sign-in, sign-out and failure is written to the audit log.

   ![The Microsoft 365 page with Sign-in expired, reconnect](images/org-admin/m365-org-sign-in-expired.png)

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

This lets people message a bot inside Teams. Messages go to the **Default Teams Agent** you choose, and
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
4. **Default Teams Agent:** the AgentZ bot that should answer.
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
Voice Agent**: it transcribes the caller live, predicts when they have finished speaking, replies in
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
   the caller ID is `8:orgid:<object-id>` or, from 26.1223.1, the bare `<object-id>`.

People reach the bot by calling the resource account's phone number. Calling the resource account by name from Teams doesn't reach it: Teams Phone extensibility takes phone calls only, and Microsoft lists incoming Teams calls as planned ([Teams Phone extensibility FAQ](https://learn.microsoft.com/en-us/azure/communication-services/concepts/interop/tpe/teams-phone-extensibility-faq)). For an experimental workaround, see 3.7.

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
     `8:orgid:<object-id>` (or the bare object ID) from 3.3
   - **Default Voice Agent**: the bot that answers calls
   - **Teams and phone calls go to**: **Caller's private chat** (the default) or **Agent's shared chat**,
     for Teams callers who are members. Callers who aren't members, and for now every call to a phone
     number, go to the bot's **External calls**, which only admins can see.
   - **Conference bridge numbers** and **Accept Teams meeting join prompts**: from 26.1223.1, for
     adding an agent to a Teams meeting by phone. See [4.9](#add-the-agent-to-a-teams-meeting-or-group-call-by-phone).
3. **Save**.

### 3.6 Test

| Do this                                                                         | Expect                                    |
| ------------------------------------------------------------------------------- | ----------------------------------------- |
| Call the number from a phone                                                    | The bot answers within two rings          |
| Say "Hi, what can you help me with?" and stop                                   | A spoken reply within about two seconds   |
| Pause mid-sentence ("I need a meeting on… Thursday")                            | The bot waits for the end of the sentence |
| While it talks, say "Stop, wait a second"                                       | It stops talking at once and listens      |
| Play music or talk quietly near the phone while it speaks                       | It keeps talking                          |
| Say "Goodbye"                                                                   | It says goodbye and hangs up              |
| In a bot chat, ask "Call me on Teams" (with your Teams user ID) or "Call +353…" | The call rings                            |
| Open the caller's private chat with the bot, or its **External calls**          | Each spoken turn is in the transcript     |

### 3.7 Call an agent by name in Teams (experimental)

From 26.1223.1, experimental and off by default. Teams Phone extensibility (3.3) takes phone calls only, so calling a resource account by name from Teams doesn't reach an agent. With this switch on, someone calls the calling bot by name in Teams, and the bot passes the unanswered call to the agent's own phone number, where the agent answers as it does any phone call. Callers reach the agent as outside callers.

Limits: Teams on desktop and the web only, not Teams mobile, and one-to-one calls only. Group calls and meetings are turned down. Only callers from your own Microsoft 365 organization are passed on, and at most 3 calls a minute from each caller.

Cost: "Each call is two paid phone calls: Microsoft bills the bot's number for an outbound call to the agent's number, and Azure Communication Services bills the agent's number for answering it." ([PSTN usage report](https://learn.microsoft.com/en-us/microsoftteams/teams-analytics-and-reports/pstn-usage-report)).

1. In Entra, give the Azure Bot's app (the organization's Teams app, or the agent's own) the Microsoft Graph **application** permission `Calls.Initiate.All`, and grant admin consent.
2. In the Azure portal, open the Azure Bot → **Channels → Microsoft Teams → Calling**. Turn calling on and set the webhook to the **Calling webhook for <agent>** shown in AgentZ (step 6).
3. Create a resource account for the calling bot, separate from the Teams Phone extensibility one in 3.3:

   ```powershell
   New-CsOnlineApplicationInstance -UserPrincipalName agentz-calls@yourcompany.com -ApplicationId <bot app id> -DisplayName "Ava"
   Sync-CsOnlineApplicationInstance -ObjectId (Get-CsOnlineApplicationInstance -Identity agentz-calls@yourcompany.com).ObjectId
   ```

   See Microsoft's [phone number setup](https://learn.microsoft.com/en-us/graph/cloud-communications-phone-number).
4. Give that resource account a **Teams Phone Resource Account** licence and a phone number (`Set-CsPhoneNumberAssignment`), plus a pay-as-you-go Calling Plan with Communications Credits, or Direct Routing ([resource accounts](https://learn.microsoft.com/en-us/training/modules/configure-auto-attendants-call-queues/5-configure-resource-accounts/)).
5. Give each agent its own phone number (4.9), preferably one from ACS. "Teams may not pass a call to a Teams Phone number in the same organization. A number from Azure Communication Services is more reliable."
6. In **Settings → Organization → Microsoft 365**, section 3, open **Call an agent by name in Teams** (**Experimental**). Read **Before you turn this on**, enter **The calling bot's phone numbers** ("Calls are never passed to these numbers, so a call can't loop back to the bot."), turn the switch on and choose **Save call redirect**.
7. "After turning this on, download the Teams app packages again and update the apps in the Teams admin center. Until then, Teams won't offer a call button for them."

**Where calls go** lists each calling bot (**Organization's Teams app** or **Agent's own Teams app**) and its target number, with a warning for **No phone number set** or a **Teams Phone number**. The section shows **Last call passed on** and **Last problem**. If Teams sends a call with a Microsoft Entra token, the call fails and **Last problem** says so.

![Call an agent by name in Teams, before turning it on](images/org-admin/m365-call-redirect.png)

**Test:** see [4.12](#call-an-agent-by-name-in-teams-experimental).

<a id="per-agent-accounts"></a>
<a id="set-up-an-agent-with-its-own-email-teams-calls-and-meetings"></a>

### 3.8 Recognize members who call by phone

From 26.1231.1, members can call an agent's phone number and be answered as themselves once they enter a PIN. In **Settings → Organization → Microsoft 365**, under **3. Microsoft Teams Voice Calls**, turn on **Recognize members who call by phone** and choose **Save**. It is off by default. See [Recognize callers with a PIN](org-admin-guide.md#recognize-callers-with-a-pin) in the Organization admin guide for how members set their number and PIN, and what callers hear.

## Set up an agent as a Microsoft 365 colleague

An agent can have its own Microsoft 365 user, so it works like a colleague: its own mail, calendar, files, Teams messages, phone number and meetings. Work through these steps in order. Each one ends with a test, and **Check setup** (4.4) shows in one place what the agent can do and what's missing.

### 4.1 Accounts and licences

1. In the [Microsoft 365 admin center](https://admin.microsoft.com), choose **Users → Active users → Add a user**, for example `ava@yourcompany.com`. Give it a licence that includes Exchange, OneDrive and Teams (Business Basic or higher). Email replies and meeting invites need the mailbox.
2. Give it access to the mailboxes, SharePoint sites and Teams it should use, and nothing else.
3. Sign in once as that user in a private browser window to set its password and MFA.
4. For the agent's own phone number (4.9), you also need another ACS number from part 3 (3.2) or another Teams resource account (3.3).
5. For meetings (4.11), the organization needs a Recall.ai account in **Settings → Organization → Services → Meetings**.

**Test:** the user can sign in to Outlook on the web and Teams.

### 4.2 The organization's account and the agent's own

The organization's service account from part 1 is shared. Each agent without its own account uses the organization's. An agent with its own account acts only as that account. Rules AgentZ enforces:

- Each Microsoft 365 account belongs to one agent only. An agent can't use the organization's service account as its own.
- An agent only ever acts as its own account or the organization's, never another agent's.
- Only organization owners and admins connect, change or disconnect an agent's account. Each change is written to the audit log. Disconnecting deletes the agent's stored tokens.
- Every Microsoft 365 tool result records which account it ran as (`actingAs`).
- The sign-in covers mail, calendar, files and Teams chats. Teams messages through the Teams app and the agent's calls use their own settings instead: the Teams app (Azure Bot) ID and password (4.7) and the ACS number or resource account (4.9), not the sign-in.

Why the app ID and secret still need a sign-in: the **Application (Client) ID** and **Client secret** from part 1 only tell Microsoft that it's AgentZ asking. The permissions in 1.3 are delegated, so AgentZ can act only as a user who has signed in through that app, and only within what that user can reach. Signing in as the agent's user gives AgentZ a token for that one mailbox and its files. Without the sign-in, the app ID and secret alone can't read any mailbox; that would need application permissions, which reach every mailbox in the tenant. No new Entra app or permission is needed for the agent: it signs in through the part 1 app, using the admin consent already granted.

### 4.3 Connect the agent's account

1. In AgentZ, open the agent, then its **Microsoft 365** section.
   The section appears only after Part 1 (**Tenant ID**, **Application (Client) ID** and **Client secret**) is
   saved and connected. Until then, owners and admins see a **Microsoft 365** card that says "Set up
   Microsoft 365 for your organization first", with **Open Microsoft 365 settings**. On Android, the
   same line appears under **Microsoft 365** in the agent's settings, with "Organization owners and
   admins set it up in Organization settings on the web."

   ![The agent's Microsoft 365 card before Part 1 is set up](images/org-admin/m365-agent-setup-card.png)

2. Choose **Connect its own account**, and sign in as the agent's user (not your own).
3. The section now shows **Uses its own account:** with the agent's address. **Test** confirms it. **Switch account** signs in as another user, and **Use the organization's** goes back to the organization's account.

![An agent's Microsoft 365 section with its own account, email replies and Teams messages](images/org-admin/m365-agent-section.png)

**Test:**

| Do this | Expect |
| --- | --- |
| Ask the agent "What's in my inbox?" | It reads the agent's own mailbox; the tool result names its account |
| Ask another agent the same | It reads the organization's service account mailbox |
| Connect the same user for a second agent | AgentZ refuses: the account already belongs to the first agent |
| **Use the organization's** in the agent's section | It goes back to the organization's account, Teams app and number |

### 4.4 Check setup

From 26.1223.1. In the agent's **Microsoft 365** section, choose **Check setup**. **Microsoft 365 for <agent>** lists one row for each thing the agent can do:

| Row | What its **Test** does |
| --- | --- |
| **Account sign-in** | Signs in to Microsoft 365 as the account the agent uses. |
| **Email** | Opens the inbox without reading or sending any mail. |
| **Calendar** | Opens the calendar without reading or changing any event. |
| **Teams messages through the app** | Signs in as the Teams app and checks Microsoft can reach this server. Sends no message. |
| **Teams messages to own account** | Checks the permission, the chat subscription and that Microsoft can reach this server. Sends no message. |
| **Files** | Lists one item in the account's files without opening it. |
| **Meetings** | Checks the agent can see its meeting invites. Joins no meeting. |
| **Phone number and calls** | Looks up the number with the calling service. Places no call and costs nothing. |

Each row shows **Ready**, **Needs setup**, **Off** or **Not tested**, one sentence saying what's missing, when it was last checked (**Checked …**), a **Test** button and a link to the setting that fixes it (**Agent setting**, **Organization setting** or **Meetings setting**). Rows only come from the server, so a server without a feature shows no row for it; with none at all, it shows **Nothing to set up**.

- **Ready** only comes from a real check. Changing a setting the row depends on, or reconnecting the account, puts it back to **Not tested**.
- Every test is read-only: nothing is sent, no meeting is joined and no call is placed.
- Only people who can change the agent's connections can open it, and each person can run 12 tests a minute per agent.
- Reasons are plain sentences, for example "The account has not allowed this. Sign in again and accept the permission.", "Microsoft cannot reach this server's notification address from the internet." or "No meeting account is set up for the organization." No tokens or Microsoft error text are shown.

![Check setup for an agent: Account sign-in, Email and Calendar are Ready](images/org-admin/m365-agent-setup-top.png)

![Check setup for an agent, further down, with Ready, Needs setup, Not tested and Off rows](images/org-admin/m365-agent-setup.png)

**Test:** choose **Test** on **Account sign-in**. It turns **Ready** with **Checked** and the time. Choose **Switch account** and sign in again: the row goes back to **Not tested**.

### 4.5 Email

From 26.1223.1. In the agent's **Microsoft 365** section, **Email replies** sets how the agent answers new mail to its own mailbox ("Answers new mail from members of this Project, in the same thread and within what they may do. Mail already in the inbox is never answered."):

- **Off** (the default): no replies.
- **Draft for approval**: the agent writes the reply and waits for a person to approve it.
- **Reply automatically**: the reply is sent without an approval.

The section shows "Email replies saved". Email replies work only for an agent connected to its own account (4.3), and need no new Microsoft 365 permissions.

**Mail from outside the organization** is a separate setting, **Draft for approval** by default, and is greyed out while **Email replies** is **Off**. It covers people outside the organization and senders Microsoft 365 couldn't verify ("Includes senders Microsoft 365 could not verify. They get answers from shared knowledge only, and their requests become Board tickets."). Outside mail that fails Microsoft's sender checks is skipped. Mail whose Reply-To differs from its sender is treated as outside mail and only drafted.

On Android, the same two settings are under **Microsoft 365** in the agent's settings, with the same choices. Only owners and admins can change them; others see them read-only.

#### Reply all, forward and attachments

From 26.1223.1, the agent can reply to the sender (the default), **reply all**, or **forward** to new recipients, and can attach files.

- Reply all keeps the thread, leaves out the agent's own address and duplicates, and never uses Bcc.
- Files come from the agent's computer or its own OneDrive or SharePoint. Files shared from another organization, folders, programs and files over the limits are refused.
- Limits: 10 files, 20 MB each, 25 MB in total, and 20 recipients.
- The agent reads attachments on incoming mail within the same limits. Programs are skipped before download.
- Before sending, AgentZ reads the draft back. If its To or Cc differ from what was chosen, or it has any Bcc, the draft is deleted and nothing is sent.

Who counts as inside: only active members of the organization who aren't guests. If any recipient is outside, the **Mail from outside the organization** setting applies. On top of that:

- A forward or a file to anyone outside always asks.
- When outside mail is involved (the mail being answered, its thread, or an outside chat), every forward and every file asks, even when all recipients are members and even on **Reply automatically**.
- A plain-text reply follows the settings above.

The approval lists every recipient and attachment and says why it asks. If the recipients or files change after it's approved, the send is refused and needs a new approval.

#### Where drafts wait

A draft reply to an outside sender waits in the agent's **External messages**. From 26.1223.1 it also shows under **Needs you** on Home, on web and Android, for the admin who keeps that chat, who can approve or deny it there. A draft expires after 72 hours if nobody approves it ("The reply draft expired before anyone approved it, so nothing was sent.").

![An email reply approval for Reply all with an attachment](images/org-admin/email-reply-approval.png)

#### How it works

- The agent checks for new mail every 2 minutes, so answers come within a few minutes. It looks back no further than when you turned replies on, and at most 7 days.
- Members of the agent's project get answers within what that member may do. Guests count as outside senders.
- Bulk mail, auto-replies, bounces and mail from agents are skipped. Replies are capped: 3 a day per thread, 5 an hour and 20 a day per sender, and 60 an hour per agent.
- While answering an email, the agent can't fetch web pages.
- The record of each mail the agent picks up is encrypted and deleted 30 days after it's finished, or when the agent's account is disconnected or switched. The audit log shows only masked addresses.

**Test:**

| Do this | Expect |
| --- | --- |
| Open the agent's **Microsoft 365** section | **Email replies** shows **Off**; **Mail from outside the organization** is greyed out |
| Set **Draft for approval**, then email the agent from a member's mailbox | Within a few minutes an approval shows the reply and its recipient; approve it and the reply arrives in the same thread |
| Set **Reply automatically** and email again | The reply comes without an approval |
| Email from an outside address and ask it to do something | A draft waits for approval under **Needs you**, answers only from shareable knowledge, and a Board ticket is created |
| Email with a colleague in Cc and ask the agent to reply to everyone | The reply goes to you and the colleague, in the same thread |
| Ask it to forward the mail with a file to an outside address | It asks every time, listing the recipient and the file |
| Set **Off** | New mail isn't answered |

### 4.6 Teams messages to the agent's own account

From 26.1223.1. People can message the agent's own Teams account directly, as they would a colleague. In the agent's **Microsoft 365** section, turn on **Answer Teams messages to its own account**. It's off by default, only owners and admins can change it, and it needs the agent's own account (4.3) and a server reachable from the internet over https. Microsoft doesn't charge for it.

- In a 1:1 chat with the agent's account, every message is answered. In a group chat, only when someone @mentions or names it.
- Chats only: not channels, and not meeting chats.
- Members are helped as themselves. A group chat of members shares one conversation with the agent.
- Whenever anyone outside the organization is in the chat, every reply waits for a person to approve it, whoever asked. The draft waits in the agent's **External messages** and under **Needs you**, and expires after 72 hours.
- Messages from before it's turned on, and messages older than 30 minutes, are never answered.
- If the AgentZ Teams app is @mentioned in the same message, the app answers and the account stays quiet.
- Caps: 20 replies an hour per chat, 20 an hour per sender and 60 an hour per agent.
- Turning it off, or disconnecting the account, cancels replies still waiting.

The section warns when "This server isn't reachable from the internet, so Teams can't deliver messages to it." After a restart, the agent checks for messages it missed in the last 30 minutes. If that check fails, it answers none of them and shows "Missed Teams messages couldn't be checked after a restart, so none of them were answered. New messages are still answered."

This setting isn't on Android yet; change it on the web.

**Test:**

| Do this | Expect |
| --- | --- |
| A member messages the agent's account in Teams | The agent replies in the chat within about a minute |
| In a group chat of members, @mention the agent | It replies once |
| In the same chat, write without naming it | No reply |
| Someone from outside messages the agent's account | Nothing is posted; a draft waits for approval. Approve it and it's posted once |

### 4.7 Teams app

1. Create an Azure Bot for the agent as in 2.1, for example `agentz-ava`, with its own app
   registration and secret.
2. **Messaging endpoint:** copy **Messaging endpoint for its Azure Bot** from the agent's Microsoft
   365 section. It ends in `/agents/<agent-id>`.
3. Turn on the Microsoft Teams channel, as in 2.1.
4. In the agent's section, open **Own Teams app and phone number**, enter the **Teams app (Azure
   Bot) ID** and **Teams app password**, and **Save**.
5. **Teams app manifest** downloads a manifest with the agent's name. Publish it as in 2.2.

People then find the agent in Teams by its own name, and its messages go to that agent only. The Teams app still answers people outside the organization by itself, but only from knowledge marked shareable.

**Test:** message the agent's Teams app. That agent replies, not the **Default Teams Agent**.

### 4.8 Files in SharePoint and OneDrive

From 26.1223.1, the agent works on files in SharePoint and its OneDrive the way a colleague would. No new permissions are needed.

- **Excel:** the agent edits workbooks live, alongside anyone else editing. When it prepares a change to a range, it reads the target cells, and reads them again just before writing; the change is refused only if those cells changed in between. Rows added to a table go through regardless. It can list sheets and tables, read a range (up to 5,000 cells at a time), write a range (the values must have exactly the range's shape) and add rows to a table.
- **Word and PowerPoint:** the agent reads the text and comments, and makes exact text replacements. Each edit is saved as a new version of the same file, with the same link and version history. Formatting, images, comments and headers stay as they are. It doesn't type alongside others: if someone has the file locked or is editing it, the edit is refused and nothing is written. Text that changes formatting partway through is refused rather than changed.
- **Not supported:** creating new Office files, and adding comments.
- **Manage:** create folders, rename, move within one library, copy, list and restore versions, and delete. Delete goes to the recycle bin and always asks.
- **Share:** list who has access (link addresses are never shown), invite people and create view or edit links. Anonymous links, and invites to anyone outside the organization, always ask. A copy or move to a place more people can see, such as another drive or a folder with a sharing link or guests, always asks.
- Text uploads never replace an Office file, and never replace any existing file unless asked.

**Test:** on a copy of a workbook, ask the agent to update two cells while you have the workbook open in Excel for the web. The cells change in place. Then see 4.12 for the full file test.

### 4.9 Calls

1. Get another number on the ACS resource from part 3 (3.2), or another Teams resource account (3.3).
2. In the agent's section, enter it under **Phone number or resource account**, and **Save**:
   - a phone number in E.164 form, for example `+353 1 555 0100` (spaces and punctuation are ignored), or
   - a Teams resource account's Entra object ID, as `8:orgid:<object-id>` or, from 26.1223.1, the bare `<object-id>`.

No Azure change is needed: the Event Grid subscription from 3.4 already sends every incoming call to
AgentZ, which hands calls to this number to the agent. Calls the agent places show this number. If two agents in the organization claim the same number or account, or none does, the **Default Voice Agent** answers.

People reach the agent by calling its phone number. Calling a resource account by name from Teams doesn't reach the agent: Teams Phone extensibility takes phone calls only, and Microsoft lists incoming Teams calls as planned ([Teams Phone extensibility FAQ](https://learn.microsoft.com/en-us/azure/communication-services/concepts/interop/tpe/teams-phone-extensibility-faq)). To try calling by name anyway, see the experimental redirect in [3.7](#37-call-an-agent-by-name-in-teams-experimental).

#### Add the agent to a Teams meeting or group call by phone

From 26.1223.1, a Teams meeting or group call can add the agent by dialling its number. The agent then follows meeting rules: it replies only when named, gives public answers only, writes its transcript to **External calls**, doesn't greet, and leaves when the call ends or after 10 minutes with no voice.

The agent knows it's in a meeting in one of two ways, both set in **Settings → Organization → Microsoft 365**, section **3. Microsoft Teams Voice Calls (Azure Communication Services)**:

1. **Conference bridge numbers**: enter your organization's numbers from **Teams admin center → Meetings → Conference bridges**, separated by commas. A call from one of these numbers is treated as a meeting from the start.
2. **Accept Teams meeting join prompts** (off by default): when a meeting rings the agent and Teams asks to press 1 to join, the agent presses 1 once and follows meeting rules. It listens for the prompt only in the first 45 seconds, and only English prompts are recognised. Turn it on only after testing it with a real meeting.

Any other call is an ordinary call: with the list empty and the switch off, calls behave as before.

![Conference bridge numbers and Accept Teams meeting join prompts](images/org-admin/m365-voice-bridges.png)

**Test:**

| Do this | Expect |
| --- | --- |
| Call the agent's number | That agent answers, not the **Default Voice Agent** |
| Ask the agent to call your mobile | The call shows the agent's number |
| In a Teams meeting, add the agent's phone number to the call | It joins without a greeting and answers only when named |

### 4.10 Meeting invites

With its own mailbox, the agent accepts Teams meeting invites from members of its project within about 5 minutes. Invites from outside the organization follow the organization's rule under **Settings → Organization → Services → Meetings** (**Decline** by default). See [Meeting invites](org-admin-guide.md#meeting-invites).

#### Join when added to a Teams meeting

From 26.1223.1. On the **Meetings** page under **Services**, under the rule for outside invites, **Join Teams meetings when added** lets a member add the agent to a Teams meeting by name, as they would a colleague. It's off by default and set per organization.

- It needs the agent's own Microsoft 365 account, Recall set up for meetings (4.11), and a server reachable from the internet over https.
- Only people in the same Microsoft 365 organization count as members. Someone outside follows the outside-invite rule, and the agent joins only when the meeting is shown to be running; **Ask an admin** counts as declining here.
- It works for a meeting that's running, one whose call starts within 24 hours, and meetings started with **Meet now**.
- It doesn't work for a plain Teams group call with no meeting, which has no join link. Dial the agent's number instead (4.9).
- One add is one meeting: the call running then, or the first one within 24 hours. Later meetings need a new add or a calendar invite.
- The agent doesn't answer the ring. It joins through Recall once the meeting's call is live.
- Microsoft doesn't charge for this ([metered API list](https://learn.microsoft.com/en-us/graph/metered-api-list)). Recall and live voice cost as usual (4.11).

The page lists each agent's status: **Listening**, **Starting**, **Off**, or **Not listening** with the reason, for example "Not listening: no Microsoft 365 account of its own", "Not listening: meetings are off or Recall isn't set up" or "Not listening: this server isn't reachable from the internet". **Microsoft refused this: payment or limit** means Microsoft turned down the agent's chat subscription, for a licence, billing or limit reason. Admins are alerted once, and the agent stops listening until the switch is saved again.

![Join Teams meetings when added, under Joining](images/org-admin/meeting-invites-teams-added.png)

**Test:** from a member's Outlook, invite the agent's address to a Teams meeting. Within about 5 minutes the invite shows as accepted, and the meeting is listed under **Invited meetings** in the agent's **Meetings**.

### 4.11 Meetings

The agent joins Zoom, Google Meet and Teams meetings through the organization's own Recall.ai account. Recordings and transcripts are billed to that account.

#### Connect the organization's Recall account

From 26.1223.1. An owner or admin sets this up in **Settings → Organization → Services → Meetings**:

1. In Recall, create an API key in the region you'll use.
2. Under **Recall account**, choose the **Region**: **US East (us-east-1)**, **US West (us-west-2)** or **EU (eu-central-1)**. Choose EU to keep meeting data in the EU. The **Approximate cost** shown is an estimate from Recall's public prices and is the same for every region; check [Recall.ai pricing](https://www.recall.ai/pricing) for current rates.
3. Paste the **API key**.
4. Under **Recall webhook**, copy the **Webhook address**. In Recall, add a webhook endpoint with this address and the **Events to select**: `bot.*`, `recording.done`, `recording.failed`, `transcript.done` and `transcript.failed`. Only this organization's secret is accepted at this address.
5. Paste the endpoint's **Webhook signing secret** (`whsec_…`).
6. Choose **Test connection**. "Recall accepted the key in this region." means it works; no bot is created. Then **Save**. The account shows "Saved for eu-central-1, key ending …".

Two switches sit at the top of the page:

- **Meetings**: "When off, no agent in this organization can join a meeting."
- **Live voice in meetings**: "Agents answer out loud in meetings, with your organization's live voice connection under Voice calls. When off, they only listen and take notes." It can be turned on only once a Recall account is saved.

**Approximate cost** shows estimates as of December 2026, billed by Recall and xAI, not by AgentZ: about $0.75 for each hour an agent is in a meeting ($0.50 to record, $0.10 for a 4-core bot and $0.15 to transcribe), plus about $4.80 an hour for each agent on live voice.

To change the key, choose **Replace**. "Meetings already running keep the key they started with; new meetings use the new one." To remove it, choose **Remove the Recall account**: "Agents in a meeting leave within about 5 minutes; their transcripts are still saved. The removed key is erased once they finish." Without an account, agents can't join meetings, unless the server has its own (below).

Good to know:

- An organization with its own Recall account doesn't use the server's calendar connection: the calendar option in an agent's **Meetings** dialog isn't shown. Invites to the agent's own mailbox still work.
- The key and secret are stored encrypted with the server's `ENCRYPTION_KEY`. If a Super Admin changes `ENCRYPTION_KEY`, saved keys stop working; save them again.
- A chat's **Meetings** dialog says "Meetings aren't set up for this organization yet. An owner or admin adds a Recall account in Settings, Organization, Meetings." until there's an account.

Server-wide fallback: a Super Admin can set a server Recall account in `/srv/agentz/.env` for organizations that haven't added their own. See the [Super Admin guide](super-admin-guide.md#meetings-on-the-server).

![Settings → Organization → Services → Meetings: Joining and In the meeting](images/org-admin/org-meetings-settings.png)

![The Recall webhook address, events and approximate cost](images/org-admin/org-meetings-webhook.png)

#### Ask the agent to join a meeting

From 26.1223.1, there are three ways besides an invite:

1. **Send it the link.** A member sends the agent a meeting link, in AgentZ or in a Teams chat, and asks it to join. Only full members of the project and organization can ask, and the link must be in their own message: the agent never joins a link it read in a page, file, email or tool result. Routines, email and outside messages can't make it join.
2. **A late invite.** An invite to a meeting that's already running, or starts within 10 minutes, is picked up in about a minute. This needs the agent's own Microsoft 365 account.
3. **Add it in Teams** (4.10).

A meeting the agent joined and left, or was removed from, isn't rejoined for 2 hours. A join that failed can be asked for again. The organization's daily meeting limit and Usage apply as for invites, and only one copy of the agent joins each meeting.

#### In the meeting

- The agent must be admitted from the lobby within 3 minutes, or it leaves.
- It doesn't speak when it joins. It posts one short note in the meeting chat: "Hi, I'm" and its name, "Say my name if you need me. AgentZ is capturing audio to create a meeting transcript." With live voice on, the note adds "It also processes speech in real time with AI services and may reply aloud when addressed by name."
- It leaves about 15 seconds after everyone else leaves, or after 3 minutes if nobody joins.
- It answers only when it's named, or for a follow-up shortly after its reply. In meetings it gives answers only: it has no tools and doesn't write to chats, threads or memory. Several agents take turns.

#### Live voice in meetings

From 26.1223.1. When **Live voice in meetings** is on, an agent whose call mode is **Live** (or the organization's **Default call mode** under **Settings → Organization → Services → Voice calls**) answers aloud with the same live voice it uses on calls, through a live voice (xAI Grok) connection. Agents on **Standard** answer as before.

- It still speaks only when named and holds the floor, and agents don't talk over or trigger each other.
- If live voice fails mid-meeting, the agent switches to **Standard**, which speaks through the organization's voice service such as ElevenLabs, and answers the last question if it was still unanswered.
- The live session closes when the meeting ends, the agent is removed or the connection drops.
- Live minutes in meetings count in **Settings → Usage**, with a line such as "Includes 12 min in meetings." under the live minutes total.

Cost: the live session stays open for the whole time the agent is in the meeting, and is billed per minute even when nobody speaks to it. As an estimate at December 2026 list prices, that's about $5.55 an hour per agent: $4.80 for xAI speech to speech ([xAI pricing](https://docs.x.ai/developers/pricing), $0.08 a minute), plus $0.50 for the Recall.ai bot, $0.10 for the 4-core bot it needs to speak and $0.15 for transcription ([Recall.ai pricing](https://www.recall.ai/pricing)). Check both pages for current prices.

**Test:**

| Do this | Expect |
| --- | --- |
| Invite the agent to a Teams meeting and admit it from the lobby | It joins without speaking and posts one short note in the meeting chat |
| Name it and ask a question | It answers aloud (with live voice if it's on **Live**) |
| Talk without naming it | It stays quiet |
| Send the agent a meeting link in its chat and ask it to join | It joins within about a minute |
| Leave the meeting | The agent leaves about 15 seconds later; live minutes show "Includes … min in meetings." |

### 4.12 Test with real Microsoft 365 services

None of the 26.1223.1 Microsoft 365, Teams, calling or Recall features have been tested against real services yet. Before relying on them, run these tests on a test tenant or with test users, using copies of files only. After each step, check the agent's activity and chats.

#### Teams messages to the agent's own account

First connect the agent's own account, turn on **Answer Teams messages to its own account**, and use a server reachable from the internet.

1. 1:1: a member messages the agent's account. The agent replies within about a minute, in that member's private chat with the agent.
2. Group chat, mentioned: in a group chat of the agent and members only, @mention the agent. It replies once.
3. Group chat, not mentioned: send a message that neither mentions nor names the agent. No reply.
4. Outside sender: someone from another organization, or a guest, messages the agent's account. Nothing is posted; a draft waits for approval in the agent's **External messages**. Approve it, and the reply is posted once.
5. App also mentioned: in a group chat with the AgentZ Teams app, @mention both the agent's account and the app. Only the app answers.
6. Restart (optional): stop the server, send a 1:1 message, and start it again within 30 minutes. The message is answered once, or the agent's settings show the catch-up warning and nothing is answered.

#### Files

Make a test folder in a SharePoint library and in the agent's OneDrive. Copy in a Word file with comments, tracked changes, a header and an image; a PowerPoint deck with comments; and an Excel workbook with a table.

1. Excel: list the sheets, read A1:D10, update B2:C2 and add a row to the table, with the workbook open in Excel for the web in a second tab.
2. Word: replace a short phrase in one style. Then try a phrase that's half bold: it's refused. Styles, images, comments and the header are unchanged, and version history shows one new version on the same link.
3. PowerPoint: replace a phrase on one slide, then list the comments.
4. Conflict: open the Word copy in desktop Word, type without saving, and ask for a replace. The agent says someone is editing it, and nothing is written.
5. Upload safety: ask it to upload text to the .docx name (refused), and over an existing .md file without saying to overwrite (refused).
6. Manage: create a folder, rename, copy and move. A copy into a folder shared with a guest or by link asks every time. List versions, restore the previous one, and delete: delete asks, and the file is in the recycle bin.
7. Sharing: list permissions (no link addresses shown). Invite a colleague (normal approval), then an outside address and an anonymous link (both ask every time).

#### Email

1. Set **Email replies** to **Draft for approval** and email the agent from a member's mailbox, with a colleague in Cc. Ask it to reply to everyone with a file from its OneDrive. The approval lists both recipients and the file; after approval, the reply arrives in the same thread with the attachment.
2. Ask it to forward that mail to an outside address. It asks, and says why.
3. Email it from an outside address with an attachment. A draft waits under **Needs you** for the admin who keeps its **External messages**.

#### Calls

Check the menu names in your Teams version; they can differ from the steps below.

1. Call the agent's number from a phone. That agent answers.
2. Put a Teams resource account's bare object ID in the agent's **Phone number or resource account**, and call that account's phone number. That agent answers.
3. Add your conference bridge numbers. In a Teams meeting, add the agent's number. It joins without a greeting, stays quiet until named, and its transcript is in **External calls**.
4. Turn on **Accept Teams meeting join prompts**, remove the bridge numbers, and add the agent from a meeting again. It presses 1, joins and follows meeting rules.
5. In a meeting where nobody speaks for 10 minutes, the agent hangs up.

#### Meetings

1. Save the organization's Recall account and choose **Test connection**. Create a webhook in Recall with the address and events shown.
2. Send the agent a Teams meeting link in its chat and ask it to join. It joins within about a minute. Ask from a guest account: it's refused.
3. Invite the agent to a meeting that started 5 minutes ago. It joins within about a minute.
4. Remove the agent from the meeting and ask it to join again. It refuses for 2 hours.

#### Join when added in Teams

1. Turn on **Join Teams meetings when added**. Each agent with its own account shows **Listening** within a few minutes.
2. Start a Teams meeting, open its chat, and add the agent's account. It joins once the call is live.
3. Add it to a meeting that starts within the next hour, before it starts. It joins when the call starts.
4. Start a meeting with **Meet now** and add the agent. It joins.
5. Add the agent to a plain group call with no meeting. Nothing happens.
6. Have someone from another organization add it. It follows the outside-invite rule.
7. Turn the switch off. The status shows **Off**.

#### Call an agent by name in Teams (experimental)

See 3.7 for setup. Then:

1. With the switch off, call the calling bot: nothing is passed on and no status changes.
2. Turn it on and call the calling bot's resource account by name from Teams on desktop: the agent answers on its own number and **Last call passed on** updates.
3. Call the calling bot by its app name: the same.
4. Call an agent with its own Teams app and an ACS number: that agent answers.
5. Choose a Teams Phone number as a target: see the warning, then note whether the call connects.
6. Clear an agent's number and call: the call is turned down, and **Last problem** says the agent has no phone number set.
7. Call 4 times within a minute: the 4th is turned down.
8. Invite the calling bot to a group call: it's turned down.
9. Call from a guest or another organization's account: it's turned down.
10. Turn the switch off: after updating the Teams app package, calls are no longer passed on.

## Troubleshooting

| Symptom                                                                 | Likely cause and fix                                                                                                                                                                      |
| ----------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Connect Microsoft 365** returns _redirect URI mismatch_               | The app's redirect URI differs from the one in step 0. Copy it again, including `https://` and no trailing slash. With a custom domain, the redirect URI uses that hostname.              |
| _Microsoft 365 Entra ID Client ID and Client Secret are not configured_ | Part 1.4 step 3 was not saved, or the secret was the Secret ID instead of its Value.                                                                                                      |
| A bot tool fails with _403 Forbidden_                                   | A permission is missing or not consented. Recheck the table in 1.3, grant admin consent, then **Connect Microsoft 365** again.                                                            |
| Tools stop working on a date                                            | The client secret expired. Create a new one (1.2) and save it in AgentZ.                                                                                                                  |
| Teams messages get no reply                                             | The messaging endpoint is wrong, the Teams channel is not enabled on the Azure Bot, the app password is not the app's secret Value, or no **Default Teams Agent** is set.                       |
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
