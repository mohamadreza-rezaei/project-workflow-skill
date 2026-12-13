# Discovery and context management

## Skills and tools

Check repository guidance, installed skills, existing integrations, project code, and platform capabilities before proposing new tooling. Load the instructions for the best-fit installed skill. For specialist work such as SEO or design, ask whether the user wants external discovery when their preference is unknown. Honor an existing preference or explicit request. Continue work that can use existing capabilities while waiting.

When external discovery is wanted, use the sources that fit the task.

- Search the web for maintained tools, skills, and upstream documentation.
- Use [Composio tool discovery](https://docs.composio.dev/toolkits/meta-tools/search_tools) for tools that act on connected services.
- Use [MCP Arsenal](https://mcp.aiarsenal.ir/mcp) for tool and skill discovery when available in the active client. Inspect the capabilities it actually exposes. If it is unavailable or lacks the relevant capability, continue with web search or Composio as appropriate.

Compare candidates on requirements fit, maintenance, licensing, cost, data access, and integration effort. Prefer a suitable free and open-source option. Reuse an approved tool that meets the need. Ask before adding a new dependency or enabling an integration. If existing or approved options fall short and custom work is in scope, record the unmet need and why a custom implementation is justified.

## Context and token use

At kickoff, read targeted files and relevant reference sections, limit routine tool output, and persist decisions and evidence in the task records. Keep full failure output and verification evidence accessible. Use [Ponytail](https://github.com/DietrichGebert/ponytail) when available to find reuse opportunities and keep changes small.

For long or output-heavy work, evaluate [Headroom](https://github.com/headroomlabs-ai/headroom) for context compression or [Microsoft TokenEconomizer](https://github.com/microsoft/TokenEconomizer) for supported agent workflows. Check host compatibility and data handling. Default to one runtime optimization at a time and ask before changing agent settings or enabling a proxy. Continue with targeted reads and bounded output when runtime optimization is unavailable or declined.
