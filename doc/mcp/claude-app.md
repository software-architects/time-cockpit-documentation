---
title: MCP Server - Claude App, claude.ai and Cowork Setup
description: "Add the time cockpit MCP server as a custom connector in claude.ai, Claude Desktop, Claude Mobile and Cowork with your OAuth client ID in URL segments."
---
# Claude App, claude.ai and Cowork

> [!WARNING]
> Under construction: The time cockpit MCP server and this documentation are under active development, and breaking changes are possible. Tools may be renamed, changed or removed, and dialog labels and configuration steps may change without notice. Check back for updates before rolling the setup out to your users, and expect to adapt your configuration, skills and prompts after an update.

The hosted Claude interfaces (claude.ai, Claude Desktop, Claude Mobile, Cowork) do **not** use the Claude Code configuration files. Remote MCP servers are added as a **custom connector**. Custom connectors are available on all plans (Free: one connector). On Team and Enterprise plans an owner creates the connector and members connect to it.

> [!NOTE]
> Verified with a customer tenant: redirect URI on platform **Web**, connector configured with client ID **and** client secret. Dialog labels may differ between versions of the Claude apps.

## Add a Custom Connector

**Pro / Max (personal):**

1. Open **Customize → Connectors** and choose **Add custom connector**.
2. Name: `Time Cockpit`. MCP server URL: `https://mcp.timecockpit.com` — with URL segments if needed, e.g. `https://mcp.timecockpit.com/tcTenantId/<tenant-id>` or `…/access/readonly/scope/owndata`. Claude probes the URL and pre-fills detected settings.
3. Authentication: **Sign in now**.
4. OAuth client: **Use your own OAuth client**, enter the client ID `<client-id>` **and the client secret** of your app registration. Older dialogs show these fields under **Advanced settings**. Do not leave the secret empty: Entra rejects the token exchange without it (see step 5).
5. **Add**, then **Connect**. Sign in with Entra ID; you are redirected to `https://claude.ai/api/mcp/auth_callback`. This URI must be registered as platform **Web** on your app registration. For a Web redirect URI Entra treats the app registration as a confidential client, which is why Claude needs the client secret (see [Entra ID Setup](entra-id-setup.md), step 5).
6. In a chat, enable the connector for the conversation via **+ → Connectors**.

**Team / Enterprise:** Only an **Owner** or **Primary Owner** can add custom connectors — the **Admin** role cannot (it covers member management only) — and only in the organization settings, not under *Customize → Connectors*. Owner: profile menu → **Settings → Organization settings → Connectors → Add custom connector**, enter the MCP server URL and, under **Advanced settings**, the client ID and the client secret. Members then find the connector under **Customize → Connectors → Your custom connectors** and choose **Connect**.

> [!NOTE]
> If *Customize → Connectors* shows existing custom connectors but no **Add custom connector** button, your account is a member (or admin) of a Team or Enterprise organization. Ask an organization owner to add the time cockpit connector, or to promote you to Owner.

> [!NOTE]
> If Claude reports *The sign-in service for … turned down Claude's request to connect* right after a successful Entra sign-in, Entra has rejected the token exchange, usually because the client secret is missing or wrong. Create a client secret on your app registration, then remove the connector and add it again with client ID and secret. See [Troubleshooting](entra-id-setup.md#troubleshooting).

> [!NOTE]
> Authentication settings (OAuth client, request headers) cannot be changed after a connector has been created. To change them, remove the connector and add it again; members have to reconnect.

## Tenant and Modes Without Headers

The connector dialog has a **Request headers** section (beta, not enabled everywhere), but custom header names such as `X-tc-tenant-id` have to be approved by Anthropic. This is **not necessary**: all settings can be passed as [URL segments](overview.md#connection-settings-header-or-url-segment). For the common case of one Entra tenant mapped to one time cockpit tenant, the bare URL is enough because the tenant is resolved from your Entra sign-in.

## Alternative for Claude Desktop: Local Bridge with mcp-remote

Claude Desktop additionally starts local stdio servers from `%APPDATA%\Claude\claude_desktop_config.json`; these are also available in Cowork sessions. With `mcp-remote` as a bridge you can use headers, your client ID, and a fixed callback port as with Codex. This requires Node.js and is intended for power users.

> [!WARNING]
> Review required: The mcp-remote bridge has not been tested against the time cockpit MCP server.

```json
{
  "mcpServers": {
    "timecockpit": {
      "command": "npx",
      "args": [
        "-y", "mcp-remote", "https://mcp.timecockpit.com",
        "--header", "X-tc-tenant-id:<tenant-id>",
        "--static-oauth-client-info", "{\"client_id\":\"<client-id>\"}",
        "64485"
      ]
    }
  }
}
```

## Related Pages

- [MCP Server Overview](overview.md)
- [Claude Code (CLI)](claude-code.md)
- [Verify the Connection](verify-connection.md)
- [Anthropic: Third-party connectors with remote MCP](https://claude.com/docs/connectors/custom/remote-mcp)
- [Anthropic: Authentication for connectors](https://claude.com/docs/connectors/building/authentication)
