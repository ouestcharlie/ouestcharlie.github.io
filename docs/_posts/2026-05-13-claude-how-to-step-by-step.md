---
layout: post
title: "Step by Step Install of OuEstCharlie Woof in Claude Desktop"
description: "Screenshot walkthrough: install Woof in Claude Desktop as a plugin (Cowork) or an extension (Chat), initialize the photo library, and run a first search."
date: 2026-05-13
last_modified_at: 2026-12-19
image: /assets/ClaudeHowTo/016.png
categories: [install, how-to]
redirect_from:
  - /ouestcharlie/2026/05/13/claude-how-to-step-by-step/
---

> ⚠️ Warning: the Woof plugin install (A) is currently broken. Claude never shows the Woof gallery when Woof is installed with the plugin. Until [issue #97](https://github.com/ouestcharlie/ouestcharlie-woof/issues/97) is fixed, install the [desktop extension (B)]({{ site.baseurl }}{% post_url 2026-05-13-claude-how-to-step-by-step %}#b-install-the-woof-desktop-extension-chat-tab) and use Woof in the Chat tab.
{: .oec-warning}

[Woof](https://github.com/ouestcharlie/ouestcharlie-woof/) is the frontend to OuEstCharlie, a modern photo gallery integrated into Claude Desktop (and other AI assistants). Woof is an MCP app: it acts both as a connector between your photo library and Claude, and as a user interface for browsing photos. Metadata flows through Claude while gallery and photo files remain local to your machine.

> Updated in December 2026: Woof now installs as a Claude **plugin**, which brings the server and the photo workflow skills together. Screenshots are from Claude Desktop for macOS, November 2026. Claude's interface changes often, so yours may look slightly different.

## Security

Woof is a local MCP server connected to Claude via the STDIO protocol. This means:
- Claude launches and stops Woof
- No specific authentication is required, since both application processes are coupled

Woof uses Python for the server, JavaScript for the gallery frontend, and Rust for image processing. Security of the code and dependencies is continuously checked by GitHub. You can check the current status on the [security page of Woof](https://github.com/ouestcharlie/ouestcharlie-woof/security).

## Prerequisites

- **Claude Desktop**: [install it on your machine](https://support.claude.com/en/articles/10065433-install-claude-desktop). Woof runs on your computer, so it doesn't work in the web version of Claude.
- **uv**: Woof is started by the [uv](https://docs.astral.sh/uv/getting-started/installation/) Python package manager. Claude Desktop ships its own uv and uses it for the desktop extension (B), so you install nothing for it. For the plugin (A) and the configuration file (C), install uv once; on macOS: `brew install uv`. On first launch, uv downloads Python 3.14 and Woof itself, which can take a minute.
- **macOS only**: `brew install inih brotli gettext` (required by pyexiv2 at runtime). Linux and Windows need no extra step.

## Which install for you?

Claude Desktop has two places where you can talk to Claude: the **Chat** tab and **Cowork**. A plugin's local server runs in Cowork, not in Chat, and plugins need a paid plan. So the install depends on where you use Woof:

| You use | Your Claude plan | Install |
|---|---|---|
| Cowork | Paid plan | **A. Plugin**: Woof and the photo workflow skills |
| Chat tab | Any, Free included | **B. Desktop extension** (`.mcpb` file): Woof only |
| Anything, if A or B fails | Any | **C. Configuration file** |

Pick **one**. Installing Woof twice in the same app connects it twice (see [Check](#check-woof-is-connected-once)).

## A. Install the Woof plugin (Cowork)

The plugin is published in the `ouestcharlie` marketplace, which is the Woof GitHub repository.

1. In the left sidebar, open **Plugins** (also in Settings › Plugins).
2. Click **Add** › **Add marketplace** › **Add from a repository**.
3. Enter `ouestcharlie/ouestcharlie-woof`, keep **Sync automatically** on, and click **Sync**.
4. In the marketplace, install **woof-photo-workflows**.

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeAddMarketPlaceSourceSelection.png" alt="Add marketplace: choose Add from a repository" %}

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeAddMarketPlaceOuEstCharlie.png" alt="Add the ouestcharlie/ouestcharlie-woof marketplace and sync it" %}

The plugin is named after its photo workflows, but it carries Woof server itself: there is nothing else to install. Claude updates it from the marketplace.

**Without the marketplace**, download [{{ site.woof_plugin_url | split: "/" | last }}]({{ site.woof_plugin_url }}) from the [Woof releases](https://github.com/ouestcharlie/ouestcharlie-woof/releases), then **Plugins** › **Add** › **Upload plugin** and select the file. This copy doesn't update by itself: upload the new file at each release.

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeUploadPlugin.png" alt="Upload the Woof plugin file in Claude Desktop" %}

**If you installed Woof before as a desktop extension**, remove the extension first (Settings › Desktop app › Extensions), then install the plugin.

To check the plugin and its tools, see [Check Woof status and tools - Install option A](#install-option-a-status-tools).

## B. Install the Woof desktop extension (Chat tab)

1. Download the latest [{{ site.woof_mcpb_url | split: "/" | last }}]({{ site.woof_mcpb_url }}) from the [Woof releases](https://github.com/ouestcharlie/ouestcharlie-woof/releases).
2. Open **Settings** › **Desktop app** › **Extensions**.
3. Drag the `.mcpb` file onto the page. Or open **Advanced settings**, click **Install Extension**, and select the file.

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeAddCustomExtension.png" alt="Settings › Desktop app › Extensions in Claude Desktop" %}

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeInstallWoofMcpb.png" alt="Installing the Woof extension, MCPB format, in Claude Desktop" %}

Confirm the install:

{% include post-image.html src="/assets/ClaudeHowTo/002.png" alt="Validate Woof install in Claude Desktop" %}

Once installed, the Woof extension appears as enabled:

{% include post-image.html src="/assets/ClaudeHowTo/003.png" alt="Woof extension is enabled in Claude Desktop" %}

**Skills in the Chat tab:** the photo workflow skills come with the plugin (A). Skills from a plugin also load in Chat, but the plugin brings its own copy of Woof into Cowork. If you use both Chat and Cowork, install the plugin for Cowork and the extension for Chat, and expect Woof to be listed under both.

To check that Woof is running and read its logs, see [Check Woof status and log - Install option B and C](#install-option-b-c-status-logs).

## C. Configuration file (fallback)

If neither A nor B works, for example because your organization blocks extensions:

1. Open **Settings** › **Desktop app** › **Extensions** › **Local MCP servers** › **Edit config**.
2. Add Woof to `mcpServers`:

   ```json
   {
     "mcpServers": {
       "woof": {
         "command": "uvx",
         "args": ["--python", "3.14", "--from", "ouestcharlie-woof@latest", "woof-bridge"]
       }
     }
   }
   ```

3. Save and restart Claude Desktop.

`@latest` makes uv check for a new Woof release at each start. See also [How to install and first steps with Woof]({{ site.baseurl }}{% post_url 2026-04-01-ouestcharlie-woof-install-first-steps %}#option-b--manual-uvx-configuration).

To check that Woof is running and read its logs, see [Check Woof status and log - Install option B and C](#install-option-b-c-status-logs).

## First steps in Claude Desktop

You can verify that Woof is correctly installed by asking Claude: "Is OuEstCharlie Woof loaded?" Claude may ask you to authorize listing libraries — see below for details.

{% include post-image.html src="/assets/ClaudeHowTo/010.png" alt="Check if Woof is loaded in Claude Desktop" %}

Before searching and browsing photos, you need to point Woof to your photo library. This is done by creating a **library**, which consists of a nickname and the path to your photo library on your local drive.

{% include post-image.html src="/assets/ClaudeHowTo/011.png" alt="Define a Woof library in Claude Desktop" %}

Supported drive types are:
- *filesystem*: any local or local-area network drive
- *cloud_mounted*: cloud drives such as iCloud, Google Drive, OneDrive, or kDrive

> Cloud-mounted drives may cause issues if photo files are "dehydrated" (i.e. their content is not immediately available locally). The workaround is to download the files before indexing the library.

Creating a library will require your confirmation.

> It is recommended to allow only once for commands that modify your drive — such as *create library* and *index library*. For read-only commands like *list libraries*, *get summary*, *search*, or *browse*, you can allow permanently.

{% include post-image.html src="/assets/ClaudeHowTo/012.png" alt="Allow creation of a Woof library in Claude Desktop" %}

Once the library has been added, the next step is to index its contents. Indexing extracts metadata (date, GPS location, dimensions, tags, etc.) and generates optimized thumbnails. Depending on library size, drive throughput, and machine performance, this may take several minutes. Typical indexing speed is 500–1,500 photos/min.

{% include post-image.html src="/assets/ClaudeHowTo/013.png" alt="Trigger library index in Claude Desktop" %}

On macOS, an additional permission prompt may appear:

{% include post-image.html src="/assets/ClaudeHowTo/014.png" alt="Allow Woof to access document files in Claude Desktop" %}

While indexing is running, a progress bar is shown as well as details of the last indexed partitions. When indexing is complete, the UI displays a summary of the library and the indexing results:

{% include post-image.html src="/assets/ClaudeHowTo/015b.jpg" alt="Indexing summary in Claude Desktop" %}

Claude and Woof are ready to start photo search and browsing.

## First search

You can now search and browse your library using Claude's prompt for queries, and the Woof UI to explore results — either inline in the chat or in full-screen:

<!--{% include post-image.html src="/assets/ClaudeHowTo/016.png" alt="Search and Browse using Woof in Claude Desktop" %}-->

---

## Troubleshooting

**Check Woof is connected once**. Open **Plugins** and filter on **Woof**. Woof should be listed **once** as either a Plugin or Connector. Two entries, for example "Desktop extension" and "Woof photo workflows — Connector & skills", mean two copies of Woof: remove one. The only exception is a deliberate plugin (A) for Cowork plus extension (B) for Chat.
{: #check-woof-is-connected-once}

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeWrongSettingWoofTwice.png" alt="Wrong setting: Woof installed twice, as a connector and through the plugin" %}

**Woof's tools don't show up.** First check Woof's status and Claude's log for your install: [plugin (A)](#install-option-a-status-tools), or [extension (B) and configuration file (C)](#install-option-b-c-status-logs). For Woof's own messages, see [Woof log files](#woof-log-files). With B or C, **View logs** shows output like this screenshot when Woof starts correctly:

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeWoofStartupLogs.png" alt="Woof startup logs in Claude Desktop" %}

**"uv" not found, or `spawn uv ENOENT` or `spawn uvx ENOENT` in the logs.** With the plugin (A) or the configuration file (C), uv isn't installed, or Claude Desktop doesn't see it: apps started from the Dock don't read your shell profile. Install uv with Homebrew (`brew install uv`) so it is in `/opt/homebrew/bin`, then quit and restart Claude Desktop. With the configuration file (C), you can also replace `uvx` with its full path, as printed by `which uvx` in a terminal.

**The first start times out.** On first launch, uv downloads Python 3.14 and Woof. Wait a minute, then restart Claude Desktop.

**Woof works in Cowork but not in Chat (or the reverse).** Expected with a single install: the plugin (A) serves Cowork, the extension (B) serves Chat. See [Which install for you?](#which-install-for-you).

**Plugins or extensions are greyed out or missing.** On Team and Enterprise plans, administrators can block desktop extensions and local MCP servers. Ask them, or use whichever path they allow.

### Check Woof status and tools - Install option A {#install-option-a-status-tools}

In the left sidebar, open **Plugins** and select "Woof photo workflows":
- The status is "Added"
- The local MCP server is listed
- The skills are listed
- The MCP tools are listed in the tab "Permissions"

The plugin has no **View logs** button. Claude Desktop writes when it starts and stops the plugin's server, and any start error such as `spawn uv ENOENT`, to its main log:

| System | Claude log file |
|---|---|
| macOS | `~/Library/Logs/Claude/main.log` |
| Windows | `%APPDATA%\Claude\logs\main.log` |

To see only the Woof lines on macOS, run in a terminal:

```shell
grep woof-photo-workflows ~/Library/Logs/Claude/main.log
```

A successful start looks like this:

```text
[LocalMcpServerManager] Connecting to plugin:woof-photo-workflows:ouestcharlie-woof
[LocalMcpServerManager] Using MCP server command: <path-to-uv-command>/uv ...
[LocalMcpServerManager] Connected to plugin:woof-photo-workflows:ouestcharlie-woof (<N> tools)
```

### Check Woof status and log - Install option B and C {#install-option-b-c-status-logs}

In **Settings** › **Desktop app** › **Extensions** › **Local MCP servers**:
- Woof's status should be **Running**.
- Click on "View logs" to access server initialization logs

{% include post-image.html src="/assets/ClaudeHowTo/ClaudeWoofExtensionRunning.png" alt="Woof extension is running fine" %}

### Woof log files - All install options {#woof-log-files}

Whatever the install (A, B or C), Woof writes its own log files, separate from Claude's:

| System | Folder |
|---|---|
| macOS | `~/Library/Logs/ouestcharlie/` |
| Windows | `%LOCALAPPDATA%\ouestcharlie\logs\` |
| Linux | `~/.local/state/ouestcharlie/` (or `$XDG_STATE_HOME/ouestcharlie/` if set) |

In this folder:
- `woof-bridge.log`: the small process Claude Desktop starts and talks to.
- `woof.log`: the Woof server itself, shared by all your Claude windows and apps.
- `wally.log` and `whitebeard.log`: the search and indexing agents Woof starts for your libraries.

If Woof crashes before it can open these files, for example because of a broken Python install, the error is in `woof-spawn.log`: `~/Library/Application Support/ouestcharlie/` on macOS, `%LOCALAPPDATA%\ouestcharlie\ouestcharlie\` on Windows, `~/.config/ouestcharlie/` on Linux.

On macOS, open the folder from a terminal with `open ~/Library/Logs/ouestcharlie`, or in Finder with **Go** › **Go to Folder…**. On Linux, follow a log live with `tail -f ~/.local/state/ouestcharlie/woof.log`.

### File an issue

If your problem remains unsolved after going through this guide, please [file an issue on the Woof GitHub repository](https://github.com/ouestcharlie/ouestcharlie-woof/issues) — include the [Woof log files](#woof-log-files) and a description of what you tried.
