<img src="images/agentz-icon.png" alt="AgentZ" width="64" height="64">

# Member guide

## Purpose

This guide shows how to use AgentZ day to day: sign in, install the Windows and Android apps, chat with agents, answer their questions and approvals, keep track of what needs you on Home and in the command menu, follow an agent's activity, see who is working in the Office, pop out a view into its own window, work with files and Pages, workstreams and the Board, share files with public links, present slides, and let agents use your computer. It matches the latest version of AgentZ, 27.101.1 (server, Windows and Android).

## Who it's for

Members of an organization on an AgentZ server. Admins also need the [Organization admin guide](org-admin-guide.md).

## Prerequisites

- Your organization's AgentZ web address, for example `https://platform.agentz.network`.
- An invitation from an admin, or a work email on a domain your organization signs in with through Microsoft or Google.

## Sign in

1. Open your organization's AgentZ address in a browser.
2. Enter your work **Email** and choose **Continue**.
3. If your organization uses Microsoft or Google sign-in, AgentZ sends you to that sign-in page. Sign in there as usual. Otherwise enter your **Password**.
4. If you were invited by email, choose the **Join** button (it shows your organization's name) in the invitation email first.

![Sign in to AgentZ with Email, Password and Forgot password?](images/member/sign-in.png)

If your organization approves new people first, you see "Your access is waiting for approval by your organization's admin." and "You can sign in once an admin allows you. If it's taking a while, ask them." Sign in again once an admin has allowed you.

![Sign-in waiting for approval](images/member/sign-in-waiting.png)

After you accept an invite, the **Join** page can show the same notice with "You join as soon as an admin allows you. There is nothing else to do here." Choose **Open AgentZ**; you join on your own once you are allowed.

![Join page waiting for approval](images/member/invite-waiting.png)

On first sign-in you land in your organization's project for new people, or the project your group belongs to.

If your organization has its own address (for example `https://ai.contoso.com`), use that one. Once it is live, Microsoft and Google sign-in work only there: if you enter your email on the server's main address, AgentZ takes you to your organization's address with your email filled in. Passwords and passkeys still work on the main address. Its sign-in page reads **Sign in to** your organization's name and opens Microsoft or Google sign-in straight away, or offers **Continue with Microsoft**, **Continue with Google** and **Continue with email**. Signing in there doesn't sign you in on the server's main address.

When Microsoft sign-in opens without your email, for example when your organization's address opens Microsoft sign-in straight away, Microsoft asks which account to use. Choose your work account, not a personal or guest one.

### Forgot your password

1. On the sign-in page, choose **Forgot password?** under **Password**.
2. On **Reset your password**, check your **Email** and choose **Send reset link**. The page shows **Check your email**.
3. Open the email "Reset your AgentZ password" and choose **Reset password**.
4. On **Choose a new password**, enter **New password** and **Confirm password**, and choose **Reset password**. Once you see **Password updated**, choose **Sign in**.

![Reset your password with Send reset link](images/member/forgot-password.png)

**Forgot password?** shows only when the platform has email set up. If you sign in with Microsoft or Google, reset your password there instead.

### Sign-in limits

From 26.1224.1, wrong passwords and email codes are limited, so nobody can keep guessing:

- After 5 wrong tries from one place, you wait 30 seconds, then longer after each further miss, up to 15 minutes. After 50 wrong tries from anywhere, the account waits 1 to 15 minutes.
- The message says how long, for example "Too many attempts. Try again in 30 seconds."
- Signing in successfully or resetting your password clears the count. Passkeys, Microsoft and Google sign-in and password resets aren't counted.
- About 200 people behind one office internet address can sign in at the same time.

If sign-in with Microsoft fails, the sign-in page says why:

- "Your Microsoft account isn't allowed for this organization. Sign in with your work account, or ask your admin.": sign in again with your work account. If that's what you used, ask your admin.
- "Sign-in with Microsoft isn't set up correctly. Ask your admin to run Test sign-in.": tell your admin.
- "That sign-in expired. Start again.": start signing in again.

![Sign-in on an organization's own domain](images/member/org-domain-sign-in.png)

## Install the Windows and Android apps

Your admin shares download links, usually `https://<your address>/downloads/AgentZ-Setup.exe` (Windows) and `https://<your address>/downloads/agentz.apk` (Android).

Both apps ask where to sign in the first time they open, and remember your choice:

- **AgentZ platform**: your organization uses AgentZ at `platform.agentz.network`.
- **Your own server**: your organization runs its own server. Enter its address (its own domain, if it has one).

### Windows

1. Download and run **AgentZ-Setup.exe**.
2. On **Welcome to AgentZ** ("Choose where to sign in."), choose **AgentZ platform** or **Your own server**. Nothing is chosen for you.
3. For **Your own server**, enter the address in **Server address** and choose **Check connection**.
4. Choose **Continue** and sign in as on the web. If you entered the main address and your organization's own domain is live, the app adds that domain as a saved server and signs in there.

![Welcome to AgentZ on Windows, with Your own server chosen and Server address showing](images/member/windows-welcome.png)

Picked the wrong one? Choose **Change server** under the sign-in page, or **Change AgentZ Server…** in the app menu (Ctrl+Shift+K). Once you've used more than one server, the menu shows **Switch Server**, with each server and **Add Server…**.

### Android

1. Download **agentz.apk** on your phone and open it. Allow installing from this source if Android asks.
2. On **Welcome to AgentZ**, choose **AgentZ platform** or **Your own server**, enter the address for your own server, and tap **Continue**. An app that already has a server keeps it and skips this screen.
3. Sign in as on the web. If your organization's own domain is live, Microsoft or Google sign-in opens on that domain, even if you entered the main address; the app stays on the address you entered.

Picked the wrong one? Tap **Use your own server** on the sign-in screen and enter your organization's address.

The bar at the bottom of the Android app has **Home**, **Chats**, **Artifacts**, **Board** and **More**. The badge on **Home** counts what needs you. Your agents are rows in **Chats**. **More** holds your profile, **Workstreams**, **Board**, **Integrations**, **Skills**, **Artifacts** and Pages shared with you, then settings such as **General** and **Models**, **Computers**, **This phone** and the organization switcher.

The Android **Board** tab has the same filters, ticket types and batch archive as the web; see [The Board on Android](#the-board-on-android).

Both apps update themselves. The app may show your organization's own name and icon.

From 26.1223.1, on Android:

- While an agent is working in a chat, **Stop** appears next to the message box. Tap it to stop the agent.
- When you sign out, sign out of all accounts or delete your account, the app deletes your unsent drafts, half-answered question cards and cached files from the phone. Switching account, server or organization keeps them.

## Chat with agents

Your agents are listed in the sidebar as rows: **Pinned** at the top, then your sections, then **Chats**. Once you have sections of your own, or the project has departments, the project's name heads them, with the departments, your sections and **Chats** indented under it. Each row shows the agent's avatar, a presence dot, its name, a one-line status and a time.

- **Presence dot**: green while it is working, amber when it needs you, red on an error, and no dot when it is idle.
- **Status line**: what it is doing, for example **Reading…**, **Writing…**, **Thinking…**, **Using the computer…**, **Waiting in line…** or **Starting…**. When it needs you, the line shows its question or **Needs your answer**; on an error, **Error**. Otherwise it shows the last message. If the agent has a title, for example "Sales Manager", the title takes that line and the last message shows when you point to the row. On a tablet-sized window or larger, the chat header also shows the title under the agent's name; on a phone-sized window it shows the name only.

  ![The chat header with the agent's title under its name](images/member/chat-header-title.png)

- The compact density keeps the status and time. In the folded mini sidebar you see only the amber dot, and a blue dot at the top right for unread messages.

The rail on the far left has labelled icons: **Home**, **Chats**, **Streams** (Workstreams) and **Board**. Home's amber badge counts the chats waiting on you (up to 99+). On Android the inbox uses the same rows, in one list called **Chats**.

![Sidebar rows with presence](images/member/sidebar-rows.png)

1. Choose an agent in the sidebar.
2. Type in the message box and press Enter. Attach files with **+**. Use the microphone to dictate, or the phone and camera icons at the top to call.
3. At the top of the chat, choose **Shared** or **Private**:
   - **Shared**: everyone in the project sees the chat.
   - **Private**: only you see it. If you leave the project, private chats are kept for you for 30 days.
4. Right-click an agent for **Mark as Unread**, **Snooze**, **Export chat** and **Delete all my private chats with** and the agent's name. Only organization owners, admins and Super Admins can clear an agent's shared chat or a group chat (see [Delete your messages](#delete-your-messages)).

Under the agent's latest reply you may see up to three suggested replies as chips, for example **Draft notice to Northwind**. Choose one to send it as your message. On a touch screen, the message actions (reactions, reply and more) show under the latest reply only; tap another message to show its actions.

Tables in replies have a toolbar showing, for example, **Table · 4 rows**. Use the copy button (**Copy rows**) to copy the rows as tab-separated text, **CSV** to download them, or **Expand** to open it in the canvas beside the chat. Choose a column header to sort by it. On a phone, a wide table shows **Scroll for 3 more columns** at its edge. Diagrams appear in the chat.

On Android, tables have the same toolbar (**Table**, the row count, **CSV** and **Expand**); tap a column header to sort, shown by ↑ or ↓. In an agent's own chat, your messages take that agent's colour.

If an agent can't do something in a **Shared** chat, for example read your inbox, its reply has **Switch to Private**. Choose it to open your private chat with that agent, with your request ready to send in the message box.

![A table card and Switch to Private on Android](images/member/android-table-switch-private.png)

![A table reply with suggested replies under it](images/member/table-follow-ups.png)

### When a reply comes from a fallback model

If an agent's main model is unavailable, a backup model may answer. That reply shows "Answered by fallback:" and the model's name, for example "Answered by fallback: Claude Sonnet 5". Other replies show nothing extra. Hover over the label to see why, for example "Grok 4.3 was unavailable", "Grok 4.3 was unavailable; trying it again after" a time, or "Grok 4.3 couldn't take this request".

Many organizations don't show agent models to members (**Show agent models to members** is off by default). Then:

- the label says only **Fallback reply**. Hover over it to see the reason, "The main model was unavailable" or "The main model couldn't take this request". On Android, the reason shows under the label;
- on the web, your agent panel never has a **Settings** section, so no model appears there; on Android, **Chat settings** has no **Model** section;
- **Settings → Models** doesn't name the Project's default model, unless it runs on your own key.

This doesn't apply to agents you set up in your own Personal project.

![A member's view of a shared agent: Fallback reply under the reply, and the agent panel with no Settings section](images/member/member-fallback-reply-panel.png)

![Fallback reply, with the tooltip The main model was unavailable](images/member/member-fallback-reply-tooltip.png)

![A member's agent panel: profile, Computer, Routines and Activity, with no Settings](images/member/member-agent-panel.png)

![Answered by fallback: Claude Sonnet 5, with the reason in a tooltip](images/member/reply-fallback-badge-tooltip.png)

The Android app shows the same label under the reply. Where your organization shows models, an agent's **Chat settings**, under **Advanced**, shows **Fallback models** read-only, for example "Organization default (Claude Sonnet 4.5)". Where it doesn't, **Chat settings** has no **Model** section. Where you can change an agent's model, such as in your Personal project, the Android **Model** and **Fallback models** pickers list every model your organization's key can use, after **Organization default**, with search and **Enter model ID**.

![Answered by fallback under a reply on Android](images/member/android-fallback-reply.png)

![Fallback reply and The main model was unavailable under a reply on Android, when models aren't shown to members](images/member/android-fallback-reply-hidden.png)

![Fallback models under Model in Chat settings on Android](images/member/android-fallback-models.png)

![Chat settings on Android as a member, with no Model section](images/member/android-member-agent-settings.png)

### Call an agent

1. In the agent's chat, choose the phone icon at the top. On Android, tap the phone icon in the chat header.
2. **Call** and the agent's name asks "Choose where the call is saved.": **Private call** ("Saved in your private chat with" the agent) or **Shared call** ("Saved in" the agent's shared chat). It starts on the kind of chat you are in; change it if you want.
3. Choose **Call**, or **Cancel**.
4. During the call, the call window shows a lock and **Private call**, or a people icon and **Shared call**. If you move away from the call, the bar at the top shows the same label with **Return to call with** and the agent's name.

On Android, the phone icon opens **Call** and the agent's name with **Private call** and **Shared call**; the one for the chat you are in is checked. Tap one to start the call. The call bar shows the agent's name with **Private call** or **Shared call** under it, and the saved call in the chat has the same label.

![Call Chief: Private call or Shared call](images/member/call-audience-prompt.png)

![The call window showing Private call](images/member/call-private-banner.png)

![The bar at the top during a private call, with Return to call with Chief](images/member/call-private-return-bar.png)

![Call Researcher on Android: Private call or Shared call](images/member/android-call-prompt.png)

![A private call on Android: the call bar and the saved call in the private chat](images/member/android-private-call-card.png)

A private call's transcript goes only to your private chat with the agent; it is never written to the shared chat. A shared call's transcript goes to the agent's shared chat. The saved call in the chat carries the same **Private call** or **Shared call** label.

From 26.1218.5, when you message an agent 1:1 in Teams, the message goes to your private chat with it and the agent works with your access. In a Teams group chat or channel where everyone is a member of the agent's project, it works with your access when you write, and keeps the conversation in your own private chat titled "Teams:" and the chat's name. If anyone else is in it, such as a guest or someone from another organization, it gives answers only, from knowledge your organization shares with external people, even to members.

When you call an agent from Teams and AgentZ recognizes you as a member, the call goes to your private chat with that agent, unless your organization sends these calls to the agent's shared chat. Calls to an agent's phone number go to its **External calls**, which only admins can see, unless you enter your phone PIN (see [Call an agent from your phone](#call-an-agent-from-your-phone)).

### Call an agent by name in Teams

From 26.1231.1, if your organization set it up, you can call an agent in Teams by its name, as you would a colleague. Teams shows the agent as Available, In a call or In a meeting.

1. In Teams, search for the agent's name and choose the call button.
2. Talk as you would on any call. The agent answers within a few seconds.
3. Hang up when you're done. The call is in your private chat with the agent, unless your organization sends these calls to the agent's shared chat.

To bring an agent into a group call, ring it from the call with **Add people**. In a group call, it speaks only when someone says its name, and answers questions. From 26.1231.1, you can also ask it for a few actions out loud (see [Ask for actions by voice in Teams](#ask-for-actions-by-voice-in-teams)). Guests and people outside the organization can call it too, but they get answers only, and their calls go to the agent's **External calls**.

If the agent is on too many calls or the call fails, it sends you a Teams message instead, for example "I'm on as many calls as I can take right now. Please send me a message here, or try again in a few minutes."

### Ask for actions by voice in Teams

From 26.1231.1, if your organization has it on, you can ask an agent out loud in a Teams group call, or in a Teams meeting it joined with its own account, to:

- create a ticket: "AVA, create a ticket to fix the printer"
- comment on a ticket: "AVA, comment on ticket 12 that the part arrived"
- review a ticket: "AVA, review ticket 12"
- take a note: "AVA, take a note that we moved the launch to Friday"
- give work to another agent: "Ava, have Legal review the contract I just uploaded" (see [Give work to another agent by voice](#give-work-to-another-agent-by-voice))

Say the agent's name first, and speak in English. It works only for members who can use the agent in AgentZ.

1. Ask the agent. If it's sure you asked, it says "I'm on it. I'll post in the chat when it's done."
2. If it isn't sure who asked (for example, two people spoke at once), it says "I've put that in the chat to confirm." Reply **yes** in the Teams chat within 10 minutes to go ahead, or **no** to cancel. The reply must be just yes or no.
3. When it's done, the agent posts in the Teams chat, for example "Created ticket CS-12."

The work runs with your access, in a new private chat between you and the agent in AgentZ. Only you see that chat. Approvals and questions come there. If one is waiting, the Teams chat says "This needs an answer or approval from the person who asked, in AgentZ." A note stays in that private chat. A review is posted as a comment on the ticket, so everyone who can open the ticket can read it.

If the agent says "Sorry, I didn't catch that request. Could you say it again?", say it again more clearly.

From 26.1231.1, a ticket you ask for by voice also carries what was said just before your request (up to 12 lines from the last 5 minutes), so "AVA, create a ticket for that" works. That talk is quoted as background only. It goes into your private chat with the agent, and stays in the record of the agent's work on the ticket. If the agent has to confirm a request in the chat, it says so: "I'll use what was said just before it as background." Nothing said while the agent waits for a code or password is kept.

#### Give work to another agent by voice

From 26.1231.1, you can ask the agent on the call to hand work to another agent. For example, share a contract in the Teams chat, then say "Ava, have Legal review the contract I just uploaded".

1. The agent says "I'll pass that on. The ticket number will be in the chat." and makes a ticket for Legal, with your request and that one file.
2. If the agent's name or the file isn't clear, it asks you in the Teams chat, for example "Which agent did you mean? Should I give this request to Legal: …?" Only you can answer **yes** or **no**, within 10 minutes. No answer cancels the request.
3. The chat gets the ticket's number and link. It gets one more message when the work is ready, when it needs your answer or approval, or when it failed or stopped. What the other agent found is only on the ticket.

Good to know:

- You can name only agents in the project that you can use. Otherwise the agent says "I can't find an agent by that name that you can use, so I haven't done it."
- The other agent works with your access, and its approvals come to you, in AgentZ.
- **Someone else's file:** if AgentZ can't confirm that you may open the file, the agent asks its owner in the chat. Only the owner's **yes** counts. It lends only that one file to only that ticket. The work, its access and its approvals stay yours.
- **Who can read the ticket:** the ticket is in no workstream, so everyone who can see the project's Board can read your request and open the file. The agent says so in the chat. Don't hand over a file by voice that only a few people may see.
- **When guests are in the chat:** the agent's messages leave out the other agent's name and say, for example, "This is with the other agent as ticket CS-12". Its questions still name the agent and the file.

### Give a Teams file to another agent in chat

From 26.1231.1, in a Teams chat or meeting chat with an agent, you can type a request like "have Legal review the contract I just uploaded". The agent makes a ticket for Legal with that file on it, as for a voice request.

- **Files that work:** the same types and sizes as files you attach in AgentZ. Programs and files with macros are refused, even when renamed. The file must be in your own organization's SharePoint or OneDrive.
- **Easiest if you shared it yourself:** AgentZ uses a file only when Microsoft shows that you may open it: you own it, you're named on its sharing, or it's shared with your whole organization. Microsoft often shows an agent only part of a file's sharing, so for a file someone else shared, the agent often names the owner instead. The owner can then share the file with you, or ask for the work themselves in their own words, which makes it their request. In a typed chat, a "yes" from the owner doesn't count.
- **New tickets only:** files go on the ticket when it's made. You can't add a Teams file to a ticket that already exists.
- **Refused files:** files from another organization are refused. So are files kept in another region's SharePoint, if your organization stores files in several regions.
- **In a group chat:** the agent replies to everyone in it, so what it says about a file is seen by people who may not be able to open the file.

### Call an agent from your phone

From 26.1231.1, if your organization recognizes members who call by phone, you can call an agent's phone number and be answered as yourself. On Android, set this up on the web or in the Windows app.

Set it up once:

1. Open your account menu and choose **How agents see me**.
2. Under **Work phone**, enter your number in international format (for example +353 1 234 5678) and choose **Save**.
3. Under **Phone PIN**, enter 6 to 8 digits and choose **Save PIN**. Avoid repeats, sequences and digits from your number, or you see "That PIN is too easy to guess."

Only you can set your PIN. Agents don't see your number or PIN, and your admins see only the number. If your organization hasn't turned this on, it says "Not in use: this organization doesn't recognize phone callers."

When you call:

1. Call the agent from your work phone.
2. When asked, enter your PIN on the keypad and press #. To continue without it, press *.
3. With the right PIN, the call goes to your private chat with the agent, as a Teams call from you would. Without it, the call goes to the agent's **External calls**, and the agent gives answers only.

You have 3 tries in a call and 10 in an hour. After 5 wrong PINs in a row, your PIN is locked ("Locked after too many wrong PINs. Set a new one to unlock it."). Set a new one under **New phone PIN**. To stop using it, choose **Remove PIN**.

If an admin changes your number, your PIN is cleared and you get an email, "Set a new phone PIN". Set a new one under **How agents see me**.

Good to know: anyone who calls from your number hears the PIN request, so they can tell the number is yours. Someone faking your number could lock your PIN, but they can never get in without it.

### Live calls

From 26.1218.5, your organization can give agents live voice. You call the same way; the agent's call mode decides how it talks:

- **Live**, or a voice provider's mode such as **ElevenLabs voice**: the agent says "Hi, it's" and its name, then listens. It answers as soon as you finish, and you can talk over it to stop it and say something else.
- **Standard**: you take turns: the agent listens, replies, then speaks.

During a live call the call window shows **Listening**, **Thinking** or **Speaking**, and the caption shows the agent's words. When the agent needs its tools or knowledge, for example to check something or send something, it says "One moment." and the caption shows "One moment…" until the answer comes back.

If the agent needs a code, password or API key during a live call, your microphone turns off and the caption says "Type it in the chat, not out loud. Your microphone is off until you do." Type it in the secure card in the chat, which asks for a **Code**, **Password** or **API key** (or **Username** and **Password** to sign in), and choose **Continue** or **Save**. The card shows **Sent** or **Saved**, and your microphone comes back on, unless you had muted it yourself before. You can't turn the microphone back on while the card is waiting. While it waits, nothing you say is sent to the voice service or kept, and the agent doesn't speak by itself or use any tools.

Live calls have no time limit. If live voice isn't available, or stops during the call, the call stays open and carries on as a standard call, with a caption such as "Live voice isn't available. Carrying on as a standard call." or "Live voice stopped. Carrying on as a standard call." From 26.1231.1, AgentZ then tries live voice again, up to five times (after 2, 5, 10, 20 and 40 minutes), and switches back between two turns. If a standard Teams or phone call stops hearing you, it starts listening again within seconds.

Never say a code or password out loud, on any kind of call. From 26.1231.1, this applies to Teams and phone calls as well as calls in the app. While the agent waits for one in the chat, the call doesn't listen. The agent tells you to type it in the chat, and says it again every 30 seconds until you type it or dismiss the request. On a Teams group call, or to someone outside the organization, it says only that it can't listen right now, and to hold on or call back in a few minutes.

The transcript is saved in the chat as the **Phone call** card, as for any call. Expand it to see both sides.

From 26.1218.7, the Android app places live calls too, with the 26.1218.7 app (older versions place standard calls). The call card reads **Private live call** or **Shared live call**. You can talk over the agent, and it says "One moment." while it works. If live voice isn't available or stops, the call carries on as a standard call with a caption such as "Live voice isn't available. Carrying on as a standard call." or "Live voice stopped. Carrying on as a standard call."

![A live call on Android](images/member/android-live-call.png)

![An Android live call carrying on as a standard call](images/member/android-call-fallback.png)

![A live call while the agent speaks](images/member/live-call-speaking.png)

![One moment while the agent works](images/member/live-call-one-moment.png)

![A live call carrying on as a standard call](images/member/live-call-fallback.png)

### Call a group chat

From 26.1218.5-rc2, you can hold a voice call in a group chat with the people in it and the chat's agents.

1. Open the group chat and choose **Call** at the top. Anyone who can post in the chat can start one. If a call is already on, the button says **Join call**. If you're on another call, it says **You're already on a call**.
2. The **Group call** window lists **People** and **Agents**. You show as your name with "(you)". Each row shows **Speaking**, **In the call** or **Left**; an agent can also show **Joining…**, **Left after a quiet spell**, **Removed from the group** or **Unavailable**. A **Voice** badge means the agent listens through speech-to-text and replies with a voice.
3. Other people in the chat join from their own device. You hear everyone but yourself. Captions show who is speaking above their words.

The chat's agents with live voice join the call. When you talk to them:

- Say an agent's name ("Ada, …") to get its answer. You can follow up shortly after it replies without naming it again.
- Only one agent speaks at a time. Talking over an agent stops it for everyone.
- An agent acts only when exactly one person spoke. If two people talk at once, it asks you to repeat. A line it can't credit to one person is written to the chat as "Unattributed:" with the words, and no agent acts on it.
- If you ask an agent that is still working on something in the chat, it says "The agent is still working in this chat. Ask again when it has finished."
- A request runs as the person who asked, and uses only what the group shares: never one person's connections, memory, chats, files or browser. Each agent works with the access of the person who brought it onto the call; if they lose access, the agent leaves and the call goes on.
- To take an agent off the call, choose **Leave** on its row, or say, for example, "Ada, you can go". If an agent's voice fails, it shows **Unavailable**; anyone can choose **Reconnect**, and the call goes on.
- Lines from the call are written to the chat as each person's own.

Leaving and ending:

- **Mute** and **Unmute** your microphone. **Leave call** takes only you off; you can rejoin while the call is on. The call ends when the last person leaves.
- **End call for everyone** is shown only to whoever started the call and to the project's admins. Everyone else then sees "The call was ended for everyone."
- If the call drops for everyone, you see "The call dropped for everyone." with **Start again** and **Close**.
- If you open the call somewhere else, it closes here: "You joined this call somewhere else, so it closed here." If you lose access to the chat, you see "You no longer have access to this chat, so the call closed."
- Guests and people outside the organization can't join group calls.

![A group call while Ada speaks, seen by the person who started it](images/member/group-call.png)

![The same call for someone who joined](images/member/group-call-joined.png)

![An agent shown as Unavailable, with Reconnect](images/member/group-call-agent-unavailable.png)

![The call was ended for everyone](images/member/group-call-ended.png)

From 26.1218.7, on Android, a group chat with a call on shows **Call in progress** with who is on it; tap **Join**. The **Group call** card has **Mute** and **Leave**. If your server has turned off live voice for Android, joining says "Group calls aren't available in this app yet."

![Join a group call on Android, and the Group call card with Leave](images/member/android-group-call.png)

### Invite an agent to a meeting

From 26.1218.5, you can invite an agent to a Teams meeting the way you invite a colleague: add the agent's email address to the invite in Outlook or Teams. This works for agents with their own Microsoft 365 user and mailbox, in an organization with a meeting service (Recall.ai) set up; without it, the agent can accept invites but can't join. From 26.1231.1, Recall isn't needed for Teams meetings when an owner or admin turns on **Join Teams meetings with the agent's own account** and the agent has Teams calls turned on: the agent then joins under its own name (see [Teams meetings on the agent's own account](org-admin-guide.md#teams-meetings-on-the-agents-own-account) in the Organization admin guide). Zoom and Google Meet still need Recall. From 26.1223.1, an owner or admin sets it up in **Settings → Organization → Services → Meetings** (see [Meetings](microsoft-365-setup.md#411-meetings) in the Microsoft 365 setup playbook).

- Within about 5 minutes the agent accepts. It follows the meeting if it moves, its link changes or it is cancelled.
- It accepts automatically only when the invite comes from a member of the agent's project, from inside your organization. Invites from anyone else follow your organization's rule, which declines them by default (see [Meeting invites](org-admin-guide.md#meeting-invites) in the Organization admin guide).
- When the meeting starts, the agent joins without speaking and posts one short note in the meeting chat: "Hi, I'm" and its name, "Say my name if you need me. AgentZ is capturing audio to create a meeting transcript." If your organization turned on live voice in meetings, the note adds that it processes speech in real time with AI services and may reply aloud when addressed by name.
- It stays for the whole meeting. Meetings are no longer cut off after 2 hours.
- Admit it from the lobby within 3 minutes, or it leaves. It leaves about 15 seconds after everyone else leaves, or after 3 minutes if nobody joins.

After the meeting, once its transcript is ready, the agent posts one message in the chat with a **Meeting recap** (a summary and action items) and the **Transcript**. A long transcript is cut short, with a pointer to **Meetings** for the full text. The message goes to the agent's shared chat if the transcript was shared with the project, otherwise to your private chat. Changing who the transcript is shared with later doesn't move a recap that was already posted. Deleting the transcript removes the recap too.

In **Usage**, a meeting's speech-to-text shows on your own key (or a key lent to you) only for what was said to the agent: when it was named, a follow-up to it, or a named request to leave. Listening to the rest isn't counted there. Your speech provider may still bill for everything the agent heard, so its bill can be higher than **Usage** shows.

Good to know:

- In a meeting, the agent answers when you say its name, or when you follow up within about 20 seconds of its reply.
- From 26.1231.1, in a Teams meeting the agent joined with its own account, members can ask it out loud, in English, for the actions listed under [Meeting actions and delegation](org-admin-guide.md#meeting-actions-and-delegation) in the Organization admin guide (see also [Ask for actions by voice in Teams](#ask-for-actions-by-voice-in-teams)). In meetings joined through Recall, and in Google Meet and Zoom, agents give answers only. To turn the recap's actions into tickets, see [Create tickets from a meeting recap](#create-tickets-from-a-meeting-recap).
- The agent stays for the whole meeting as long as its owner still has access, which is checked every 5 minutes.
- Several agents from your organization in one meeting take turns.
- From 26.1223.1, if your organization turned on live voice in meetings, an agent on **Live** answers aloud with its live voice, faster than before. It still speaks only when named, and switches to its standard voice if live voice fails.
- To cut it off, say "stop" or just start talking. A short word such as "stop" or "no" only stops it; it won't act on it.
- To send it away, say, for example, "Atlas, you can leave", or "everyone, you can go" for all agents.

#### Ask an agent to join a meeting now

From 26.1223.1, you don't have to plan ahead:

1. **Send it the link.** Paste the meeting link in a message to the agent, in AgentZ or in a Teams chat, and ask it to join. It joins in about a minute. The link must be in your own message; the agent never joins a link it found in a page, file or email. Only members can ask, not guests.
2. **Invite it late.** Add the agent's address to a meeting that's already running, or starts within 10 minutes. It picks up the invite in about a minute. This needs an agent with its own Microsoft 365 mailbox.
3. **Add it in Teams.** If your organization turned on **Join Teams meetings when added**, add the agent to the meeting from Teams, as you would a colleague. It joins once the meeting's call is live. This works for meetings started with **Meet now** too, but not for a plain group call; for that, add the agent's phone number to the call.

If the agent left a meeting or was removed, it won't rejoin it for 2 hours. If a join failed, you can ask again.

From 26.1231.1, if your organization set up Teams calls by name, you can also ring the agent into a Teams meeting or group call from the call, under **Add people**, and it joins under its own name (see [Call an agent by name in Teams](#call-an-agent-by-name-in-teams)). It can't join a group call that's already running unless someone rings it.
- The agent hears the meeting as one mixed sound, without speakers' names. A very short reply said while an agent is talking may be missed, so repeat it once the agent stops.
- Agents from different organizations in the same meeting don't take turns with each other, so they can talk over each other.

To see the meetings you invited the agent to, or take it off one:

1. In the agent's chat, choose **Meetings** (the camera icon at the top).
2. Under **Invited meetings**, each upcoming meeting you invited it to shows its subject, time and organizer.
3. Choose **Remove**, then confirm **Remove from this meeting?** ("The agent declines the invite and won't join, including any later occurrences.") with **Remove**. You see "Removed from the meeting".

To make the agent leave a meeting it is already in, use **Leave meeting** in the same dialog.

From 26.1218.7, on Android, open the agent's profile and tap **Meetings**. **Invited meetings** lists the same meetings; tap **Remove** and confirm **Remove from this meeting?**.

![Invited meetings in the agent's Meetings dialog](images/member/invited-meetings.png)

![Remove from this meeting?](images/member/invited-meeting-remove.png)

### Long meetings and calls

From 26.1231.1, an agent can stay for the whole of a long meeting or call. Neither you nor your admins set a time limit. The server has a safety limit of 24 hours per meeting or call.

- **During the call:** the agent takes running notes as the call goes on, so you can ask it about something agreed an hour ago. This works on live voice and on **Standard**. The notes cover only that call or meeting, and are gone within a minute of it ending. If the server restarts during a meeting, a **Standard** reply knows only the last few minutes.
- **The recap:** it covers the whole meeting, however long. The agent reads the transcript in parts, takes down the decisions, actions and open questions in each, then puts them together. If one part can't be read, the recap has the rest and names the missing part by its times. It can arrive up to about 90 seconds after the meeting ends.
- **Actions:** **Create tickets** under a recap takes up to 50 actions at once.
- **Cost:** the running notes use the agent's own model, with one short request for about every ten minutes of steady talk, so a long call costs a little more. By our estimate, a three-hour call makes about 15 to 20 extra short requests, and a call under about ten minutes makes none. This is an estimate, not a measurement.

### Create tickets from a meeting recap

From 26.1231.1, you can turn the actions in a meeting recap into tickets on the Board. This works the same for Zoom, Google Meet and Teams meetings. It works on the web and in the Windows app, not on Android.

1. In the agent's chat, find the meeting recap and choose **Create tickets** under it.
2. In **Create tickets**, clear any action you don't want.
3. For each action, check the **Title**, and choose its **Workstream** (or **No workstream**) and its **Owner**. The owner can be any agent in the project you can chat with. If there are none, you see "There are no agents you can assign in this project."
4. Choose the button at the bottom. It counts the actions you chose, for example "Create 3 tickets". You can create up to 50 tickets at once.

Each action then links to its ticket. An action makes only one ticket, however many people press the button. Open **Create tickets** again to follow the links or to create the ones you left out.

Good to know:

- Any member who can open the chat can create tickets. Guests can't, and they don't see the button.
- You see only the workstreams you can use.
- If the meeting wasn't shared with the project, its recap is in your private chat, so only you can create its tickets.
- The tickets follow the Board's usual rules: everyone who can see the Board, or the chosen workstream, can see them, even when the recap was private.
- An action that already has a ticket you can't open shows "Already has a ticket you can't open."
- The agents work with the access of the person who creates the tickets, and ask that person for approvals, as on any ticket you give an agent (see [Whose access the agent uses](#whose-access-the-agent-uses)).
- The button doesn't show when a recap has no actions.

### Keep several private chats with an agent

You can have several private chats with each agent, each with its own title. The notice at the top of a private chat says who can read it: "Only visible to you.", or "Only you and your organization's admins can see this." when your organization's owners and admins can read private chats (see the [Organization admin guide](org-admin-guide.md)). The Android app shows the same notice.

![A private chat's notice when admins can read it](images/member/private-chat-admins-notice.png)

1. Choose **Private** to open your most recent private chat with that agent.
2. The switcher next to **Shared** and **Private** shows the chat's title. Choose it to see **Private chats with** and the agent's name, listing your private chats with that agent; the one you're in is checked. Long titles are shortened, and the full title shows when you point at it. With more than five chats, each row shows when it was last used, for example **2d**. Choose a chat to switch to it.
3. To start another, choose **New private chat with** and the agent's name. Enter a **Title (optional)** and choose **Start chat**. If you leave the title empty, the chat is named after your first message.
4. To rename the chat you're in, choose **Rename this chat**, edit the title and choose **Save**.
5. You can also start one from **+** at the top of the sidebar: choose **New private chat with…**, then pick the agent under **Private chat with:**. It opens a new untitled chat that names itself from your first message.

![The private chat switcher with New private chat and Rename this chat](images/member/private-chats-switcher.png)

![New private chat with Chief](images/member/private-chat-new.png)

![Private chat with: choosing an agent from the + menu](images/member/private-chat-picker.png)

When an agent in your private chat hands work to another agent, that agent does it in a hidden conversation tied to your private chat, never in its own shared chat. The answer comes back to your private chat, with a **Delegated to** chip naming the agent; choose it to see the exchange. Only you see that work in Activity, and clearing or stopping your private chat also clears or stops it. Delegated work can't write to the agent's memory.

From 27.101.1, a routine made in your private chat shows only to you and admins.

### Use a separate agent for private work

A private chat, a restricted group chat or a private workstream keeps its messages and memory to itself. Two things are not separate for each chat:

- **The agent's to-do list**, shown as **Open work** on the agent's page. It has one list for all its chats.
- **The agent's computer.** It uses one workspace for all its chats, and agents in the same project share a computer unless **Own computer** is on for an agent.

So something an agent notes or saves there during private work can turn up when it works for someone else, and others in the project may see it. For private work, use a separate agent in a project that only the people involved are in. For work that is only yours, that can be your Personal project, if you have one. Otherwise, ask an organization admin.

### Clear or delete a private chat

Available from version 26.1217.3. You can always clear or delete your own private chats. Nobody else can delete them, including admins who can read them.

1. Right-click a private chat under its agent in the sidebar.
2. Choose **Clear chat** to remove its messages and keep the chat. Confirm **Clear this chat?**.
3. Choose **Delete chat** to remove the chat itself. The dialog **Delete this chat?** says "This can't be undone. Its messages, files and pages, and what the agent remembers from it, are deleted." Choose **Delete chat**.
4. To delete all your private chats with one agent, right-click the agent, or open the agent panel's **…** menu, and choose **Delete all my private chats with** and the agent's name. The dialog says "This can't be undone. Only your own private chats are deleted, with everything made in them. The shared chat and other people's private chats stay." Choose **Delete all**.

From 27.101.1, deleting a private chat also stops work under way there and deletes the routines made in it.

To delete a single message in your private chat, point at it, choose **More** (**⋯**) and **Delete message**. **Delete this message?** says "This can't be undone. The message and its files are deleted, and the agent no longer reads it." Choose **Delete message**. No note is left in its place.

If you were in the chat you deleted, AgentZ takes you back to the agent's shared chat. Each deletion is recorded in your organization's audit log, without the chat's content.

On Android, long-press a private chat under its agent for **Clear chat** and **Delete chat**. In the agent's profile, the **…** menu (**Agent actions**) has **Delete all my private chats with** and the agent's name. To delete one message, long-press it and tap **Delete message**; "Delete message?" says "It's removed from this chat for good."

![A private chat's menu with Clear chat, Archive and Delete chat](images/member/private-chat-menu-delete.png)

![Delete this chat?](images/member/private-chat-delete-confirm.png)

![Delete all your private chats with Chief?](images/member/delete-all-private-chats.png)

![A private chat's sheet on Android with Clear chat and Delete chat](images/member/android-private-chat-clear-delete.png)

![The agent profile's … menu on Android, as an admin sees it, with Clear shared chat and Delete all my private chats with Researcher](images/member/android-profile-delete-private-chats.png)

![A member's menu for a shared agent: no Clear shared chat](images/member/android-profile-member-menu.png)

### Delete your messages

You can delete your own messages in an agent's shared chat and in group chats, at any time.

1. Point at your message, choose **More** (**⋯**) and choose **Delete message**. On Android, long-press it and tap **Delete message**.
2. **Delete this message?** says "This can't be undone. The message and its files are deleted for everyone, and the agent no longer reads it. A note shows it was deleted." Choose **Delete message**. On Android, "Delete message?" says "Its text and files are removed for good. Everyone in the chat sees that you deleted a message." Tap **Delete**.

![The More menu on your own message with Delete message](images/member/message-delete-menu.png)

![Delete this message?](images/member/message-delete-confirm.png)

A note replaces the message for everyone: **Message deleted by** and your name, with the time beside it. Attached files are deleted with it. Copies already saved elsewhere, such as files shared to the project, artifacts or agent outputs, stay. The agent's earlier reply stays, but the agent no longer reads the deleted text. Something the agent already remembered from the message stays in its memory until an admin removes it there.

![Message deleted by Aoife Kelly, with the time](images/member/message-deleted-stub.png)

You see **Delete message** only on your own messages. Organization owners, admins and Super Admins can delete anyone's message in shared and group chats; the note then reads "Removed by an admin". Only they can clear a whole shared chat or group chat, so members don't see **Clear shared chat** or **Clear conversation**. After a clear, everyone sees **Chat cleared by** and a name, with the time.

![An agent's right-click menu for a member, without Clear shared chat](images/member/agent-row-menu-member.png)

Each deletion is recorded in your organization's audit log, with the file names but never the message's text.

![A message menu on Android with Delete message](images/member/android-message-menu-delete.png)

![Message deleted by Priya Shah and Removed by an admin on Android](images/member/android-message-deleted-stubs.png)

![Chat cleared by Jordan Lee on Android](images/member/android-chat-cleared.png)

### Share from a private chat

Your private chat stays private, but you can share parts of it. Only you can share from your private chats, each share asks you to confirm, and the original stays in your private chat.

1. To share a message, point at it, choose **More** (**⋯**) and choose **Share to shared chat** or **Save to project**. For a call, use the call's **⋯** menu. To save the whole chat, open the private chat switcher next to **Shared** and **Private** and choose **Save chat to project**.
2. **Share to the shared chat?** says "A copy goes to" the agent's "shared chat, where everyone in the project can see it, marked as shared from your private chat. Your private chat stays as it is." Choose **Share**. The copy in the shared chat is labelled **Shared from** and your name's **private chat**.
3. **Save to project** asks, for example, "Save to Harbour Labs?", or "Save this chat to Harbour Labs?" for the whole chat. In your personal project it names "your Personal project" instead. It says "A document with this goes to" the project's "Files, where its people and agents can find and use it. Your private chat stays as it is." Choose **Save**. You see, for example, "Saved to your Personal project's Files".

![A private chat message's More menu with Share to shared chat and Save to project](images/member/private-message-share-menu.png)

![Share to the shared chat?](images/member/private-message-share-confirm.png)

![The copy in the shared chat, labelled Shared from Aoife Byrne's private chat](images/member/shared-chat-copy-label.png)

![The private chat switcher with Save chat to project](images/member/private-chat-save-menu.png)

![Save this chat to your Personal project?](images/member/private-chat-save-confirm.png)

Files in your private chat, uploaded or made by the agent, have a **Share to shared chat** icon that posts a copy of the file in the shared chat. Files you uploaded can also go straight to the project's Files with **Share to** and the project's name.

Each share is recorded in the audit log, without its content.

On Android, long-press a message in your private chat for **Share to shared chat** and **Save to project**, or choose **Select messages** to share several at once. The confirmations are the same; tap **Share** or **Save**.

![A private chat's message menu on Android with Share to shared chat and Save to project](images/member/android-private-message-menu.png)

![Share to the shared chat? on Android](images/member/android-share-to-shared-chat-confirm.png)

### Open diagrams, tables and files beside the chat

Large diagrams, tables, images and files open at full size in the canvas, a panel on the right of the chat. On a wide screen, a new diagram from an agent opens there by itself.

1. In the chat, choose the item's card (**Open**), or **Open beside chat** in a file's preview.
2. When an agent revises an item, pick a version from the switcher next to its name, for example **v2**. The footer says what changed.
3. For a diagram, switch between **Diagram** and **Source**. Zoom with **−** and **+**, fit it to the panel, or drag to pan; Ctrl+scroll also zooms.
4. Use **Copy**, **Export** (PNG, SVG, PDF or CSV, depending on the item) or **Save as Page**.
5. Drag the panel's edge to resize it. Maximize it to fill the window (Esc restores it), or close it with **×**.

![A diagram in the canvas beside the chat](images/member/artifact-canvas.png)

On Android, choose **Open diagram** on a diagram's card. It opens in a full-height sheet:

1. Pick a version from the pills, for example **v1** or **v2 Latest**. The line under them says what changed, for example "v1 → v2: added Partner post, Publish".
2. Switch between **Diagram** and **Source**.
3. Use **Copy source** or **Share**, and close the sheet with **×**.

![A diagram in the full-height sheet on Android](images/member/android-canvas-sheet.png)

An agent uses your own connected accounts when you message it, and only you answer the questions it asks you.

### Follow an agent's steps

When an agent uses tools for a reply, a timeline at the top of the reply names its first and last steps and ends with the count and total time, for example **Open calendar … Check conflicts · 8 steps, 12s**. It shows from the moment the agent starts.

1. Choose **Show steps** to see each step with how long it took, for example **0.8s** or **1m 05s**. On a long run, choose **+3 earlier steps** to see the hidden ones.
2. Choose **Hide steps** to fold it. On Android, tap the timeline.
3. A failed step shows as, for example, **1 failed** in amber. If the run itself failed, the timeline shows **Failed** with a red icon.

The timeline is on by default. To hide it, turn off **Show tool activity** in **Settings**.

![The step timeline, open](images/member/step-timeline.png)

### Keep memory in a private chat

In a private chat, or a group chat limited to chosen people, anything the agent saves when you ask it to remember something is kept for that chat only, and recalled only there.

1. Once something is saved, a **Chat memory** button appears in the chat header. Choose it to see the entries, for example "Things Ledger remembers from this private chat. Only this chat uses them unless you share one."
2. To let the agent use an entry in every chat in the project, choose the share button beside it (its tooltip names the project, for example **Share to Harbour Labs**). The confirmation, **Share to Harbour Labs?**, explains that the agent can use it in every chat in the project and that you can edit or remove it in the agent's **Knowledge**. Choose **Share**.
3. You see "Shared to Harbour Labs", and the entry shows **Shared** instead of the button. "Already shared to Harbour Labs" means it was there already. "Could not share to Harbour Labs" means nothing was shared; try again.

If the agent wants to save something to the project's memory from one of these chats, it asks for your approval first, with one click. On Android, **Chat memory** is in the chat header too and works the same way.

![The Chat memory button in a private chat's header](images/member/chat-memory-button.png)

![Chat memory: one entry shared, one with its share button](images/member/chat-memory.png)

![Share to Harbour Labs?](images/member/chat-memory-share.png)

### Files in private and restricted chats

Files, Pages and images made in a private chat or a restricted group chat stay with that chat, and so do files you upload there. Only the chat's people and the organization's admins see them; they don't appear in the project's **Artifacts**, search or public links for anyone else. Files an agent saves only on its computer are different: see [Use a separate agent for private work](#use-a-separate-agent-for-private-work).

1. In a private chat, choose **Show files in this chat** under the notice at the top. It shows the count, for example **Show files in this chat (2)**, once the chat has a file. In a group chat, the files are under **Files** in its settings.
2. To give everyone in the project a file, choose the share button next to it (its tooltip reads **Share to** and the project's name), or open it in **Artifacts** and choose **Share to** there.
3. Confirm. Every version is shared and the share is recorded in the audit log. Shared files show **Shared** instead of the button.

## Organize your sidebar

Your sections, pins and chat order are your own: only you see your sections. When this arrived, any shared sections were copied to everyone once, so your sidebar looked the same. Chats that aren't in a section are listed under **Chats** (previously **Unassigned**).

**In an organization's project, only owners, admins and Super Admins can create, rename, colour or delete sections.** From 27.101.1, members no longer see those choices, on the web or Android. As a member you can still pin chats, put them in order and move them between the sections you already have. In your Personal project you can do everything below.

1. To add a section, choose **+** at the top of the sidebar and **New section**, or use **New section** in the command menu. Enter a name and choose **Create**.
2. To file a chat, drag it onto a section heading, or right-click it, choose **Move to** and pick a section; **Chats** takes it out again. In the command menu, **Move** followed by the chat name **to section…** opens **Move to section**, where **No section** also takes it out.
3. To keep a chat at the top, right-click it and choose **Pin**. It moves to **Pinned**; **Unpin** puts it back.
4. Right-click a section heading for **Rename section**, **Delete section**, **Colour**, **Move section up** or **Move section down**, **Collapse all sections** and **Expand all sections**. A colour shows as a small bar beside the section name. Deleting a section doesn't delete anything: its chats move to **Chats**.
5. Drag section headings to reorder them. Click a heading to fold that section; each device remembers which sections are folded.
6. Each private chat has a lock row under its agent, showing the chat's title (**New chat** until it has one). If you pin it or move it to a section, it appears there with the agent's name. Its **Move to** menu also offers **Under** and the agent's name, to put it back.
7. Right-click a private chat for **Pin**, **Rename**, **Move to**, **Snooze**, **Clear chat**, **Archive** and **Delete chat** (see [Clear or delete a private chat](#clear-or-delete-a-private-chat)). **Rename** opens **Rename this chat**, as in the chat header's menu; edit the **Title** and choose **Save**, and the new title shows in the sidebar and the chat header at once. **Snooze** uses the same times as other chats. A snoozed private chat sits on the **Snoozed** shelf with a lock. Archiving shows "Chat archived" with **Undo**; the chat comes back when there's a new message.
8. An empty section shows "Drag a chat here, or choose Move to from its menu."
9. When you have sections, or the project has departments, the project's name is the top heading, with everything indented under it: the project's departments first, then your sections, then **Chats**. Departments are set by your admins and are the same for everyone. You can fold one, but not rename it or drop chats onto it. If you pin an agent or move it to a section of your own, you see it there instead of under its department. **Pinned** stays above it. Click the project heading to fold all its sections at once; its bell counts the waiting chats in all of them. The Android app shows departments the same way in **Chats**.

   ![The Research department above Chats in the Android app](images/member/android-departments.png)

On Android, the **Chats** tab shows the same sections and private chats:

1. Long-press a chat, or a private chat under its agent, to open its sheet: **Pin**, **Rename…** (private chats), and under **Move to** your sections, **No section** and **New section**. A private chat's sheet also has **Clear chat** and **Delete chat**.
2. As on the web, **Pinned** comes first, then the project's name with your sections indented under it, when the project has sections. An agent's title shows under its name.
3. An empty section says "Long-press a chat and choose Move to."
4. **+** at the top offers what you can create: **New private chat with…**, **New group chat**, **New section** and, if your organization allows it, **New project** ("Project with its own agents and groups."). In your personal project, and for Super Admins, it also offers **New agent** and **Import an agent**. **New section** says "Create a section to file chats in. Only you see your sections."

![A private chat's sheet on Android with Pin, Rename and Move to](images/member/android-private-row-sheet.png)

![Chats on Android: Pinned, then the project's name with a section and Chats under it](images/member/android-project-heading.png)

![The + menu on Android for a Super Admin, or in a personal project](images/member/android-create-menu.png)

![The project's name as a heading, with a section and Chats under it, and an agent's title under its name](images/member/sidebar-project-heading.png)

![Departments Sales and Support with colour bars, then a section of your own and Chats](images/member/sidebar-departments.png)

![Pinned, coloured sections, Chats, and private chats under their agents](images/member/sidebar-sections.png)

![Titled private chats under an agent, and an empty section's hint](images/member/sidebar-private-chats.png)

![A snoozed private chat on the Snoozed shelf](images/member/snoozed-private-chat.png)

![Chat archived, with Undo](images/member/chat-archived.png)

![A section heading's menu with Colour](images/member/section-menu.png)

![The Move to section dialog](images/member/move-to-section.png)

If you see "Could not move the chat", the move wasn't saved. Check your connection and try again.

## Message one person

From 27.101.1, you can message someone directly, on the web and in the Windows and Android apps. You need to share a project with them.

1. Search for their name and choose them.
2. Write your first message and send it. The first message is text only; after that you can send files too.

![The first message to Sam Lee, with who can see the chat](images/member/direct-chat-first-message.png)

![A direct chat in the sidebar and open](images/member/direct-chat.png)

Good to know:

- Only the two of you, and your organization's owners, admins and Super Admins, can read the chat. When an admin opens it, that is recorded, and they see file names only.
- No agent sees it. Nothing in it goes to a model, memory or Knowledge.
- Files stay in the chat, and only the person who sent a file can delete it. To share one more widely, upload it where it belongs.
- You can't add people or make calls in it.
- If one of you leaves the project, the chat closes for that person. The other can still read it. It doesn't reopen if they come back: a new message starts a new chat.
- Your account export includes the chat and the files you sent.
- Search finds people in the current project's organization.
- If your organization turned off **Let group chats be limited to chosen people**, you can't start a new direct chat. Existing ones stay.

## Start a group chat

A group chat brings several agents, and the people you choose, into one conversation. In an organization's project, any member can start one with the project's existing agents.

1. Choose **+** at the top of the sidebar and **New group chat**.
2. Under **Who can see it**, choose **Everyone in this project** or **Only people I add**.
3. Under **People** (with the count, for example **People (2)**), add colleagues from the same project (use **Filter people** to find them). You are always included, shown as your name with **(you)**.
4. Under **Agents**, pick at least two agents, name the chat and choose **Create group**.

![New group: Only people I add, with People and Agents](images/member/restricted-group-create.png)

On Android, choose **+** on **Home** or **Chats** and **New group chat**. It has the same **Who can see it** choices. With **Only people I add**, it notes "Admins can view this chat, and each visit is logged." and shows the count as, for example, **People (2 of 100)**.

![New group chat on Android with Only people I add](images/member/android-group-people.png)

Everyone listed can post. As the creator, you can later rename the chat, change its agents, change who can see it and add or remove people; someone you remove loses the chat at once. Archiving or deleting the chat and changing agents' own settings stay with admins.

A chat limited to chosen people shows **Admins can view this chat** in its header. Your organization's admins (and the server's Super Admins) can read it without being listed, and opening the chat is recorded in the audit log. They can post only if they join the chat, and then the chat shows that they joined as an admin. If an agent in the chat hands work to an agent that isn't in it, that agent works in a hidden helper conversation, so nothing from the group reaches its own chat.

![A restricted group chat: Admins can view this chat](images/member/restricted-group-header.png)

From 27.101.1, if you leave a project, or are removed from it, you also leave its restricted chats. If you come back, someone has to add you to them again.

When you delete a group chat, its messages, files and pages are deleted. From 27.101.1, work under way there stops and routines made there are deleted too. The warning says how many. That number can include other people's routines in conversations you can't open.

![Delete a group chat: what is deleted](images/member/group-delete-warning.png)

### Mention people

From 26.1223.1, you can @mention people, not only agents, in group chats and in Board ticket comments. From 27.101.1, you can mention them in a workstream's chat too.

1. Type **@**. The list shows agents, and people as **Member**, with their job title where you may see it.
2. Choose a person. They show as a chip in your message, and get one alert and a row under **Needs you** on Home. From 27.101.1, typing their full name after **@** works too. It alerts them only if exactly one person who can open the chat has that name. Otherwise, AgentZ says "Nobody was alerted for" and the name, and you can pick them from the list.
3. Mentioning only people starts no agent. Mentioning people and agents starts only the agents you named.

Only people who can open the chat or ticket are offered. **@everyone** still reaches the agents only. Where **@everyone, including people** ("Alerts everyone who can open this chat") is also listed, **@everyone** reads "Every agent in this group"; otherwise, for example in a workstream's chat, it reads "Everyone in this group". **@everyone, including people** also alerts every person who can open it, once per message, up to 3 times an hour per person and 5 times an hour per chat. With more than 10 people, you're asked first, for example **Alert 14 people?**, with **Alert everyone**.

From 27.101.1, a mention of you is hard to miss:

- It has an outline, bold text and an **@** icon in the chat, and the chat opens at your first new mention.
- The chat has an **@** in the chat list until you open it. A workstream has the same mark under **Streams**, on the web and in the Windows app.
- It shows inside AgentZ even when your browser's notifications are off.
- Phone alerts leave out the message text for restricted group chats, direct chats, private workstreams and their tickets. A few can still show some, for example what an agent needs to know during a phone call. The open app shows the text.
- On Home, a mention you have opened stays for 7 days, marked **Seen**, below the new ones, or until you clear it. Only new ones are counted.

In a public workstream's chat, the workstream's team is listed first. In a private one, only its members are listed.

Agents can mention people too, when a named person in the chat must act or answer. A person is alerted only when the name matches exactly one person who can open the chat, at most 3 people per reply. Agents can't alert anyone from routines, email or outside messages, or after reading outside content.

To let a routine alert people, its owner adds them under **Who this routine may mention** in the routine's settings ("The agent can alert only these people, once per run."), up to 10. With nobody added, it shows **Nobody**. Agents can't change this list.

On Android, the @ list, chips, **@everyone, including people**, the routine field and Home mentions work the same way. Ticket comments open from the Board or from a mention on Home.

![Mentioning people in a group chat](images/member/mention-people-picker.png)

![Alert 14 people?](images/member/mention-everyone-confirm.png)

![Mentions under Needs you on Home](images/member/home-mentions.png)

![Who this routine may mention](images/member/routine-mention-people.png)

## Answer questions and approvals

Agents ask with cards in the chat.

1. **Question cards** offer choices (A, B, C…). Choose one, or type your own answer. Choose **×** to dismiss. From 26.1223.1, an agent can ask up to 6 related questions on one card (see below).
2. **Approval cards** show the agent, **Needs you**, and what it wants to do, with details such as the recipient and subject as labelled rows. Tags show the risk: **Sends externally**, **Deletes**, **Uses your PC** or **Spends money**.
3. Pick how far the allow reaches, then choose the main button, which takes the choice's name:
   - **Allow once** (**Only this time**): just this action.
   - **Always allow this tool**, or for a site, for example, **Always allow halden.example**: stop asking for it. You can change this later in **Settings**.
   - **Deny**: the agent does not do it.
4. An answered card folds to one line; choose **Show details** to open it again.
5. When an agent uses someone's computer for a task, the card offers **Allow for this task**, which covers that task's other commands and the same app.

![A question card](images/member/question-card.png)

![An approval card with risk tags and scope choices](images/member/approval-card.png)

### Several questions on one card

From 26.1223.1, when an agent needs several answers at once, it asks them on one card, for example **1 of 3**.

1. Choose an option, and the card moves to the next question. Or use **Or type your own** and type your answer.
2. Use **Back** and **Next** to move between questions. **Skip** appears only for optional questions.
3. At the end, **Check your answers** lists them all. Choose **Change answer to question 2**, for example, to change one.
4. Choose **Send**. The agent carries on once, with all your answers, and the card folds to the questions and answers. It keeps waiting until every question is answered, even if someone answers from an older version of the app, one question at a time.

If you reply in the message box or on a call instead, your reply answers the open question and the rest show **Not answered**. Unsent answers are kept on your device until you send them or the card closes. On Android the card works the same way. Older apps answer one question at a time.

![A question card with several questions](images/member/ask-stack-card.png)

![Check your answers before you send](images/member/ask-stack-review.png)

### What approval cards show

From 26.1223.1, approval cards show only what the tool will really use:

- **Not recognised by** and a tool's name, for example "Not recognised by Slack, but sent to it as written:", lists details the agent added that the tool doesn't define. They are still sent, so check them before you allow.
- **Contents not shown** marks a file whose contents the card can't display, such as a Drive file or a file on the agent's computer. The card names the file as its drive names it, never as the agent wrote it, and gives no link.
- A long message for a private workstream (see [Work in workstreams](#work-in-workstreams)) shows **Show everything**. It opens **Everything this sends**, with the full text and each file. Scroll to the end ("Scroll to the end to approve. Page Down and End work too.") and choose **Open** on each file; **Allow once** stays off until you have. Files on the agent's computer and Drive files show **Contents not shown**, with no link. If the content changes before you allow, you're asked to read it again. A message over 100,000 characters is refused rather than shown. On Android, **Show everything** works the same way, scrolling only. **Deny** is always available.

![An approval card with details the tool doesn't recognise](images/member/approval-not-recognised.png)

![Everything this sends, for the private Northwind workstream](images/member/approval-full-view.png)

### Rules set above you

From 27.101.1, your organization or the platform can decide what agents may do without asking. In **Settings → Approvals**, **Set above you** lists those rules and who set each one. You can be stricter in your own settings, not looser. Android shows the list too.

A card for one of these rules says **Set by your organization** or **Set by the platform**. You can allow it once, but not always. When an agent wants to contact another agent, allowing it covers the rest of that piece of work.

![Approvals: what is set above you](images/member/approvals-set-above-you.png)

![A card set by the organization](images/member/approval-card-set-by-organization.png)

### Review all waiting approvals

When several approvals are waiting, a strip under the card says, for example, **2 more waiting**. Choose **Review all** to open **Approvals**, a queue of every approval waiting for you across chats. You can also open it from **Review all** under **Needs you** on Home, or from **Approvals queue** in the command menu.

1. Choose an approval in the list, or press J and K to move between them.
2. Pick a scope, then press A to allow or D to deny. The next approval opens on its own.
3. Choose **Open chat** to see the conversation. Drafts and instruction or routine reviews show **Review this one in its chat.**

When the queue is empty, it shows **Nothing is waiting for you.** and **Back to chats**.

![The Approvals queue](images/member/approvals-queue.png)

## See what needs you

1. An amber dot and a bell on an agent's row mean it is waiting on you. A bell with a number on a section heading shows how many chats in it are waiting, and the badge on **Home** in the rail counts them all.
2. From 26.1229.1, the number on **Home** also counts messages and ticket comments that mention you.
3. The bell at the top of the sidebar opens **Activity**; its amber dot means something is waiting on you. **Needs attention** lists every chat with an open question or approval. Choose one to go to it.
4. To fold the sidebar, right-click any section heading and choose **Collapse all sections**. Choose **Expand all sections** to open every section again. A folded section still shows its bell.

## Use Home

Home gives you one view of everything that needs you or is running. It is on the web and Windows apps.

1. Choose **Home** in the rail. The header shows the date and a summary, for example "2 things need you, 3 agents working, and 2 Pages updated today".
2. Under **Needs you**, each item shows the agent, its kind (**Approval**, **Question** or **Sign-in**) and when it was asked. Answer it in place, for example **Allow once** or **Deny**, or pick an option. Choose **Open chat** to see the whole conversation.
3. From 26.1229.1, a message or ticket comment that mentions you also shows under **Needs you**, marked **Mention** or **Ticket mention**. Choose **Open chat** or **Open ticket** to go straight to that message or comment.
4. **Working now** lists agents that are running and the step they are on, such as **Reading…** or **Writing…**. An agent showing **Waiting for you** is paused on a question or approval; choose it to jump to its card under **Needs you**.
5. **Recent Pages** shows the latest Pages with the agent and when each was updated. From 26.1229.1, Pages shared with you are marked **Shared**. Choose **All Pages** to see the rest (see [Find your Pages](#find-your-pages)).
6. **Routines today** lists today's scheduled runs as **Done**, **Running**, **Next** or **Later**. **Computers** shows whether your computers are **Online** or **Offline**.
7. Use **Search or run a command** (Ctrl+K) or **New task** at the top to start something new.

When you are new, **Get started** at the top of Home lists five first steps, for example **Meet your agents**, **Connect an app**, **Try an approval** (**Try it**) and **Try a Page** (**Ask for a Page**), with a count such as **3 of 5 done**. Each step has one button. Done steps fold into a **Done:** row; choose it to open them, and **Hide done steps** to fold them again. Choose **×** (**Hide Get started**) to hide the list. To bring it back, turn on **Show Get started** in **Settings > General**. On Android the list is at the top of the **Chats** tab; turn it on or off under **More > General**.

Empty lists also point to a next step, for example **No Pages yet** with **Ask for a Page**, or **Ask an agent for a file** in Artifacts.

When nothing is waiting or running, Home shows **All caught up.** with shortcuts to **Open Chats**, **Browse Pages** and your recent chats.

To choose what AgentZ opens on, go to **Settings** > **Account** > **Start page** and pick **Home** or **Chats**.

![Home](images/member/home.png)

![A mention under Needs you on Home, with Open chat](images/member/home-mention.png)

On Android, tap **Home** in the bottom bar. It shows **Needs you**, where you answer approvals in place (for example **Allow once** or **Deny**), and **Working now**. The search icon at the top opens search, and **+** opens the same create menu as **Chats**.

![Home on Android](images/member/android-home.png)

### Open Settings from any page

From 27.101.1, **Settings** has its own button at the foot of the left bar. It opens over the page you're on, so closing it takes you back to where you were. **Settings** is still in the account menu too.

The window is larger on large screens. Drag any edge or corner to resize it, or use the button at its top right to maximize it. AgentZ remembers the size on that computer.

**Tweaks** in Settings has optional features to try. It was called **Labs** before 27.101.1.

![The Board with Settings at the foot of the left bar](images/member/settings-left-bar.png)

## Find anything with the command menu

1. Press Ctrl+K, or choose **Search** at the top of the sidebar. In the folded rail, choose the search icon.
2. Type to search. Results are grouped under **Needs you**, **Recent**, **Agents**, **Chats** (including messages), **Pages**, **Files**, **Workstreams**, **People**, **Present**, **Actions** and **Settings**.
3. To narrow the search, choose a chip: **All**, **Agents**, **Chats**, **Files**, **Workstreams**, **People** or **Actions**. If nothing matches, choose **Search all instead**. To switch to another project, type its name or "project" and choose **Switch to** and its name.
4. Use the arrow keys to move and Enter to open. On a **Needs you** row, Enter opens it for review.
5. Type > first to list only actions, for example **New chat**, **Present…**, **New group chat**, **Switch to dark theme**, **Keyboard shortcuts** or a settings page by name. In your personal project, and for Super Admins, you also see **New agent**, **Agent templates** and **Import an agent**.

**Approvals queue** leads **Needs you** when approvals are waiting and shows how many, for example **2 waiting**. Press Ctrl+/ for all keyboard shortcuts. In the Windows app, Ctrl+1 to Ctrl+9 opens the first nine agents.

The icon at the top of the sidebar that used to search is now **Filter chats**.

On Android, tap the search icon at the top of **Home** or **Chats** and type. Results list matching **Agents** and **Messages**, with the matched words in bold.

![The command menu with its filter chips, including Workstreams](images/member/command-menu.png)

## See an agent's activity

Each agent's panel lists its recent runs, so you can see what it did, who started it and how it went.

1. Choose the agent's name at the top of the chat to open its panel. **Activity** shows the three latest runs.
2. Choose **See all** to open the full list, for example **Ledger activity**.
3. Filter by **Status** (**All runs**, **Working**, **Needs you**, **Failed** or **Done**) and **Started by** (**Anyone**, **Me**, **Routines** or **Other agents**).
4. Each run shows its title, when it ran (or **running 3m**), who or what started it, how long it took, its cost where recorded, its status and the tools it used. A failed run shows the error.
5. Choose a run to open its chat at that point. Choose **Load older runs** for more.

Runs from a private chat, or a group chat limited to chosen people, are shown only to the people in that chat (and, for limited group chats, to your organization's admins).

On Android, open **Chats**, tap the agent's chat, tap its name in the header to open its profile, then tap **Activity**. You only see runs from private chats that are your own.

![An agent's panel with Activity](images/member/bot-activity-panel.png)

![The full Activity list](images/member/bot-activity-log.png)

## See who is working in the Office

From 26.1228.1, **Office** shows the project's agents you can open at their desks, grouped by department, with what each one is doing right now.

1. Choose **Office** in the left rail, on the web or in the Windows app. The Android app doesn't have it, but your phone's browser can open it.
2. Each agent has an icon for what it is doing: **Thinking**, **Reading**, **Writing**, **Researching**, **Using a computer**, **Emailing**, **On a call**, **In a video meeting** or **Working** (anything else). The key is under the map.
3. An amber ring means the agent needs you. A red ring means its last run failed. The list beside the map shows the same agents under **Needs attention**, **Working now** and **Idle**.
4. Choose an agent in the list to open its chat. On the map, see [Chat with an agent or see its tasks](#chat-with-an-agent-or-see-its-tasks).

![Office: agents at their desks in four departments, with the list beside the map](images/member/office-whole.png)

### Find a department, room or agent

Choose **Whole office** at the top and type in **Find a department, room or agent**. Choose a meeting room, a department or one agent to see only that. The view follows an agent from its desk to a meeting room and back. Choose **Whole office** again to see everyone.

![The Whole office search, with Meeting rooms and Departments](images/member/office-filter.png)

### Move around the map

- Zoom with the mouse wheel. Once you've zoomed in, drag to move the map.
- Drag with the right mouse button to turn and tilt it.
- On a touch screen, pinch to zoom, drag with one finger to move, and twist two fingers to turn.
- The five buttons on the map are **Zoom in**, **Zoom out**, **Turn left**, **Turn right** and **Show everything**, which brings the whole floor back.

In a large office the map shows only the icons. Names appear as you zoom in.

![Office zoomed in and turned](images/member/office-zoomed.png)

![A large office: icons only until you zoom in](images/member/office-large.png)

### Meeting rooms

When one agent asks another for help, or several work in the same group chat, they walk to a meeting room named for their departments or names, for example **Penny + Bill**. **Standing by** means the agent is waiting for a colleague. They go back to their desks when the work ends.

![The Penny + Bill meeting room, with Bill Standing by](images/member/office-meeting-room.png)

### Agents in meetings and calls

From 27.101.1, an agent in a video meeting or call has a room with a TV.

- **If you're in the meeting,** the TV names the service and shows whether the agent is listening or speaking.
- **If you're not,** you see a room marked **In use**, with the TV off and the agent at its desk.

For a Teams call an agent joined with its own account, "in the meeting" means you're in the call now and your Microsoft account is linked in AgentZ. When you leave, your view changes to **In use**, usually within a minute. For a meeting joined through the meeting service, only the person who sent the agent sees the TV.

![The Office for someone in the meeting: the TV shows Microsoft Teams and Listening](images/member/office-meeting-inside.png)

![The same moment for someone who isn't in it: a room In use](images/member/office-meeting-outside.png)

### Chat with an agent or see its tasks

From 26.1229.1:

1. Point at an agent on the map to see its name, title and what it is doing, at any zoom.
2. Choose the agent. A menu opens with **Chat**, which opens its chat, and **Tasks**, which opens the Board showing only its tickets.

![The Office: an agent's menu with Chat and Tasks](images/member/office-menu.png)

### Help an agent that needs you

From 26.1229.1, an agent waiting for an approval, an answer or a sign-in puts its hand up. Point at it to see a speech bubble with what it needs. If the bubble can't say more, it reads "Open to see what's needed".

1. Choose the agent on the map. Its menu shows the request, with **Help** above **Chat** and **Tasks**. In the list beside the map, the agent has its own **Help** button.
2. Choose **Help**. **Home** opens at that request under **Needs you**. Answer it there.

![An agent's menu with its question, Help, Chat and Tasks](images/member/office-help.png)

### Department colours

From 26.1229.1, each department has its own colour on the map, and a dot of that colour next to its name.

### What others can see

- From 26.1229.1, guests from outside the organization can't open the Office.
- You see an agent's steps only from chats you can open. Work in a chat you can't open shows as **Working** at the agent's desk, never as a meeting.
- A phone call or video meeting shows only to the person who sent the agent to it.

## Pop out a view

From 26.1229.1, on a computer you can open the Office, the Board or a chat in its own window, for example to keep it on a second screen. The Android app doesn't have this.

### Pop out the Office or the Board

1. Open **Office** or **Board** and choose **Pop out** at the top. The Board keeps its filters.
2. The new window stays up to date. Choose **Pop out** again to bring it to the front.
3. Links, **Help**, **Chat** and **Tasks** open in the main window.

The window stays on its project. If you switch organization or sign out, it hides or empties. It doesn't mark chats as read and makes no sounds.

![The Board in its own window](images/member/pop-out-board.png)

![The Office in its own window](images/member/pop-out-office.png)

### Pop out a chat

1. Choose **Pop out** at the top of a chat, or in the chat's menu in the sidebar. Each chat gets one window.
2. Write, attach files and answer questions in the window as usual. Using it marks the chat as read. Notifications still come from the main window.
3. A private chat's window shows a lock.

- Calls stay in the main window.
- Up to 8 chat windows can be open at once. If the connection to the server doesn't use HTTP/2 or newer, the limit is 2. With too many open you see "Too many chats are popped out"; close one and try again.
- If the chat is deleted, its window empties.

![A chat in its own window](images/member/pop-out-chat.png)

### If the window doesn't open

If you see "Your browser blocked the window", allow pop-ups for the site and choose **Pop out** again, or choose **Open in a tab**.

![Your browser blocked the window, with Open in a tab](images/member/pop-out-blocked.png)

### Keep a window on top

In the Windows app, a pin at the top right of a popped-out window turns on **Keep on top**, so it stays above other apps. Choose it again (**Stop keeping on top**) to turn it off. The app remembers each window's size and place. If you don't see the pin, update the Windows app. A browser can't keep a window on top.

## Use Artifacts and folders

Files your agents make, and files shared with the project, are in **Artifacts** (the files icon in the left rail).

1. Open **Artifacts**. Use **Filter by folder** and the type and date filters to find a file.
2. Open a file to preview it, see its versions or download it.
3. Files marked **Knowledge Agent** come from your organization's knowledge sources, kept up to date from their source, or were submitted and approved (see [Submit a file to the Knowledge Agent](#submit-a-file-to-the-knowledge-agent)). Change source files at the source, not in AgentZ.

The project library is curated by admins: to add or file something there, ask an admin. Your own files go in a workstream.

From 26.1229.1, owners, admins and Super Admins see **Add** in the project's **Artifacts**, and workstream editors see it in the workstream's **Knowledge & Artifacts**. It has three choices:

- **Add artifact** (it was called **Upload file**): uploads a file.
- **Add via Knowledge Agent**: uploads the file and submits it to the Knowledge Agent in one step, with an optional **Note for the reviewer (optional)**. Agents use it once a reviewer approves it. It shows only while your organization's Knowledge Agent is on.
- **Add link**: adds a web address.

If you don't see **Add**, use **Submit to Knowledge Agent** on a file (see below).

![The Add menu with Add artifact, Add via Knowledge Agent and Add link](images/member/artifacts-add-menu.png)

### Organization artifacts

Your organization has a library shared by every project in it. Everyone in the organization can open it, and every agent in the organization can read its files. Other organizations never see it.

1. Open the account menu (your initial at the bottom of the sidebar) and choose **Organization**, right under **Artifacts**. It shows only if you are a member of the organization. The library says "Shared with every Project in" and your organization's name.
2. Browse or search it, and open a file to preview it, choose a version or download it.
3. Search inside any project also finds the organization's files, marked **Organization**.

![The account menu with Organization](images/member/account-menu-organization.png)

![The Organization library](images/member/organization-library.png)

![A search result marked Organization](images/member/search-organization.png)

To add a copy of a file, open it in a project's **Artifacts** and choose **Share to Organization** in the preview header. In a private chat's **Files** list, choose the file's **Share to Organization** icon. The dialog asks, for example, "Share “Q4 board deck.pptx” to Organization?" and explains "This copies the file and every version of it into the Organization library, where everyone in every Project of the organization can open it and agents can read it. The original stays here." Choose **Share**; you see "Shared to Organization". If the file was shared before, the copy is updated instead and you see **Organization copy of** and the file's name **updated**.

![Share to Organization?](images/member/share-to-organization-confirm.png)

If you don't see **Share to Organization**, your organization lets only admins share there; ask an admin.

To remove a file you shared, choose its trash button in the library (**Remove** and the file's name **from Organization**). The dialog says "Every version leaves the Organization library and agents stop reading it. The file it was shared from stays where it is." Choose **Remove**. You see the trash button only on files you shared; owners, admins and Super Admins see it on every file.

On Android:

1. On the **Artifacts** tab, tap the **Organization** row at the top ("Files shared with every project in" your organization's name). It shows only when you can use the library.
2. The library is titled with your organization's name and says "Shared with every project in the organization. Its agents can read these too." Filter by folder with the chips (**All**, **Not in a folder** or a folder), or search with **Search the organization's artifacts**. Each file shows **Shared by** and a name, and when. Tap a file to open it with its versions. Search on **Home** or **Chats** also lists organization files, marked **Organization**.
3. To share a file, open it in a project's **Artifacts**, tap **More** and **Share to organization**. The dialog says a copy of it, with every version, goes to the organization's library for every project in the organization, and the original stays. Tap **Share**; you see "Shared to the organization", or "Already in the organization" if it was shared before.
4. To remove a file you shared, open it in the library, tap **More** and **Remove from organization**, or long-press its row. The dialog says "Every project in the organization loses it. The original it was shared from stays." Tap **Remove**.

![The Organization row at the top of the Artifacts tab on Android, with Knowledge review for a reviewer](images/member/android-artifacts-organization-row.png)

![The organization library on Android, with search](images/member/android-organization-library.png)

![A project file's More menu on Android with Share to organization](images/member/android-share-to-organization-menu.png)

![Share "Brand guidelines.md" to Northwind Consulting? on Android, with Cancel and Share](images/member/android-share-to-organization-confirm.png)

![A library file's More menu on Android with Remove from organization](images/member/android-remove-from-organization.png)

### Submit a file to the Knowledge Agent

A file you upload or share can be opened by people, but agents don't read it. To make it knowledge your agents can use, submit it to the Knowledge Agent.

1. Open the file in **Artifacts** and choose **Submit to Knowledge Agent** in the viewer header, next to **Share**. Files you upload are in **Artifacts** too. In a private chat's **Files** list, choose the file's book icon (**Submit to Knowledge Agent**).
2. The dialog explains "The Knowledge Agent reads it, writes notes and suggests a folder. Agents use it only after a reviewer approves it." Under **Where should agents find it?**, choose a workstream, a project or your organization, for example **Project: Pricing** or **Organization: Northwind Traders**. The line under it says who reviews it, for example "An organization admin reviews it."
3. Optionally add a **Note for the reviewer (optional)**, then choose **Submit**.

![Submit to the Knowledge Agent, with Where should agents find it?](images/member/knowledge-submit.png)

![Destinations: a workstream, projects and the organization](images/member/knowledge-submit-destinations.png)

The Knowledge Agent reads the file, writes notes and topics, suggests a folder, and points out likely duplicates or newer versions of files already there. Nothing reaches agents until a reviewer approves it. When you submit, you see "Submitted to the Knowledge Agent. A reviewer approves it before agents use it.", with **View**.

To follow your files, choose **Submissions** in the header of the **Artifacts** page, next to the title. **Knowledge submissions** ("Files handed to the Knowledge Agent. Agents use them once a reviewer approves.") lists yours under **My submissions**, marked **Waiting for review**, **Approved** or **Rejected**. A rejected file shows who rejected it and why.

You get a notice with the outcome; choose it to open the submission:

- **Approved:** and the file's name: "Agents in" the destination "can now use" the file.
- **Not approved:** and the file's name, with **Reason:** and the reviewer's reason.
- **Couldn't read:** and the file's name, when the Knowledge Agent couldn't read the file. Submit it again or try another format.

![A rejected submission with the reviewer's reason](images/member/knowledge-submission-rejected.png)

Who reviews:

| Destination | Reviewed by |
| --- | --- |
| A workstream | Its owners, or the organization's owners and admins (or a Super Admin) |
| A project | The organization's owners and admins (or a Super Admin) |
| The organization | The organization's owners and admins (or a Super Admin) |

Once approved, the file is published with a **Knowledge Agent** badge, and agents at that level find it when they search knowledge. Uploading a file doesn't submit it, unless it goes into a Knowledge folder.

#### Knowledge folders

Everything uploaded to a Knowledge folder is submitted to the Knowledge Agent. Organization owners and admins can set this on any folder; workstream owners can set it in their workstream's library. Locked folders can't be Knowledge folders.

1. In **Artifacts**, open the folder filter and choose **Manage folders**.
2. In **Folders**, choose the book icon on the folder (**Make** and the folder's name **a Knowledge folder**). The folder gets a **Knowledge folder** badge.
3. To turn it off, choose the icon again (**Stop submitting** the folder **to the Knowledge Agent**).

On Android, open the file, tap **More** and **Submit to Knowledge Agent**. Choose where it should go (**Organization**, **Projects** or **Workstreams**), add a **Note for the reviewer (optional)** and tap **Submit**. **Submitted to the Knowledge Agent** says "It reads the file first. Once a reviewer for" the destination "approves it, agents can use it." Knowledge folders are set on the web and Windows apps.

![A file's More menu on Android with Submit to Knowledge Agent](images/member/android-submit-to-knowledge-menu.png)

![Submit to Knowledge Agent on Android, with a note for the reviewer](images/member/android-knowledge-submit.png)

If your organization uses the Archive, some files show a badge:

- **Archived**: kept in the organization's Archive. It opens as usual; the first open can take a moment.
- **Waiting to upload**: kept here until the Archive can be reached, then uploaded.
- **Removed from archive**: someone deleted it in the Archive's store. An admin has been told.

If you own a Page, its **Archive** menu can keep a snapshot of it in the Archive. **Archive and retire** also points the Page's public link at that snapshot; **Put link back on live page** undoes this.

If the Archive is briefly offline, a file may show "Temporarily unavailable, retrying. Try again in a moment."

## Share a file with a public link

A public link lets anyone open a file without signing in, for example to send a report to a client. Your organization's admins decide whether members can create them and for how long.

1. Open the file in **Artifacts** and choose **Share** above the preview. On Android, tap **More** in the open file's header (next to **Download**, **Share** and **Delete**), then **Public link**.
2. In **Public links**, choose how long it lasts in **Expires after**.
3. Turn on **Allow download** if people may save the file. Without it the link is view only.
4. Choose **Create link**, then **Copy**, and send the link.

![Public links for a file](images/member/public-link-dialog.png)

The list shows each link's expiry, **View only** or **Can download**, how many times it was opened and who made it. A link always shows the file's latest version and uses your organization's own domain if it has one.

To stop a link, choose **Revoke**. It stops at once and can't be turned back on. Anyone opening a revoked, expired or unknown link sees **This link isn't available**.

A public link to a PowerPoint file opens straight into Present. Visitors can download the file only if the link allows it; leaving Present shows the file page, with a **Present** button to start again.

![What a visitor sees: the file with the organization's branding](images/member/public-link-page.png)

## Find your Pages

From 26.1229.1, choose **Pages** in the left rail, on the web or in the Windows app. It lists every Page you can open: those made for you in this project, and those shared with you from any project. Type in **Search pages** to search by title. **All Pages** and **Browse Pages** on **Home** open it too. This list and page groups aren't in the Android app.

![Pages in the left rail](images/member/pages-in-rail.png)

### Find people when you share

From 27.101.1, when you share a Page, or add people to a project or a workstream, type part of a name or email under **Add people**. Choose people from the list, up to 20 at a time, then add them together.

- **Has access** marks people who already have it.
- To share a Page or project with someone outside the organization, type their full email address. It's marked **External** before you add it. A workstream takes only people already in its project.
- Guests find only people in the projects they belong to.

### Page groups

1. On **Pages**, choose **New group**, or use the groups menu beside a Page to add it to a group or make a new one. A Page can be in several groups.
2. Choose a group at the top to see only its Pages.
3. Use the menu beside a group to rename it (**Rename group**) or delete it (**Delete group**). Deleting a group never deletes its Pages.

Only you see your groups, and each project has its own, up to 100. Putting a Page in a group doesn't share it. If you leave a project, your groups there are deleted.

![Page groups](images/member/pages-groups.png)

### Pages shared with you

Open the account menu (your initial at the bottom of the sidebar) and choose **Pages shared with you** to see the Pages other people have shared with you directly.

From 26.1218.4, the list explains that Pages made in a project aren't listed there: "Pages created inside a project live in that project's Pages. This list shows only pages shared with you directly." Choose **Go to your projects** to open a project and find its Pages. With nothing shared yet, you see "No pages shared with you yet."

## Present a presentation or Page

1. On a PowerPoint (.pptx) file card in a chat, or on the file in **Artifacts**, choose **Present**.
2. Move between slides with the arrow keys, Space or a swipe, or pick one from the thumbnails. The counter at the bottom shows where you are, for example **3 / 12**; the grid button next to it shows all slides.
3. Use the buttons at the top right for **Full screen**, **Download** and **Exit presentation**. Esc also exits.

For a Page, choose **Present** at the top right. A Page built as slides shows one slide at a time, without the chat or editing tools; ask an agent for "a page as slides" to get one. In a Page's **Share** menu, **Copy Present link** copies a link that opens straight into Present.

![Presenting a PowerPoint file](images/member/present-pptx.png)

Some PowerPoint content isn't shown: SmartArt, animations, embedded fonts and charts other than bar, line, area and pie. If a file can't be shown you see "This presentation couldn't be opened." or "This file isn't a PowerPoint presentation AgentZ can show." On Android, tap **Present** on a Page; the back button exits.

## Work in workstreams

1. Open **Streams** in the left rail; the page is called **Workstreams**. Public workstreams in your organization and the workstreams you belong to are listed.
2. Choose **New** to create one. Give it a name, choose **Public** or **Private**, add teammates and agents, and choose **Create workstream**. You become an owner.
3. Use the workstream's **Chat**, **Board** and **Knowledge & Artifacts** tabs. In **Knowledge & Artifacts**, workstream members add files and links; choose **Share to project** to share one with the whole project.
4. On **Team**, an owner can choose **Make owner** or **Make member** for anyone. All owners have the same rights.
5. To leave, choose **Leave workstream**. The last owner must make someone else an owner first.

![A workstream's Knowledge & Artifacts tab with Share to project](images/member/workstreams.png)

### A workstream's chat

From 26.1223.1, a workstream's **Chat** tab works like any chat: type **@** to pick one of the team's agents, answer cards in place, and choose **Stop** to stop an agent that's working. **Open full chat view** opens the same chat full size for the workstream's members. Tickets agents create in a workstream's chat belong to that workstream's board. If one piece of work would reach more than five agents, you're asked first, for example "Let Nora reach more than 5 agents?". Approving lets the rest of that work reach more agents without asking again.

![A workstream's Chat tab with the team's agents](images/member/workstream-chat-tab.png)

![Nora working in a workstream's chat, with Stop](images/member/workstream-chat-running.png)

![Let Nora reach more than 5 agents?](images/member/approval-agent-reach.png)

![A ticket created from a workstream's chat](images/member/workstream-ticket.png)

### Private workstreams

From 26.1223.1, a private workstream is for its members only:

- Only its members see its chat, alerts and unread counts. Admins who aren't members can read it, but can't post, call or approve.
- You can't add people to the chat itself; change the workstream's members on **Team** instead.
- To switch, an owner chooses **Make private** or **Make public** on **Team** and confirms. Making it private: "Only its members will see it from now on. Anything already saved or copied elsewhere stays where it is." Making it public: "Everyone in the Project will be able to read this workstream's whole chat history."
- Anything its work sends outside the workstream, such as an email, a message or a shared file, waits for a card that only a workstream member can allow, every time, whatever the approval settings. The card says "These cards cover what the agent sends with its email, chat, posting, file sharing, form and connector tools. They don't cover its computer, shell, web fetches or browsing."
- Its tickets, routines and helper conversations stay with its team. From 27.101.1, an agent working for someone outside the workstream can't find its chat or routines for them. Its agents' to-do lists and computers aren't separate: see [Use a separate agent for private work](#use-a-separate-agent-for-private-work).

![Send outside the private Launch workstream? A card only the workstream's members can allow](images/member/approval-outbound-card.png)

![Make Launch private?](images/member/workstream-make-private.png)

### What happens when a workstream is deleted

From 27.101.1, a workstream's chat, with its messages and files, stays until the workstream itself is deleted. Deleting one of its agents leaves the chat in place, and the chat can't be archived or deleted on its own. The chat works for its people even with no agent left. A line above the message box then says that no agent is here to reply.

Files in a private workstream open only for its members, your organization's owners and admins, and Super Admins, until someone shares them with the project. When an admin who isn't a member uses one, the activity log records it.

When a private workstream is deleted, files made or sent in its chat are deleted with it. A file added to the workstream stays, but only the person who added it, owners, admins and Super Admins can open it. If that person had already left the workstream, only the admins can. Files already shared with the project stay shared.

Work under way in its chat stops, and routines made there are deleted. The warning says how many. That number can include other people's routines in conversations you can't open.

![Delete a private workstream: what goes and what stays](images/member/workstream-delete-warning.png)

Its tickets stay too, but each opens only for owners, admins, and these people if they could already open it: the person who created it, the person its agent works for and anyone mentioned on it. Phone alerts about these tickets say "Private chat", or only the ticket's number for a mention.

If you leave the project or are removed from it, you can no longer open the files and tickets kept from its deleted private workstreams. Only admins can, even if you come back later.

### Where agents' answers come from

From 26.1223.1, agents say where knowledge comes from: **Organization**, **Project** or **Workstream:** and the workstream's name. In a workstream's chat, its own knowledge comes first. A private workstream's knowledge is used and named only in its own chat and its tickets, for agents on its team. Elsewhere, an agent that finds nothing may say "If this belongs to a private workstream, ask me in that workstream's chat."

## Use the Board

Each project has a **Board** (in the rail on the far left) where you and your agents keep tickets: pieces of work, each with a type, an owner, a status and a priority. Tickets are owned by agents, not people: you open a ticket and give it to an agent, and that agent does the work. Each workstream also has its own board (**Workstreams**, open a workstream, then its **Board** tab), which shows only that workstream's tickets.

Tickets are numbered with the project's prefix, for example CS-12 in a project called Customer Support. Projects that already had tickets keep their prefix, for example RAK. Use the view menu at the top right to switch between **Kanban**, **Table** and **Progress**.

### Give an agent a ticket

1. Open **Board** and choose **New ticket**. You need at least one agent in the project ("Add an agent first, then give it tickets to work through.").
2. Enter a **Title** and a **Description**.
3. Choose the agent under **Owner**. From 26.1231.1, it lists every agent in the project you can chat with, not only your own. In a private workstream, it lists only the agents on that workstream's team. The first is picked to start with. If there are none, you see "There are no agents you can assign in this project." and **Create** stays off.
4. Choose the **Priority** and the **Type** (see below).
5. Choose **Create**.

![New ticket with Owner, Priority and Type](images/member/board-ticket-new-type.png)

The owner agent starts working on the ticket by itself; you don't need to message it. It reads the ticket, keeps its progress in the ticket's comments and updates the **Status**. Guests can't give tickets to agents.

#### Whose access the agent uses

From 26.1231.1, an agent working on a ticket uses the access of the person who gave it the ticket, never its owner's. That means that person's connected accounts, private memory, approvals and usage. Under **Owner**, the ticket says whose access it uses, for example "Works with your access." or "Works with Aoife Byrne's access."

- If it's your own agent, it works as before, and if it needs you, it asks in its chat. Choose the chat icon next to **Owner** (**Chat with** the agent's name) to follow along.
- If it's someone else's agent, it works in your own private chat with that agent, named after the ticket (for example CS-12). Choose the chat icon next to **Owner** (**Open your chat with** the agent's name **for this ticket**) to follow the work and answer its approvals there. On Android, tap **Open your chat with** the agent's name **for this ticket** under the ticket's title.
- Everyone who can open the ticket sees whose access it uses and what the agent posts on the ticket. Agents are told to keep private details in the chat, not on the ticket.
- The agent's computer and its files are shared by everyone who uses that agent, just as in chat.
- An agent never uses its owner's email, inbox, calendar, phone calls or the owner's own computer for anyone else's ticket.

#### What starts the agent

Only the person whose access the agent uses can start it: by giving it the ticket, commenting, or restoring an archived ticket. Anyone else's comments and edits stay on the ticket, and the agent reads them the next time it works on it. A ticket that is **Done**, **Won't do** or archived starts no one.

To take the work over, change **Owner** to a different agent. The earlier work stops, and the new agent works with your access. On a workstream's board, the quick **Add task** row works the same way.

If the person can no longer use the agent (for example they leave, become a guest or lose access to a private workstream), its work stops, the ticket loses its owner and a comment says why. Give the ticket to an agent again to carry on. If a ticket still names an agent but nobody's access is stored, it says "This agent isn't working on the ticket." Choose **Start with my access** to start it with yours. From 26.1231.1, it's on the Android ticket screen too.

From 26.1223.1, an agent working a ticket can ask a teammate agent for help. The question and the reply are posted as ticket comments, and the reply wakes the ticket's owner to carry on, without anything landing in anyone's main chat. From 26.1231.1, a comment wakes the owner agent only when it comes from the person whose access it uses, and not while it's already working. Each ticket allows up to 6 such requests and 8 wake-ups.

#### Files on a ticket

From 26.1231.1, a ticket made from a Teams file lists it under **Files**. Everyone who can open the ticket can download it: choose the file's name. On Android, tap a file under **Files**. An image or video is saved to Photos ("Saved to Photos"), and any other file opens the share sheet, so you can save it or send it to another app.

The agent that has the ticket opens the file on its computer only while it works on that ticket. The agent's computer is shared by everyone who uses that agent, so other people and agents using it can open the copy while it's there. The copy is removed when the agent's run ends.

### Follow an agent's progress

From 26.1218.6. While an agent works on a ticket, it keeps a checkpoint of where it is: what's done, what's left and what it does next. If its work is cut short (a long task, a restart), it picks up from the checkpoint instead of starting over. It doesn't repeat an action whose outcome it couldn't confirm, it can't mark a ticket done while steps are left, and if it can't go on it stops as blocked, with a reason and a next step.

- **On the ticket card:** the card shows one progress note, named for the agent so it isn't confused with the ticket's column: **Agent working**, **Agent stalled**, **Agent blocked** or **Agent done**, then how many steps are done and left (for example "3 done, 2 left") and **Updated** with the time. **Agent stalled** means nothing has run on it for over a day ("It won't restart by itself.").
- **In the ticket:** open the ticket to see its **Progress** section. **Next:** or **Blocked:** with the detail shows only if you can see the chat the task came from.
- **If the agent asks you:** when the task is yours and the agent couldn't tell whether an action went through, the ticket asks "Did this happen? The agent couldn't tell, and won't try again until you say." Choose **It happened** or **It didn't happen**. Your answer doesn't restart the task. If it can't be saved, you see "Could not save your answer. Try again."

![A ticket card with its progress note](images/member/board-progress-card.png)

![A ticket's Progress section asking Did this happen?](images/member/ticket-progress.png)

#### The Progress view

To see every delegated ticket at once, open the view menu at the top right of the Board (it shows **Kanban** or **Table**) and choose **Progress**. It lists **Agent**, **Ticket**, **Agent status**, **Last update** and **Next step**. A notice at the top counts the tasks that need attention, for example "1 task needs attention. Nothing restarts it automatically." The view has no restart button: to get a stalled task moving, message the agent or change the ticket.

- A next step you can't see reads **Shown to people in the chat**; a finished task reads **Nothing left**.
- A task without a ticket shows as **A task in chat**; one on a ticket you can't open shows as **A ticket not shown**.
- If there's nothing to show, you see "No progress you can see from the last 30 days. Progress shows for tickets and chats you can open."
- On a phone, the agent and time fold under the ticket.
- From 26.1218.7, the Android app shows the same note under each ticket on the **Board** tab. Tap **Progress** in the Board's toolbar for the **Progress** screen, with the same notice and **Blocked:** or **Next:** lines; tap a task to answer **Did this happen?** with **It happened** or **It didn't happen**.

![The Board's Progress view](images/member/board-progress-view.png)

![Progress notes on the Android Board](images/member/android-board-progress.png)

![The Progress screen on Android](images/member/android-progress-view.png)

### See a ticket's status changes

From 26.1229.1, open a ticket and choose **Status changes** to see its last 20 status changes, with who made each one and when. The list starts with the first change after the update.

![A ticket's Status changes](images/member/board-status-changes.png)

If an agent's progress note says it is done but the ticket is still open, the ticket says "The agent finished, but the ticket is still" and its status, with **Mark done**. Choose it to close the ticket. Nothing closes it automatically. An agent can't reopen a ticket that is **Done** or **Won't do** by accident.

### Choose a ticket type

Every ticket has a **Type**, shown as a small badge on cards and in the table's **Type** column. **Task** is the default, and tickets made before types existed are Tasks. Pick the one that best describes the work:

| Type | Use it for | Example |
| --- | --- | --- |
| **Task** | Anything that isn't one of the others | "Draft the March newsletter" |
| **Bug** | Something that is broken or wrong | "The export leaves out the last row" |
| **Feature** | A new capability that doesn't exist yet | "Add a weekly summary email" |
| **Request** | Something a person asked for | "Finance asked for the Q4 supplier list" |
| **Question** | Something to find out and answer | "Which contracts renew in January?" |

Agents follow the same rules. When an agent opens a ticket itself, it sets the type: bug for something broken, feature for new capability, request for something a person asked for, question for something to answer, and task for anything else. An agent can also change a ticket's type later, for example when a question turns out to be a bug. You can change it too, under **Type** in the ticket.

### Find tickets

The bar above the tickets narrows what you see. Combine as many filters as you like:

- **Search tickets**: words in a ticket's title or description.
- **Assigned agent**: the owner agent, or **Unassigned**.
- **Workstream**: the workstream a ticket belongs to, or **No workstream**. This filter is on the project's main Board only; the table there also has a **Workstream** column.
- **Opened by**: the person or agent that opened the ticket. People are listed first, then agents.
- **Status**, **Priority** and **Type**.
- Dates: **Any time**, **Today**, **Last 7 days**, **Last 30 days** or **Custom** (with **From** and **To**). Once you pick a range, choose **Created** or **Updated** next to it.

A filter with one value reads, for example, **Type: Bug**; with more, it shows how many, such as **Workstream** 2. The count at the right says how many tickets match, for example **3 tickets**. From 27.101.1, **Reset filters** clears the search, the filters and the dates in one click, and they stay cleared. With no matches you see "No matching tickets".

![The Board in Table view filtered by two workstreams and two types, with the Workstream column](images/member/board-filters.png)

![The Board filtered by Created dates with Custom, From and To](images/member/board-custom-dates.png)

AgentZ remembers your filters for each organization, and a workstream's board keeps its own. The filters are also in the page's link, so you can send a colleague a filtered view.

On a narrow window, the filters fold behind **Filters**, which shows how many are set, for example **Filters (2)**.

![The filters open on a narrow window, Filters (2)](images/member/board-filters-narrow.png)

Tickets in a private workstream you're not a member of don't appear anywhere: not on the Board, in search or in the counts, and your agents don't see them either. If you join the workstream, you see its tickets, including earlier ones. If you leave or are removed, you no longer see them, even those you opened. Organization owners, admins and Super Admins see every ticket.

### A workstream's board

A workstream's **Board** tab shows only that workstream's tickets, with the same filters except **Workstream**. Add a ticket from the row at the top: type it in **Add a task to this workstream…**, pick an agent and choose **Add task**. From 26.1231.1, you can pick any agent in the project you can chat with; the workstream's own agents come first. In a private workstream, only the agents on its team are offered. The agent works with your access, as on the main Board (see [Whose access the agent uses](#whose-access-the-agent-uses)). **Kanban** or **Table** sits in the same row, and the table has the same batch archive. **Open full Board** opens the project's main Board, already filtered to this workstream.

![A workstream's board in Table view, with one ticket selected](images/member/workstream-board.png)

### Archive tickets

Archiving takes a ticket off the Board without deleting it. **All on board**, **Open tickets** and **Archived** at the top right choose which tickets are listed; restore an archived ticket from **Archived**.

To archive one ticket, open its **…** menu and choose **Archive ticket** (or **Restore ticket** in **Archived**).

To archive several at once:

1. Switch to **Table**.
2. Tick the tickets, or tick the box in the header (**Select all shown**) to select every ticket the filters show.
3. In the bar that shows, for example, **3 selected**, choose **Archive** (**Unarchive** in **Archived**). **Clear** drops the selection.
4. Confirm with **Archive** in **Archive 3 tickets?** ("Archived tickets leave the board. You can restore them from Archived.").

![Four tickets selected in the table, with Archive and Clear](images/member/board-batch-selected.png)

![Archive 3 tickets?](images/member/board-batch-archive-confirm.png)

You see, for example, **3 tickets archived** or **3 tickets restored**.

Your organization decides who can archive and restore tickets, and the same rule applies to agents:

- **Anyone who can see the board** (the default): you and your agents can archive any ticket you can see.
- **Admins and the ticket's creator**: you can archive the tickets you opened yourself. An agent can archive only the tickets it opened, not the ones you opened for it.
- **Admins only**: only organization admins can archive. Agents can't archive at all.

A ticket you can't archive has its tick box turned off, and **Archive ticket** is greyed out, with "Your organization limits who can archive and restore tickets." You can still set the ticket to **Done** or **Won't do**, which always works.

If some tickets in a batch can't be archived, the others are archived and you see, for example, **2 tickets weren't changed** with the reason, such as "Only admins and the ticket's creator can archive or restore it in this organization." or "Only admins can archive or restore tickets in this organization." The tickets that weren't changed stay selected.

### The Board on Android

From 26.1218.4, the Android **Board** tab works like the web Board:

1. The chip at the top right chooses **All on board**, **Open tickets** or **Archived**. Pull down to refresh.
2. Type in **Search tickets** to search titles and descriptions. The count under the toolbar shows how many tickets match, for example **6 tickets**.
3. Tap **Filters** to open the filters sheet. It has the same groups as the web: **Assigned agent** (with **Unassigned**), **Opened by**, **Workstream** (with **No workstream**, on the main Board only), **Status**, **Priority**, **Type**, and a date range (**Any time**, **Today**, **Last 7 days**, **Last 30 days** or **Custom** with **From** and **To**) on **Created** or **Updated**. Tap **Done** to close it, or **Clear filters** to remove them all. With filters set, the button shows **Filters (1)** and so on. Your filters are remembered.
4. Long-press a ticket for its menu. **Type** changes the ticket's type, and **Archive ticket** (or **Restore ticket**) archives it. If your organization doesn't let you, **Archive ticket** is greyed out with "Your organization limits who can archive and restore tickets."
5. To archive several tickets, tap **Select**, then tap the tickets or **Select all shown**. The bar shows, for example, **2 selected**. Tap **Archive** (**Unarchive** in **Archived**) and confirm in **Archive 2 tickets?**, or tap **Clear** or **Cancel**. If some tickets aren't allowed, the others are archived and you see, for example, **1 ticket wasn't changed** with the reason.

![The Board on Android filtered to one ticket, with Filters (1)](images/member/android-board-filtered.png)

![The Filters sheet on Android](images/member/android-board-filters-sheet.png)

![A ticket's menu on Android with the Type choices](images/member/android-board-type-picker.png)

![Two tickets selected on Android, with Select all shown, Archive and Clear](images/member/android-board-selecting.png)

![Archive 2 tickets? on Android](images/member/android-board-archive-confirm.png)

On a workstream's board, the agent buttons for a new ticket show the agents you can give it to, with the workstream's own first; a private workstream shows only its team. With none, you see "There are no agents you can assign in this project." An empty board says "No tickets yet" ("Tickets your agents open show up here."); with filters on, "No matching tickets" ("Try another filter.").

## How agents see you

From 26.1218.6. Agents in your organization know your job title, departments and manager, which your organization's admins keep up to date, plus a name and a short note that only you write. They use them to address you and to send a topic to whoever owns it.

1. Open your account menu (bottom left) and choose **How agents see me**.
2. Under **Preferred name**, enter the name agents should call you.
3. Under **Brief**, write what you work on, how you like to work and what agents should know.
4. Choose **Save**.

From 26.1218.7, on Android, open the account menu and tap **How agents see me**. Edit **Preferred name** and **Brief**, then tap **Save**.

**Job title**, **Department** and **Manager** show read-only (**Not set** if empty) ("Your organization's admins keep these up to date."). Agents see your profile only in your organization's chats, not in chats with people outside it. A title, department or lead mark grants no permission or approval.

![How agents see me](images/member/how-agents-see-me.png)

![How agents see me on Android](images/member/android-how-agents-see-me.png)

## Let agents use your computer

Agents can run commands and use apps on a Windows computer that has the AgentZ app.

1. Install and sign in to the Windows app.
2. In the app, open **Settings → Computers**. Under **Your devices**, turn on **Let agents use this computer**, and confirm **Allow agents to use this computer?**
3. The computer shows as **Connected** while the app is running.
4. In a chat, ask your agent to do something on your computer. It asks before it first uses each app or runs its first command in a project; **Allow in this project** covers the rest of that project. Risky commands, such as deleting files or sending data away, always ask with **Allow once**.

![Your devices in Settings, Computers](images/member/computers.png)

![An agent asking to run a command on your computer](images/member/computer-approval-card.png)

Your agents use your computer only in chats you start with them, never from routines or other people's messages.

### Let a colleague's agent use your computer

1. In **Settings → Computers**, on your computer, turn on **Let other people's agents use this computer when I ask**.
2. Chat with the colleague's agent yourself and ask it to use your computer. It works only in your own chat with that agent, and every action asks you first; **Allow for this task** covers the rest of that task.
3. Agents that used your computer are listed under the device. Choose **Stop letting this agent** to stop one.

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

On Android, **Vault** is in your account settings for members too, with the same **Personal**, **Project** and **Organization** switch and **New item**. Long-press one of your personal items for **Move to project vault** or **Move to organization vault**, then confirm with the button that names the vault, for example **Move to Northwind**. In a personal organization there is no organization vault, so only **Move to project vault** is offered.

![Android Vault: a personal item's menu with Move to project vault and Move to organization vault](images/member/android-vault-move.png)

![Android: confirm moving an item to the Project vault](images/member/android-vault-move-confirm.png)

![Settings → Vault with Personal selected](images/member/vault-personal.png)

![The Project vault, read-only for a member](images/member/vault-project-read-only.png)

![Moving a personal item to the organization vault](images/member/vault-move-confirm.png)

### Workstream vault

From 27.101.1, a workstream can have logins and keys of its own. Agents use them only while working in that workstream: in its chat, or on its tickets. An agent's main chat doesn't count.

- **Who sees them:** people who can see the workstream see the items' names, never the values. A guest must be a member of it.
- **Private workstreams:** the organization's owners and admins see the item names there too. While a private workstream has items, only people who manage its vault can make it public.
- **Archiving** the workstream stops its items being used. **Deleting** it deletes them, after the warning "The logins and keys saved in its vault are deleted with it. This can't be undone."

![Settings → Vault with the Website workstream selected](images/member/vault-workstream.png)

## Use skills

From 26.1231.1, your organization can give agents skills: written instructions for one kind of work, such as reviewing a contract or drafting a job advert. You don't need to name a skill. The agent sees each skill's name and its **When to use this skill** line, and opens the full skill when your request matches.

- **See which skill was used:** a run that followed one of the organization's skills shows one line under its last message, for example "Used skill: Contract review", or "Used skills:" with several names. A ticket shows the same for all the work on it.
- **Choose a skill yourself:** type **/** at the start of a message and choose the skill. The list shows only the skills the agents there can use.
- **Name a skill in a routine:** in a routine's instructions, write **@** and the skill's name, for example "Every Monday, use @Contract obligations and dates on the new contracts". When the routine runs, the agent follows that skill. A routine in your own chat with the agent can name your own skills, the organization's skills that agent can use, and the built-in ones. A routine in a group chat or on a ticket can name only the organization's skills and the built-in ones. A name the agent can't use is left as plain text.
- **If it used the wrong skill or none:** ask again and say plainly what you want, or choose the skill with **/**. If it keeps happening, tell an admin. They can make the skill's **When to use this skill** line clearer (see [My agent didn't use the skill](org-admin-guide.md#my-agent-didnt-use-the-skill)).
- **Which agents have a skill:** an agent's settings list **Organization skills this agent can use**.
- **Guests:** guests on a Project don't get the organization's skills. Their **/** list shows only their own skills and the built-in ones.

Choosing a skill is the model's judgement, so check the reply shows the skill you expected. In our tests, the right skill opened every time in 100 runs with made-up documents, on two models, but results depend on the model and on the skill's **When to use this skill** line. A skill doesn't make the result final: check the result, and have a qualified person check anything legal.

### Your own skills

Your own skills are in the account menu (your avatar at the bottom of the sidebar), under **Skills**. From 26.1231.1:

- Your own skills are used only for requests you start yourself, in your own chats. They're no longer used in group chats, on tickets, or in replies to people outside the organization, such as webhooks.
- If your organization has a skill with the same name set to **Always use**, the agents that have it use the organization's skill, not yours. Your skill's page says "Agents use your organization's skill with this name instead, because it is set to Always use. Rename yours to use both."
- If an admin turns an organization skill off, agents stop opening it at once, even in a run that has started.

### Skills on Android

On Android, runs show the **Used skill** line in the same way, and you can type **/** in chat to choose a skill. Your own skills are under **More → Skills**.

## Teach an agent a task

From 27.101.1, members can teach an agent a task by showing it. Until now only admins could. It works on the web and in the Windows app, in your organization's projects. Guests can't teach.

1. In the agent's chat, choose its name in the header to open its panel. Under **Computer**, choose **Open**, or **Wake** if it's asleep.
2. Choose **Take control**, then **Teach a task**. Describe the result, for example "Export this week's list and save it in the shared folder".
3. Choose **Start recording** and do the task on the agent's screen. The agent watches and doesn't act. Other work it was doing stops.
4. Type passwords with **Protected input**, so they aren't recorded.
5. Choose **Stop teaching**. The agent posts a card with the steps it learned. Correct anything that's off, then choose **Save skill**.

**Who can use it.** The card says "Who can use it: only you. An admin can share it." The agent uses the task only when it works for you. An owner or admin can choose **Share with everyone** on the card; then it works for everyone in the project. If you edit a shared task, it goes back to only you until an admin shares it again.

Good to know:

- While someone is teaching an agent, others see "Someone is teaching this agent. You can send a message when they finish."
- Others in the project can see an unshared task's name if you add it to a routine or ask for it in a shared chat, but not its steps. Admins can see all of it.

## Your personal keys and tools

Your own skills, tool servers, installed tools and their sign-ins, your personal vault items and your own model keys stay yours.

1. Your skills, tool servers, installed tools and their sign-ins are used only for requests you start yourself. They are never used in group chats, even when you ask there, or for a teammate's request.
2. Your own model keys are used for your own requests and for schedules and routines you created. They are never used for anyone else's request or in group chats.
3. When one of your agents messages another of yours as part of your own request, that counts as your request, so your keys and items can be used. A message that starts from a teammate's request or in a group never does.
4. In an organization shared with others, replies in team chats and knowledge building use the organization's models, not anyone's own key.
5. In a personal project, a setting that lets members use the project owner's model keys still works. It doesn't apply in an organization's projects.

## API keys and AI apps

You can reach your agents from your own scripts and from other AI apps. A key acts as you: it can use the agents you can use, and nothing else in your account.

From 27.101.1, your organization decides whether members can use API keys, and **it's off until an owner or admin turns it on**. A key you already have, or an AI app you signed in to AgentZ, stops reaching the organization's agents until then. It isn't deleted, and works again once the setting is on. Owners and admins can always use theirs. Guests never can. While it's off you see "Your organization has turned off API keys".

### Create a key

1. Open **Settings → General** and find **API keys**.
2. Choose **Create key** and give it a name.
3. Confirm it's you. The key is shown once. Copy it now and keep it as safe as a password.

To stop everything that uses a key, delete it in the same place.

### Use your key

Your organization needs a working model first. There are three ways to connect. In each example, replace `platform.agentz.network` with the address you open AgentZ at, `YOUR_KEY` with your key, and `Research` with the name of an agent you can use.

| What you have | Address |
|---|---|
| An app or script made for OpenAI | `https://platform.agentz.network/api/v1` |
| A script that starts longer jobs | `https://platform.agentz.network/api/v1/tasks` |
| An AI app that connects to MCP servers | `https://platform.agentz.network/api/mcp` |

#### An app or script made for OpenAI

Enter the address as the base URL, your key as the API key, and an agent's name as the model. To try it from a terminal:

```bash
curl https://platform.agentz.network/api/v1/chat/completions \
  -H "Authorization: Bearer YOUR_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "Research", "messages": [{"role": "user", "content": "What changed on our pricing page this week?"}]}'
```

The agent's answer is in `choices`, under `message` and `content`. The call waits until the agent finishes, for up to 15 minutes. To list the agents you can use, open `https://platform.agentz.network/api/v1/models` with the same `Authorization` header.

#### A script that starts longer jobs

Start a task:

```bash
curl https://platform.agentz.network/api/v1/tasks \
  -H "Authorization: Bearer YOUR_KEY" \
  -H "Content-Type: application/json" \
  -d '{"bot": "Research", "input": "Summarize what changed on our pricing page this week"}'
```

The answer has the task's `id`. Use it in place of `TASK_ID` to read the result:

```bash
curl https://platform.agentz.network/api/v1/tasks/TASK_ID \
  -H "Authorization: Bearer YOUR_KEY"
```

`status` is `working`, `needs_input`, `completed`, `failed` or `cancelled`. The agent's answer is in `output`.

#### An AI app that connects to MCP servers

If the app can sign in, add `https://platform.agentz.network/api/mcp` as an MCP server and sign in to AgentZ when it asks. If it takes a configuration file, use your key:

```json
{
  "mcpServers": {
    "agentz": {
      "type": "http",
      "url": "https://platform.agentz.network/api/mcp",
      "headers": { "Authorization": "Bearer YOUR_KEY" }
    }
  }
}
```

The app can then list your agents, start a task, read it and send a follow-up. A follow-up to a task that has already finished starts a new task, and the reply gives the new task's id.

### If a call is refused

A refused call returns an error code and a message:

| Code | What it means | What to do |
|---|---|---|
| 401 | The key is wrong or was deleted | Check the key, or create a new one |
| 403 | "Your organization has turned off API keys" | Ask an owner or admin to turn on **Members can use API keys** |
| 429 | Too many requests in a minute | Wait, then try again |

For example, a task refused by your organization's setting returns this:

```json
{
  "error": {
    "message": "Your organization has turned off API keys. Ask an owner or admin of the organization to turn on Members can use API keys",
    "status": 403
  }
}
```

While the setting is off, the organization's agents are also missing from the list of agents.

Good to know:

- What you send goes into your own chat with the agent, so you can watch it and step in.
- If the agent needs an approval, give it in AgentZ. An app or script can't approve for you.
- Each key can make 60 requests a minute, unless your server's operator changed that.
- To disconnect an AI app you signed in, open **Settings → General → MCP clients**.
- Keys and signed-in AI apps stop when your account expires.

## Connect your own app accounts

1. Choose **Connect apps** at the bottom of the sidebar. In an organization project, **Connected apps** notes "Organization admins manage the apps shared in this project. You can connect your own account only for apps they opened to members." It lists any apps **Installed by your organization**, then **Apps**, with one row per app your organization offers.
2. Each row shows how the app works for you:
   - **Organization: Connected (shared)**: your organization's account is connected.
   - **Your account:** with **Connect**, or with your account, for example `ada@northwind.test`, and **Disconnect**.
   - "Your agents use your account." or "Your agents use the organization's account."
3. Choose **Connect** and sign in to use your own account. **Disconnect** removes only your connection.

Each app row has a small badge for where it comes from: the apps catalog's name (for example **Composio**), **Built-in** for an AgentZ integration, or **MCP server**. The **Connect apps** picker shows the same badges on apps whose source it knows.

You only see apps that work. If **Apps** is empty ("None yet."), ask your admin to add apps.

![Connected apps: GitHub (Composio) on the organization's account, Linear (MCP server) to connect, Notion (Built-in) on your own account](images/member/connected-apps-rows.png)

![The Connect apps picker with Built-in and Composio badges](images/member/connect-apps-source-badges.png)

On Android, open **More → Integrations**. Apps your organization installed are under **Installed by your organization**. Under **Apps**, each app has the same lines, with **Connect** or **Disconnect**. With no apps, it shows **No apps yet**. Each app has the same source badge as on the web.

![Aoife's Integrations on Android in the Sales project: the organization's Issue tracker and her own Team wiki, each marked MCP server](images/member/android-member-apps.png)

### Which apps your agents and workstreams can use

From 26.1231.1, your organization can limit an app account to some departments, agents or workstreams, under **Agents that can use this**. An agent can use only the apps it's allowed. If it isn't, it says the app isn't available to it. Ask an admin if you need it.

- **See an agent's apps:** the agent's settings list **Apps this agent can use**, with the reason for each, for example "Chosen through its department, Finance" or "Only for work in" a workstream.
- **Workstreams:** an app chosen for a workstream works for work in that workstream, not in the agent's main chat. One exception: when the agent's owner assigns it a ticket in a workstream that isn't private, it can use that workstream's apps while it works on the ticket. If you type an answer to its question during that run, it can't use them for the rest of the run, and says why. Choosing one of its options or approving an action is fine.
- **The note:** an organization account can have **What agents should use this for**, a short note agents read to decide when to use it.
- **Your own accounts:** for an app you connect yourself, choose **Agents** on its row to limit which of your agents use it. If your organization also limits the app, you can only narrow that ("Your organization also limits this app to"), never widen it.

#### App access on Android

On Android, agents use the same apps as on the web. In **More → Integrations**, an account shows **Agents that can use this** and its note. If you can change who uses an account, such as one you connected yourself, choose **Change agents**.

## Share an app account with chosen people

In an organization, you can let chosen colleagues use an app account you connect, such as your Gmail, for apps that support it, or an MCP server you added.

1. Open **Integrations**, choose the app, and choose **Connect**. For an account you already connected, choose **Share** or **Edit people** on its row.
2. Under **Available to**, choose **Just me**, **Chosen people** or your organization's name.
3. For **Chosen people**, tick names under **People**. Use **Filter by name or email** to find someone.
4. To limit the account to some projects, tick **Only in these projects** and pick the projects.
5. Choose **Connect**, or **Save** when you edit an existing account. To make the account yours again, choose **Stop sharing**.

"They can use it in their own chats, and in group chats only when everyone there is on this list. Only you can change the list, reconnect or remove it."

![Connect Gmail with Available to set to Chosen people](images/member/chosen-people-picker.png)

Each account row says who it comes from: **Shared by** and the person's name (or **Shared by a teammate**), **Organization**, or **Shared with chosen people** for one you shared. Choose **Use by default** to make your agents pick that account first; the row then says **Used by default**, and **Stop using by default** undoes it. Agents see the accounts by name, for example "Gmail – mine", "Gmail – shared by" a name, or "Gmail – Organization", with "(default)" after the default one.

![Gmail accounts: one shared with chosen people and used by default, one shared by a teammate, one from the organization](images/member/chosen-people-accounts.png)

If someone shares an account with you, you can use it but can't share it on, change, reconnect or remove it.

On Android, **Integrations** shows the same notes under each account and MCP server: **Shared by** and a name (or **Shared by a teammate**), **Organization**, **Shared with chosen people** and **Used by default**. An account your organization's app account change affected says "Reconnect needed (organization changed its app account)", with **Remove**.

![Integrations on Android: accounts shared by a teammate, and one that needs reconnecting](images/member/android-apps-whose.png)

### Share an MCP server with chosen people

1. Open **Settings → Integrations → MCP servers** and add a server, or edit one of yours.
2. Under **Available to**, choose **Just me**, **Chosen people** or your organization's name.
3. For **Chosen people**, tick names under **People** and, if you want, **Only in these projects**, as for app accounts. Choose **Save**. To make the server yours again, choose **Stop sharing**.

![Add server with Available to set to Chosen people](images/member/mcp-server-chosen-people.png)

![Your server's row: Shared with chosen people](images/member/mcp-server-row-chosen-people.png)

![A server a colleague shared with you: Shared by Aoife Byrne](images/member/mcp-server-row-shared-by.png)

Your server's row says **Shared with chosen people**. People you listed get it automatically, with nothing to turn on. They see it read-only, marked **Shared by** and your name (or **Shared by a teammate**), and their agents see it as the server's name followed by "– shared by" and your name. The server always signs in with your credentials, and your approval rules decide which of its tools need approval. When a listed person's agent asks to use such a tool, the approval card goes to that person, in their own chat, and approves once only: there is no option to always allow it. You never see their prompts. Only you can reconnect the server.

An organization server can be narrowed to chosen people by an admin; it then says **Narrowed to chosen people**.

## Import an agent

You can bring an agent over from OpenClaw, Hermes Agent, Grok Bot, another AgentZ server or another assistant such as ChatGPT or Claude. It becomes a new agent in the project you have open, next to your other agents. In an organization's projects only a Super Admin can import agents; in your personal project you can.

1. On the web or Windows app, open **Settings → General** and choose **Import an agent**. On Android, you can also tap **+** on the **Chats** tab and choose **Import an agent**.
2. Pick where the agent comes from. OpenClaw and Hermes need the agent's folder or a backup of it, so use the web or Windows app for those.
3. For Grok Bot or another assistant, under **1. Send this prompt to your assistant** choose **Copy prompt** and send it to your old assistant. Under **2. Paste the reply**, paste its whole reply, or choose **Choose a file instead**, then choose **Continue**.
4. For an AgentZ agent, choose the export files from that agent's **Export**.
5. In **Review import**, check the **Name** and untick anything you don't want, such as some instructions or memory. Choose **Create**.

Routines come over paused, and the agent asks before it uses an MCP server. The new agent opens with a checklist of anything that still needs you. Your other agents are not changed.

![Send the prompt and paste the reply, on Android](images/member/android-import-prompt.png)

![Review import with Name, Instructions and Memory, on Android](images/member/android-import-review.png)

## Settings provided by your organization

In an organization, your agents use the memory, voice and models your organization provides. **Settings → Memory**, **Settings → Voice** and **Settings → Models** show them read-only, marked "Provided by your organization", or "Set for this project by a Super Admin" when a project has its own.

1. Open **Settings → Memory**, **Voice** or **Models** to see the provider your agents use.
2. If your organization allows it, choose **Use my own key** to connect your own. Your key applies only to your own runs in that organization. Without the button, your own keys don't apply in the organization's projects.
3. If a feature is off, you see a message such as "This organization has no voice set up. Ask a Super Admin." Ask your organization's admin.

![Settings, Memory: provided by your organization](images/member/memory-provided.png)

![Settings, Voice: provided by your organization](images/member/voice-provided.png)

The Android app shows the same in **Settings → Voice**, **Models** and **Memory**.

![Voice on Android: provided by your organization](images/member/android-voice-provided.png)

On Android, a service that isn't set up says to ask your platform administrator, which means the Super Admin.

In your personal project (outside an organization), you connect your own memory, voice and models as before.

## What members can't do

In your organization's projects, only a Super Admin can create, import, configure, clone, archive or delete agents, or change their instructions, models, tools or computer. If you ask your agent to, it answers "Only your platform administrator can change an agent's setup in this organization. Organization admins can change its call instructions in the agent's settings." Your platform administrator is the Super Admin.

Only owners and admins can:

- Transfer agents to a new owner.
- Change other organization setup through chat, such as groups, projects, MCP servers, connected apps, skills and email addresses. If you ask, the agent answers "Only your organization's admins can change this agent's setup — ask an admin."
- Create, rename, colour or delete sidebar sections in an organization's project. You can still move chats between the sections you have.
- Restore or delete an archived group chat in an organization's project.
- Change the shared order of agents in the sidebar. Your own sections and pins are yours to arrange. When you right-click an agent, you see **Mark as Unread**, **Snooze**, **Export chat** and **Delete all my private chats with** and the agent's name.
- Invite people, change models for the organization, or add knowledge sources outside a workstream.

Ask an admin (or, for agent setup, a Super Admin) for these. In **Settings**, members see **General**, **Projects**, **Models** ("Models are provided by your organization"), **Vault** (your Personal vault, with the Workstream, Project and Organization vaults read-only), **Computers**, plus **Tweaks** (called **Labs** before 27.101.1) when the server has optional features to try. Plan limits are for admins.

### See your usage

If your organization's admins share usage with members, **Settings** has **Usage**:

1. Open **Settings → Usage**. The intro says what it covers: "Usage from your own chats, calls and runs, by agent.", or "Usage of every agent in your projects, by agent. Other people's private chats are not included."
2. Pick a **Date range**: **Today**, **7 days**, **30 days** (the default) or **All time**.
3. The cards show **Requests** and **Tokens**, and **Cost** if your organization shows it. The table lists each **Agent** with its **Requests**, **Tokens** and **Cost**. Removed agents show as their name with **(deleted)** or **Deleted agent**, and work not tied to an agent shows as **Other work**.

![Usage from your own chats, calls and runs, by agent, with cost](images/member/usage-own.png)

![Usage of every agent in your projects, including a deleted agent](images/member/usage-all-agents.png)

It never shows which models or keys were used. If nothing was used, you see "No usage in this date range." If usage isn't shared, you see "Your organization's admins have not shared usage with members."

On Android, open **More**. Under **Your usage by agent** (or **Usage by agent** when you see all agents), pick a **Date range** and see the **Total** and each agent's requests and tokens, with cost if your organization shows it. If nothing was used, it says "No usage in this date range." If usage isn't shared, the section says "Your organization's admins have not shared usage with members."

![Your usage by agent on Android, with Date range, Total and each agent](images/member/android-usage-by-agent.png)

![Settings as a member](images/member/settings-member.png)

### Your Personal project

If your organization gives you a Personal project, it starts empty: **No agents yet** ("An agent works for you in chat, on routines and on your computer. Start from a template or describe the one you need.") with **New agent**. Create your own agents there. You choose their models yourself, from any model your organization's key offers, and you see those models even if your organization hides models elsewhere.

You can also give an agent in your Personal project a title, such as "Research assistant". Open the agent's panel, choose **Add a title** under its name, type the title and press Enter. The title shows under the agent's name in the sidebar and the chat header. Choose it again to change it. You can do this wherever you can set the agent up, so not when only a Super Admin sets up agents in Personal projects.

![An empty Personal project: No agents yet, with New agent](images/member/personal-project-empty.png)

AgentZ never adds an assistant to a Personal project. If your organization gives Personal projects only to chosen people, an admin turns yours on or off in **Members**.

If your organization lets only a Super Admin set up agents in Personal projects, **New agent** and agent setup aren't offered there; ask a Super Admin. Agents already in it keep chatting and running.

## Troubleshooting

- **Sign-in sends me to Microsoft or Google and fails**: your account may not be in an allowed group, or your organization's sign-in is not allowed yet. Ask an admin.
- **The app is signed in to the wrong server**: on Windows, choose **Change server** on the sign-in page or **Change AgentZ Server…** (Ctrl+Shift+K), then **Your own server**, and enter your organization's address. On Android, tap **Use your own server** on the sign-in screen.
- **"Too many attempts"**: see [Sign-in limits](#sign-in-limits).
- **The Windows app cannot connect**: check the address starts with `https://` and choose **Check connection** again. Plain HTTP does not pair a computer.
- **"Not paired" under Your devices**: make sure you are signed in to the app on that computer, then turn **Let agents use this computer** off and on, or choose **Retry**.
- **My computer shows Offline**: open the AgentZ app on it and keep it signed in.
- **No dot next to an agent**: it is idle. There is no separate offline state.
- **No bell, but an agent is waiting**: open **Activity** to see **Needs attention**.
- **My agent didn't use the skill**: say plainly what you want, or type **/** and the skill's name. If it keeps happening, ask an admin (see [My agent didn't use the skill](org-admin-guide.md#my-agent-didnt-use-the-skill)).
- **An agent refused to change its setup**: that is expected for members. Ask an admin.
- **A message or run stops with "This organization has no models set up. Ask a Super Admin."** (or the same for voice or memory): your organization has no connection for that service yet, and a key of your own doesn't change that. Ask an admin to contact the Super Admin.
- **"Only the person who owns a private chat can delete it."**: only the person who started a private chat can delete it.
- **A run stops with "Your organization's model connection changed. Try again."**: the Super Admin changed the connection while the run was going. Send the message again.
- **Public links says "Only organization admins can create public links." or "Your organization has turned off public links."**: your organization's rules don't let you create links. Ask an admin to share the file.
- **Sign-in on your organization's domain sends you somewhere else**: you are signed in with an account from another organization. Sign in with your work account there.
- **An agent says "You don't have access to" an app "in this organization"**: the account was shared with chosen people and you aren't on the list, or it is limited to other projects. Ask the person who shared it to add you, or connect your own account.
- **"Could not save who can use this server"**: the list of people for your MCP server wasn't saved. Check your connection and choose **Save** again.
- **Connecting an app says "Apps aren't set up on this server yet. Ask your Super Admin."**: the server has no apps connection yet. Ask your Super Admin.
- **An app account shows "Reconnect needed (organization changed its app account)"**: your organization moved to its own apps account, so your agents stop using that connection. Open the app from **Connect apps** and connect it again. Nothing was deleted.

  ![Reconnect needed on an app's page](images/member/apps-reconnect-needed.png)

- **"This organization hasn't set up apps. Ask a Super Admin."**: your organization has no apps account yet. Ask an admin.
- **I can't add a file to Artifacts**: add it in a workstream, or ask an admin to add it to the project.
