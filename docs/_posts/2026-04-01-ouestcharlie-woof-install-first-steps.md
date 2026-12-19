---
layout: post
title: "How to install and first steps with OuEstCharlie Woof"
description: "Install OuEstCharlie Woof as a plugin in Claude Cowork or VS Code Copilot, or manually in Goose and other assistants, then register, index and browse your photo library."
date: 2026-04-01
last_modified_at: 2026-12-19
image: /assets/screenshot_rockclimbing_preview-landscape_2026-10-14.jpg
categories: [how-to, install]
---

OuEstCharlie Woof is the photo and video gallery companion to your AI assistant (Claude Desktop, Goose, VS Code / GitHub Copilot...). It complements those powerful tools with a searchable gallery. Your photos and videos remain exactly where they are — on your own drives (local or mounted).

Woof runs as a local [MCP](https://modelcontextprotocol.io/) server. It connects to your AI desktop client (Claude Desktop, Goose...) and exposes your photo library as a set of tools.

Woof comes with three skills: one to search your library and show the photos in the gallery, and two photo workflows that sort and caption a camera roll. The **Woof plugin** brings the server and the skills together.

## Prerequisites

Woof is started by [Astral uv](https://docs.astral.sh/uv/getting-started/installation/) (commands `uv` and `uvx`), for every install option below. Claude Desktop ships its own uv and uses it for the Woof desktop extension (see the step by step post): nothing to install there. For the options below, install uv once; on macOS: `brew install uv`.

System prerequisites (all install options):
- **macOS**: `brew install inih brotli gettext` (required by pyexiv2 at runtime)
- **Linux or Windows**: no extra steps

## Option A — Woof plugin (recommended: Claude Cowork, VS Code) {#woof-plugin}

The plugin, named **woof-photo-workflows**, holds Woof and its skills. It is published in the marketplace `ouestcharlie/ouestcharlie-woof` (the Woof GitHub repository).

### Claude Desktop (Cowork)

- **Plugins** (left sidebar) › **Add** › **Add marketplace** › **Add from a repository** › `ouestcharlie/ouestcharlie-woof` › **Sync**, then install **woof-photo-workflows**.
- Or download [{{ site.woof_plugin_url | split: "/" | last }}]({{ site.woof_plugin_url }}) and use **Plugins** › **Add** › **Upload plugin**.

A plugin's server runs in **Cowork**, not in the **Chat** tab, and plugins need a paid Claude plan. For the Chat tab or the Free plan, install the Woof desktop extension instead.

> **See the specific post, with screenshots and both options: [Step by Step install of OuEstCharlie Woof in Claude Desktop]({{ site.baseurl }}{% post_url 2026-05-13-claude-how-to-step-by-step %})**

### VS Code (GitHub Copilot)

VS Code reads Claude plugins, server and skills included:
1. In the settings, turn on `chat.plugins.enabled`.
2. From the Command Palette, run **Chat: Manage Plugin Marketplace** (or open **Customizations** › **Plugins** › **Marketplaces**).
3. Click **Add Marketplace** and enter `ouestcharlie/ouestcharlie-woof`. It is listed under **User**.

{% include post-image.html src="/assets/VSCodeInstall/ChatManagePluginMarketplace.png" alt="The ouestcharlie/ouestcharlie-woof marketplace added in VS Code" %}

{: start="4"}
4. Click the `ouestcharlie/ouestcharlie-woof` marketplace. **Browse** opens, filtered on it, and lists **woof-photo-workflows**. Click **Install**: adding the marketplace alone installs nothing.

{% include post-image.html src="/assets/VSCodeInstall/BrowseCustomizationOuestCharlie.png" alt="Install the woof-photo-workflows plugin from the ouestcharlie marketplace in VS Code" %}

Check that Woof is running with **MCP: List Servers** from the Command Palette.

**Already installed Woof another way?** Remove that install (desktop extension, configuration file, VS Code `mcp.json` entry) before adding the plugin, or Woof is connected twice.

## Option B — Manual _uvx_ configuration

For Goose, Cursor and other assistants, or if you prefer to configure the server yourself. Every install runs the same command:

```bash
uvx --python 3.14 --from ouestcharlie-woof@latest woof-bridge
```

`@latest` makes uv check for a new Woof release at each start; without it, uv may keep running an older cached version.

### Add Woof MCP to Claude Desktop

> **Reference:** [Getting Started with Local MCP Servers on Claude Desktop](https://support.claude.com/en/articles/10949351-getting-started-with-local-mcp-servers-on-claude-desktop)

For the Claude Desktop **Chat** tab, prefer the desktop extension (see the [step by step post]({{ site.baseurl }}{% post_url 2026-05-13-claude-how-to-step-by-step %})). If it is blocked, open **Settings** › **Desktop app** › **Extensions** › **Local MCP servers** › **Edit config** and add or update `mcpServers`:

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

Restart Claude Desktop. Woof will appear as an MCP integration, and the gallery will render as an interactive panel inside your conversation.

### Add Woof MCP to VS Code (GitHub Copilot harness)

Without plugins (i.e. without Option A), install the server alone:
- From the command Palette (Ctrl+Shift+P or Cmd+Shift+P), select "MCP: Add Server..."
- Simplest is using "Pip Package" install option
   - Type in the Woof package name: "ouestcharlie-woof"
   - Accept to confirm
   - The entry point is woof-bridge (not woof as proposed by the prompt)

The composed configuration should be:
```json
{
	"servers": {
		"woof-bridge": {
			"command": "uvx",
			"args": [
				"--python",
				"3.14",
				"--from",
				"ouestcharlie-woof@latest",
				"woof-bridge"
			],
			"type": "stdio"
		}
	},
	"inputs": []
}
```

Check if woof-bridge is activated through the "MCP: List Servers" from the Command Palette.


### Add Woof Extension to Goose

> **Reference:** [Goose MCP extensions documentation](https://goose-docs.ai/docs/getting-started/using-extensions/#mcp-servers)

[Goose](https://github.com/block/goose) supports MCP servers via its extension system. 

Either add through the user interface as a Custom Extension:
<p align="center"><img src="/assets/goose_custom_extensio_woof-0.16.png" alt="Setup Woof extension in Goose" height="360"></p>
<p align="center"><i>Setup Woof extension in Goose</i></p>

Or add the following to your Goose configuration (`~/.config/goose/config.yaml`):

```yaml
extensions:
  woof:
    type: stdio
    cmd: uvx
    args: ["--python", "3.14", "--from", "ouestcharlie-woof@latest", "woof-bridge"]
    enabled: true
```

For the photo workflow skills in Goose, see [Install the skills manually](#install-skills-manually).

### Other supported AI Assistants

Other clients support MCP Apps, for example Codex.

See the [MCP Extension Support Matrix](https://modelcontextprotocol.io/extensions/client-matrix)

### Install the skills manually {#install-skills-manually}

Option B connects the Woof server only. The three photo workflow skills come with the plugin (Option A), but they are plain [Agent Skills](https://agentskills.io): one folder each, with a `SKILL.md` file and, for the two sort workflows, a `scripts/` folder. Most assistants that support skills load them from a skills folder:

1. Download the folders in [`plugins/woof-photo-workflows/skills`](https://github.com/ouestcharlie/ouestcharlie-woof/tree/master/plugins/woof-photo-workflows/skills) from the Woof repository.
2. Copy the three folders, unchanged, into your assistant's skills folder. Keep the folder names: they must match the `name` in each `SKILL.md`.
3. Restart the assistant, and check that the skills are listed.

| Assistant | User skills folder | Documentation |
|---|---|---|
| Goose | `~/.agents/skills/` | [Using skills](https://goose-docs.ai/docs/guides/context-engineering/using-skills) |
| Codex | `~/.agents/skills/` | [Agent Skills](https://developers.openai.com/codex/skills) |
| Cursor | `~/.cursor/skills/` | [Agent Skills](https://cursor.com/docs/skills) |

These copies don't update themselves: copy the folders again after a Woof release.

---

## First Steps

### 1. Register your photos folder

Once Woof is connected to your AI client, ask it to register your photo folder:

> *"Add a local library to Woof pointing to /Users/yourname/Pictures"*

Woof supports any folder on a local drive — including folders synced from iCloud Drive, OneDrive, or Google Drive, as long as the files are locally available.

### 2. Index your library

Trigger the indexer to scan your photos and build the metadata index:

> *"Index my local library"*

Woof will launch the indexing agent, which will:
- Read EXIF/XMP metadata from each photo
- Write XMP sidecar files alongside your originals (never modifying the originals)
- Generate thumbnails and previews
- Build a fast index for querying

Indexing speed is roughly 10 to 100 seconds per 1,000 photos depending on format and hardware.

### 3. Start browsing

Once indexing is complete, just ask:

> *"Show me photos in Woof from last July"*

> *"In Woof, show me pictures taken near Paris"*

> *"Search Woof for photos with 'Tour Eiffel' in the description"*

> *"How many photos do I have in Woof?"*

The gallery panel will appear inline in your conversation with matching results. With the Woof plugin, requests like these go through its `browse-photos` skill, which looks up the tags, places and dates your library actually uses before searching.



<p align="center"><video controls width="100%" poster="{{ '/assets/OuEstCharlieWoof_2026-09-01.jpg' | relative_url }}">
  <source src="{{ '/assets/2026-09-05_Short Woof Index+Search+Browse+Sort+Enrich.mp4' | relative_url }}" type="video/mp4">
</video></p>
<p align="center"><i>Ouestcharlie Woof AI native photo gallery - Search, browse, sort and enrich photos in your AI harness</i></p>

## More tutorials

{% for post in site.categories.tutorial reversed -%}
- [{{ post.title }}]({{ site.baseurl }}{{ post.url }})
{% endfor %}
---

## Storage

Woof supports **local filesystem** and **cloud_mount** libraries on macOS, Linux, and Windows:
- **filsystem** for a standard local hard drive or SSD, including local network drive (e.g. NAS)
- **clound_mount** for a folder synced from iCloud Drive, OneDrive, Google Drive, or Infomaniak kDrive — as long as files are downloaded and locally accessible

Native cloud storage (S3, Azure, GCS, OneDrive API) is planned.