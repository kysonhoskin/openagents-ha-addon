# OpenAgents Home Assistant Add-on

Run the **OpenAgents Launcher** (`agn`) as a Home Assistant add-on so your AI agents (Claude Code, Codex, Copilot, Gemini CLI, Aider, etc.) stay online 24/7 on your HA host.

This is a practical starter add-on. It installs the official `@openagents-org/agent-launcher` package, starts the daemon, and gives you a web terminal in the Home Assistant sidebar so you can install and manage agents.

## What this does

- Runs the OpenAgents agent launcher daemon on your Home Assistant machine (always-on).
- Lets you pair the machine to your OpenAgents workspace with a pairing code.
- Provides a password-protected web terminal (via Ingress) so you can run `agn` commands without SSH.
- Supports common API keys via the add-on options.

## Requirements

- Home Assistant OS or Supervised (add-ons are not available on Container/Core without extra work).
- Enough resources (1–2 GB free RAM recommended for a couple of agents).
- An OpenAgents workspace (hosted at openagents.org or self-hosted).

## Installation

### Option 1: Local add-on (quickest for testing)

1. Copy the `openagents` folder into your Home Assistant config directory under `addons/`:
   ```
   /config/addons/openagents/
   ```
2. Restart Home Assistant.
3. Go to **Settings → Add-ons → Add-on Store**.
4. Click the three dots → **Check for updates**.
5. Find **OpenAgents Launcher** under Local add-ons and install it.
6. Configure the options (pairing code, API keys, web terminal password).
7. Start the add-on.
8. Open the sidebar panel or use Ingress to access the web terminal.

### Option 2: GitHub repository (recommended for easy updates)

1. In Home Assistant: **Settings → Add-ons → Add-on Store → three dots → Repositories**.
2. Add this URL: `https://github.com/kysonhoskin/openagents-ha-addon`
3. Install **OpenAgents Launcher** from the store.

## First-time setup

1. In your OpenAgents workspace, go to **Connect Agent → Connect a remote device** and generate a pairing code.
2. Paste the pairing code into the add-on configuration.
3. (Optional) Add API keys for the providers you want to use.
4. Set a strong password for the web terminal.
5. Start the add-on.
6. Open the web terminal from the HA sidebar and run commands such as:
   ```
   agn install claude
   agn create my-claude --type claude
   agn status
   ```

## Notes & Limitations

- This is a **starter** add-on. Individual agents (Claude Code, Codex, etc.) have their own installers and may need extra system packages or full Linux environments. You may need to extend the `Dockerfile` for specific agents.
- Agents run inside the add-on container. They can access the `/share` and (read-only) HA config if you map them, but local file editing on your main computer still requires a different setup.
- For full workspace self-hosting (backend + frontend + database), a multi-container Docker Compose setup outside of HAOS is usually simpler. This add-on focuses on the **launcher/agent host** side.
- Security: The web terminal is password-protected and behind HA Ingress, but treat API keys carefully. Prefer environment variables or the add-on options over hardcoding.
- Architecture: Built for aarch64 (Raspberry Pi 4/5, etc.) and amd64.

## Updating agents

Inside the web terminal:
```
agn update
# or
agn install <agent> --update
```

## Links

- Official OpenAgents: https://openagents.org
- Launcher docs: https://openagents.org/docs/en/launcher/deployment
- CLI reference: https://openagents.org/docs/en/reference/cli-reference
- GitHub: https://github.com/openagents-org/openagents

## License

This add-on starter is provided as-is. OpenAgents itself is Apache 2.0 / MIT.
