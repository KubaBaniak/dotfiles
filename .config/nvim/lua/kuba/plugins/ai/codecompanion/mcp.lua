local constants = require("kuba.plugins.ai.codecompanion.constants")
local secret = require("kuba.secrets")

local context7_api_key = secret("CONTEXT7_API_KEY")

return {
  servers = {
    ["sequential-thinking"] = {
      cmd = {
        "npx",
        "-y",
        "--registry=https://registry.npmjs.org/",
        "@modelcontextprotocol/server-sequential-thinking",
      },
    },
    obsidian = {
      cmd = {
        "npx",
        "-y",
        "--registry=https://registry.npmjs.org/",
        "@bitbonsai/mcpvault@latest",
        constants.OBSIDIAN_VAULT,
      },
    },
    context7 = {
      cmd = {
        "npx",
        "-y",
        "--registry=https://registry.npmjs.org/",
        "@upstash/context7-mcp",
        "--api-key",
        context7_api_key,
      },
    },
    memory = {
      cmd = { "npx", "-y", "--registry=https://registry.npmjs.org/", "@modelcontextprotocol/server-memory" },
    },
    -- Atlassian Rovo is a remote OAuth HTTP server; codecompanion's native MCP
    -- only speaks stdio, so bridge it with the mcp-remote proxy. The first
    -- launch opens a browser to complete the Atlassian OAuth 2.1 sign-in.
    atlassian = {
      cmd = {
        "npx",
        "-y",
        "--registry=https://registry.npmjs.org/",
        "mcp-remote",
        "https://mcp.atlassian.com/v1/mcp/authv2",
      },
      tool_overrides = {
        createJiraIssue = {
          enabled = false,
        },
        editJiraIssue = {
          enabled = false,
        },
        transitionJiraIssue = {
          enabled = false,
        },
      },
    },
    playwright = {
      cmd = { "npx", "-y", "--registry=https://registry.npmjs.org/", "@playwright/mcp@latest" },
    },
    ["ui5-wcr"] = {
      cmd = { "npx", "-y", "--registry=https://registry.npmjs.org/", "@ui5/webcomponents-react-mcp@latest" },
    },
    serena = {
      cmd = { "serena", "start-mcp-server", "--context=ide", "--project-from-cwd" },
    },
  },
  opts = {
    default_servers = { "memory", "serena" },
  },
}
