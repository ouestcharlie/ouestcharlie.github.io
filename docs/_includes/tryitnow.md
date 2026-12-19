## Try It Today

<p align="center"><img src="{{ "/assets/woof_large_400.png" | relative_url }}" alt="Woof" width="200" height="200"></p>

**[Woof](https://github.com/ouestcharlie/ouestcharlie-woof)** — the MCP app for OuEstCharlie — is available now as an early preview. Here is how to go from zero to browsing your library in three steps.

### Step 1 — Install Woof

Woof is started by [uv](https://docs.astral.sh/uv/getting-started/installation/). Claude Desktop ships its own uv and uses it for the Woof desktop extension, so there's nothing to install for the Chat tab. For the plugin, VS Code and other clients, install uv once (on macOS: `brew install uv`).

Then, depending on your configuration:

- **Claude Cowork** (paid plan): install the **Woof plugin**, which also brings the photo workflow skills. In Claude Desktop: **Plugins** › **Add** › **Add marketplace** › **Add from a repository** › `ouestcharlie/ouestcharlie-woof` › **Sync**, then install **woof-photo-workflows**. No configuration file to edit.

- **VS Code (GitHub Copilot)**: the same plugin. Turn on `chat.plugins.enabled`, run **Chat: Manage Plugin Marketplace** › **Add Marketplace** › `ouestcharlie/ouestcharlie-woof`, then click that marketplace and install **woof-photo-workflows**.

- **Claude Desktop Chat tab** (any plan, Free included): download the latest [{{ site.woof_mcpb_url | split: "/" | last }}]({{ site.woof_mcpb_url }}) and drag it onto **Settings** › **Desktop app** › **Extensions**.

- **Other AI clients** (Goose, Cursor…): add Woof via `uvx`:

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

Details for each option: [how to install and first steps]({{ "/2026/04/01/ouestcharlie-woof-install-first-steps/" | relative_url }}).

### Step 2 — Point Woof at your photos

Once Woof is connected, tell your AI assistant where your photos live:

> *"Add a local library to Woof pointing to /Users/your-name/Pictures"*

Then kick off indexing:

> *"Index my local library"*

Woof reads your library as-is — no migration, no reorganization. It writes XMP sidecar files next to your originals (never touching the originals themselves) and builds a fast metadata index. Expect roughly 10–100 seconds per thousand photos.

### Step 3 — Start searching

Once indexing is done, your library is fully accessible through natural conversation:

> *"Show me photos from last July"*

> *"Pictures taken near Paris"*

> *"How many photos do I have?"*

The gallery panel appears inline in your conversation with matching results. Your photos never leave your machine — only metadata and thumbnails travel to the AI assistant.

**V1 supports local filesystems on macOS, Linux, and Windows**, including folders synced from iCloud Drive, OneDrive, or Google Drive as long as files are locally available. Native cloud storage is on the roadmap for V2.

[Get Woof on GitHub](https://github.com/ouestcharlie/ouestcharlie-woof) — see the [README](https://github.com/ouestcharlie/ouestcharlie-woof#readme) for full install and usage details.

<p align="center"><img src="{{ "/assets/screenshot_2026-04-11.jpg" | relative_url }}" alt="Woof photo gallery in Claude Desktop" height="600"></p>

## If it does not work

First check the [step by step install guide]({{ "/2026/05/13/claude-how-to-step-by-step/" | relative_url }}).

If your problem remains unsolved after going through this guide, please [file an issue on the Woof GitHub repository](https://github.com/ouestcharlie/ouestcharlie-woof/issues) — include the logs above and a description of what you tried.
