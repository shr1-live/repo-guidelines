# MCP setup (tools Claude should use itself)

Claude should call these directly instead of asking the owner to do things by hand. Try the tool before assuming it is denied.

| Need | MCP | Used for |
|---|---|---|
| Database | Supabase | list tables, run SQL, apply migrations, logs, advisors, storage buckets |
| Hosting | Render | services, deploys, env var names and public values, logs, metrics, trigger deploy |
| Design | Figma | screens, components, design system, screenshots |
| Docs / notes | Notion | day pages, specs, plans |
| Library docs | Context7 | current docs for a library before writing code that uses it |
| Browser | Playwright (`playwright-core`) | real UI tests per role |

## Install (owner, once)
```
claude mcp add --transport http supabase https://mcp.supabase.com/mcp
claude mcp add --transport http figma https://mcp.figma.com/mcp
claude mcp add --transport http notion https://mcp.notion.com/mcp
claude mcp add context7 -- npx -y @upstash/context7-mcp
```
Render: install the Render plugin or MCP and sign in. Authorisation happens in the browser; never paste tokens in chat.

## Limits to know
- Supabase `execute_sql` returns only the last statement's result: run one query per call.
- Long `pg_sleep` calls time out.
- Render log filters expect arrays for `text`.
- Reading host secrets is blocked on purpose. Use variable names only.
