# Deployment (free tiers)

Default stack: frontend on Vercel, API on Render (Docker or native), database and file storage on Supabase. All have free tiers. Never ask for or store passwords; secrets are entered by the owner in the host dashboards.

## Rules
- Env var names are documented, values never. Public values (URLs, bucket names) Claude may set through the host MCP. Secrets (service keys, passwords, private keys) are owner-only.
- After every merge: deploy status `live`, then health endpoint `ok`. Show both. A stuck deploy (more than 5 minutes in progress) or `update_failed`: read logs, then trigger the deploy again.
- **Free hosts sleep** after about 15 minutes idle. The first request can be slow or return 502. Clients need a long timeout and retry. Tests must wait (up to 90 seconds).
- **Host disks are wiped on every deploy.** Uploads go to durable storage (a Supabase Storage bucket), never only the container disk. Log a clear warning when storage is not configured, and check the log after the first deploy.
- Database changes: SQL scripts that are safe to run twice, applied through the database MCP, proven by a query.
- Health endpoint: `/health` returns the status and whether the database is reachable.
- Turn demo or impersonation modes off before real data.
- Rotate any key that was pasted in chat.

## Release checklist
1. Tested on the lower environment. 2. PR links and conflict check. 3. Merge to `main`. 4. Tag, changelog, release notes. 5. Deploy `live`, health `ok`. 6. One real flow on the live URL. 7. Read the logs.
