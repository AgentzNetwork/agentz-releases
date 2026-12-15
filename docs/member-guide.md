# Member guide

## Purpose

This guide shows how to use AgentZ day to day: sign in, install the Windows and Android apps, chat with agents, answer their questions and approvals, keep track of what needs you, work with files and projects, share files with public links, present slides, and let agents use your computer. It matches AgentZ 26.1215.1.

## Who it's for

Members of an organization on an AgentZ server. Admins also need the [Organization admin guide](org-admin-guide.md).

## Prerequisites

- Your organization's AgentZ web address, for example `https://app.agentz.network`.
- An invitation from an admin, or a work email on a domain your organization signs in with through Microsoft or Google.

## Sign in

1. Open your organization's AgentZ address in a browser.
2. Enter your work **Email** and choose **Continue**.
3. If your organization uses Microsoft or Google sign-in, AgentZ sends you to that sign-in page. Sign in there as usual. Otherwise enter your **Password**.
4. If you were invited by email, choose the **Join** button (it shows your organization's name) in the invitation email first.

![Sign in to AgentZ](images/member/sign-in.png)

On first sign-in you land in your organization's Space for new people, or the Space your group belongs to.

If your organization has its own address (for example `https://ai.contoso.com`), use that one. Its sign-in page reads **Sign in to** your organization's name and opens Microsoft or Google sign-in straight away, or offers **Continue with Microsoft**, **Continue with Google** and **Continue with email**. Signing in there doesn't sign you in on the server's main address.

![Sign-in on an organization's own domain](images/member/org-domain-sign-in.png)

## Install the Windows and Android apps

Your admin shares download links, usually `https://<your address>/downloads/AgentZ-Setup.exe` (Windows) and `https://<your address>/downloads/agentz.apk` (Android).

### Windows

1. Download and run **AgentZ-Setup.exe**.
2. When the app asks which server to use, choose **Existing instance**.
3. Enter your organization's address in **Server address** (its own domain, if it has one) and choose **Check connection**.
4. Sign in as on the web.

### Android

1. Download **agentz.apk** on your phone and open it. Allow installing from this source if Android asks.
2. On the sign-in screen, tap **Use a custom server** and enter your organization's address (its own domain, if it has one).
3. Sign in as on the web.

Both apps update themselves. The app may show your organization's own name and icon.

## Chat with agents

Your agents are listed in the sidebar, grouped in sections.

1. Choose an agent in the sidebar.
2. Type in the message box and press Enter. Attach files with **+**. Use the microphone to dictate, or the phone and camera icons at the top to call.
3. At the top of the chat, choose **Shared** or **Private**:
   - **Shared**: everyone in the Space sees the chat.
   - **Private**: only you see it. If you leave the Space, private chats are kept for you for 30 days.
4. Right-click an agent for **Mark as Unread**, **Snooze**, **Export chat** and **Clear conversation**.

An agent uses your own connected accounts when you message it, and only you answer the questions it asks you.

## Answer questions and approvals

Agents ask with cards in the chat.

1. **Question cards** offer choices (A, B, C…). Choose one, or type your own answer. Choose **×** to dismiss.
2. **Approval cards** show what the agent wants to do, for example writing a note to another app. Choose:
   - **Allow once**: just this action.
   - **Always allow this tool** (or **Allow in this space**): stop asking for this.
   - **Deny**: the agent does not do it.
3. When an agent uses someone's computer for a task, the card offers **Allow for this task**, which covers that task's other commands and the same app.

![A question card](images/member/question-card.png)

![An approval card](images/member/approval-card.png)

## See what needs you

1. A bell with a number on a section heading in the sidebar shows how many chats in it are waiting on you. A bell appears on each waiting chat too.
2. The bell at the top of the sidebar opens **Activity**. **Needs attention** lists every chat with an open question or approval. Choose one to go to it.
3. To fold the sidebar, right-click any section heading and choose **Collapse all**. Choose **Expand all** to open every section again. A folded section still shows its bell.

![Bells in the sidebar](images/member/sidebar-bells.png)

![Collapse all and Expand all on a section heading](images/member/collapse-all-menu.png)

![Activity: Needs attention](images/member/activity.png)

## Use Artifacts and folders

Files your agents make, and files shared with the Space, are in **Artifacts** (the files icon in the left rail).

1. Open **Artifacts**. Use **Filter by folder** and the type and date filters to find a file.
2. Open a file to preview it, see its versions or download it.
3. Files marked **Knowledge Agent** come from your organization's knowledge sources and are kept up to date from their source. Change them at the source, not in AgentZ.

The Space library is curated by admins: to add or file something there, ask an admin. Your own files go in a project.

If your organization uses the Archive, some files show a badge:

- **Archived**: kept in the organization's Archive. It opens as usual; the first open can take a moment.
- **Waiting to upload**: kept here until the Archive can be reached, then uploaded.
- **Removed from archive**: someone deleted it in the Archive's store. An admin has been told.

If you own a Page, its **Archive** menu can keep a snapshot of it in the Archive. **Archive and retire** also points the Page's public link at that snapshot; **Put link back on live page** undoes this.

If the Archive is briefly offline, a file may show "Temporarily unavailable, retrying. Try again in a moment."

## Share a file with a public link

A public link lets anyone open a file without signing in, for example to send a report to a client. Your organization's admins decide whether members can create them and for how long.

1. Open the file in **Artifacts** and choose **Share** above the preview. On Android, tap **More**, then **Public link**.
2. In **Public links**, choose how long it lasts in **Expires after**.
3. Turn on **Allow download** if people may save the file. Without it the link is view only.
4. Choose **Create link**, then **Copy**, and send the link.

![Public links for a file](images/member/public-link-dialog.png)

The list shows each link's expiry, **View only** or **Can download**, how many times it was opened and who made it. A link always shows the file's latest version and uses your organization's own domain if it has one.

To stop a link, choose **Revoke**. It stops at once and can't be turned back on. Anyone opening a revoked, expired or unknown link sees **This link isn't available**.

![What a visitor sees: the file with the organization's branding](images/member/public-link-page.png)

## Present a presentation or Page

1. On a PowerPoint (.pptx) file card in a chat, or on the file in **Artifacts**, choose **Present**.
2. Move between slides with the arrow keys, Space or a swipe, or pick one from the thumbnails. The counter at the bottom shows where you are, for example **3 / 12**; the grid button next to it shows all slides.
3. Use the buttons at the top right for **Full screen**, **Download** and **Exit presentation**. Esc also exits.

For a Page, choose **Present** at the top right. A Page built as slides shows one slide at a time, without the chat or editing tools; ask an agent for "a page as slides" to get one. In a Page's **Share** menu, **Copy Present link** copies a link that opens straight into Present.

![Presenting a PowerPoint file](images/member/present-pptx.png)

Some PowerPoint content isn't shown: SmartArt, animations, embedded fonts and charts other than bar, line, area and pie. If a file can't be shown you see "This presentation couldn't be opened." or "This file isn't a PowerPoint presentation AgentZ can show." On Android, tap **Present** on a Page; the back button exits.

## Work in projects

1. Open **Projects** in the left rail. Public projects in your organization and the projects you belong to are listed.
2. Choose **New** to create one. Give it a name, choose **Public** or **Private**, add teammates and agents, and choose **Create project**. You become an owner.
3. Use the project's **Chat**, **Board** and **Knowledge & Artifacts** tabs. In **Knowledge & Artifacts**, project members add files and links; choose **Share to workspace** to share one with the whole Space.
4. On **Team**, an owner can choose **Make owner** or **Make member** for anyone. All owners have the same rights.
5. To leave, choose **Leave project**. The last owner must make someone else an owner first.

## Let agents use your computer

Agents can run commands and use apps on a Windows computer that has the AgentZ app.

1. Install and sign in to the Windows app.
2. In the app, open **Settings → Computers**. Under **Your devices**, turn on **Let bots use this computer**, and confirm **Allow bots to use this computer?**
3. The computer shows as **Connected** while the app is running.
4. In a chat, ask your agent to do something on your computer. It asks before it first uses each app or runs its first command in a Space; **Allow in this space** covers the rest of that Space. Risky commands, such as deleting files or sending data away, always ask with **Allow once**.

![Your devices in Settings, Computers](images/member/computers.png)

![An agent asking to run a command on your computer](images/member/computer-approval-card.png)

Your agents use your computer only in chats you start with them, never from routines or other people's messages.

### Let a colleague's agent use your computer

1. In **Settings → Computers**, on your computer, turn on **Let other people's bots use this computer when I ask**.
2. Chat with the colleague's agent yourself and ask it to use your computer. It works only in your own chat with that agent, and every action asks you first; **Allow for this task** covers the rest of that task.
3. Agents that used your computer are listed under the device. Choose **Stop letting this bot** to stop one.

![Letting other people's bots use this computer](images/member/computer-others-bots.png)

## What members can't do

In your organization's Spaces, only owners and admins can:

- Create, configure, clone, archive, delete or transfer agents, or change their instructions, models, tools or computer.
- Change an agent's setup through chat. Since version 26.1214.5, if you ask, the agent answers "Only your organization's admins can change this bot's setup — ask an admin."
- Pin, move or reorder agents, or rename and delete sections. When you right-click an agent, you see **Mark as Unread**, **Snooze**, **Export chat** and **Clear conversation**.
- Invite people, change models for the organization, or add knowledge sources outside a project.

![A member's right-click menu on an organization agent](images/member/member-bot-menu.png)

Ask an admin for these. In **Settings**, members see **General**, **Spaces**, **Models** (read-only: "Organization admins choose the models used here"), **Computers**, **Usage** and **Labs**.

![Settings as a member](images/member/settings-member.png)

If your organization gives you a personal space, you manage the agents in it yourself.

## Troubleshooting

- **Sign-in sends me to Microsoft or Google and fails**: your account may not be in an allowed group, or your organization's sign-in is not allowed yet. Ask an admin.
- **The Windows app cannot connect**: check the address starts with `https://` and choose **Check connection** again. Plain HTTP does not pair a computer.
- **"Not paired" under Your devices**: make sure you are signed in to the app on that computer, then turn **Let bots use this computer** off and on, or choose **Retry**.
- **My computer shows Offline**: open the AgentZ app on it and keep it signed in.
- **No bell, but an agent is waiting**: open **Activity** to see **Needs attention**.
- **An agent refused to change its setup**: that is expected for members. Ask an admin.
- **Public links says "Only organization admins can create public links." or "Your organization has turned off public links."**: your organization's rules don't let you create links. Ask an admin to share the file.
- **Sign-in on your organization's domain sends you somewhere else**: you are signed in with an account from another organization. Sign in with your work account there.
- **I can't add a file to Artifacts**: add it in a project, or ask an admin to add it to the Space.
