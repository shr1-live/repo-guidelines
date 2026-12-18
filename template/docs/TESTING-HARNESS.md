# Testing harness

Passing unit tests do not prove a feature works. Use all four layers.

1. **Unit and integration tests** in the repo (exact counts reported). Avoid fakes that mirror the code; a fake HTTP client that always answers 200 hides timeouts and 429s. Add tests for timeout, busy and retry paths.
2. **Scenario list** (written before coding, tested before the PR): roles, file types and sizes (include a big one), empty and error cases, slow or busy service, redeploy, sleeping host, durable storage.
3. **Real-input test** on the live or staging stack:
   - Use the owner's real file or question, not data you wrote.
   - Do it through the real UI with a browser (Playwright) for every role.
   - Read the database rows the feature created. Show them.
   - Read the host logs for 4xx, 5xx and timeouts right after.
   - "202 started" only means queued: wait for the result.
4. **After deploy**: deploy `live`, health `ok`, repeat step 3 once on the live URL, then redeploy and check that stored data and files survived.

## Playwright quick start
```
npm i -D playwright-core
node -e "const {chromium}=require('playwright-core');(async()=>{const b=await chromium.launch({channel:'msedge'});const p=await b.newPage();await p.goto(process.env.URL);console.log(await p.title());await b.close()})()"
```
Wait for elements with `waitForSelector(sel, {timeout: 90000})`: free-tier hosts wake slowly.

## Report format
Exact counts, a table of scenario / proof / status, and a plain "Not tested:" list.

## Checklist before saying "done"
- [ ] build and tests run, counts shown
- [ ] every scenario has proof
- [ ] real file and real question tried, in the UI, per role
- [ ] database rows and host logs read
- [ ] deploy live, health ok, restart survived
- [ ] "Not tested" list written
