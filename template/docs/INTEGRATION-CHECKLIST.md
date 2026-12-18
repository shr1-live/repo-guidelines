# Integration checklist (project A sends data to service B)

Use before any PR that connects two systems (for example an app pushing documents to an AI service).

- [ ] Who starts the transfer: push (A sends on every change) or pull (B reads A)? Write which, and what happens to old data (backfill).
- [ ] Source of truth is durable (database or object storage), not a host disk.
- [ ] Timeout is long enough for the slowest case (cold start, big file). Measure it with a large real file.
- [ ] Retry on 429 and 502-504 with a wait; honour `Retry-After`; do not retry other 4xx. Never fail the user's action because the other side is busy.
- [ ] The other side has a concurrency or rate gate: what does it answer when busy, and does the retry cover it?
- [ ] Idempotent: the same document sent twice makes one copy.
- [ ] Every copy carries the same access labels as the original. Test as each role: can see what they should, cannot see what they should not.
- [ ] Delete and update propagate.
- [ ] Failures are logged with ids and a status, and readable in the host logs.
- [ ] A backfill/repair command exists and is tested.
- [ ] Tested with the owner's real file, through the real UI, then database rows and logs read on both sides.
- [ ] Size limits known (bytes, chunks, pages) and an 8-page real document fits.
