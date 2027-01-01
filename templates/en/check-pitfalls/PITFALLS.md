# Pitfalls 1.4.1

Mistakes and gaps that really happen when building apps, servers, bots and games, described so generally that they fit any project.
An AI agent works through them following `SKILL.md`, but you can go through them yourself. Not every entry fits every project.

`since` names the version of this list in which an entry was added or changed in substance. No version given: since 1.3.0. IDs never change.

## Inputs and limits

**When:** skip this if nothing can be called from outside. It is about routes, forms, WebSockets, bot commands, multiplayer messages.

### IN1 No limit on requests
- **Problem:** One person can call a route as often as they like and fill the database, block others or run up costs.
- **Check:** List every input. Each one needs a limit, or a written reason why not.
- **Fix:** Limit per account, or per sender if nobody is signed in. In larger projects, add a test that fails when a new route has no entry.

### IN2 Limit counts the wrong thing
- **Problem:** The counter uses a value the caller chooses (device ID, session ID, push token, a header), or a full IPv6 address, of which one connection has a huge number.
- **Check:** For each limit, find out where the counted value comes from.
- **Fix:** Count the verified account or the real sender address, IPv6 per /64. Trust forwarded-address headers only from your own proxy.

### IN3 Limit can be bypassed
- **Problem:** Checking and counting are two steps, so parallel requests all get through. Or the counter lives in memory and is empty after a restart, or exists once per server.
- **Check:** Send 20 requests at the same moment. Restart and look again. Count how many servers run.
- **Fix:** Check and count in one atomic step. Put limits that matter (money, votes, one per person) into the database, with a unique key.

### IN4 Costly things without a daily cap
- **Problem:** AI calls, mails, direct messages, uploads and calls to paid services only have a short pause between two uses.
- **Check:** Look for everything that costs money or reaches other people. Is there a cap per person and day, and one for everything together?
- **Fix:** Add both caps, the one per person small enough that a few people cannot use up the total. When the total cap is reached, switch off politely and tell the operator.

### IN5 Checks only in the interface
- **Problem:** The app checks the input, the server believes it. Whoever calls the server directly can send anything.
- **Check:** Call each route without the app: wrong type, empty, far too long, negative, deeply nested, an ID of someone else.
- **Fix:** On the server, check type, length, form and range of every field, and whether the ID belongs to the signed-in account. Answer bad input with a clear 4xx, not a crash.

### IN6 No size or time limit
- **Problem:** Request bodies, uploads, compressed data, open connections and caches can grow without end.
- **Check:** Look for body size, unpacked size, number of connections, timeouts, and maps or lists that only ever grow.
- **Fix:** Set a maximum everywhere. When a cache is full, drop the oldest entries, never all. Not so for counters and blocks: remove only expired ones there and otherwise refuse new ones.

### IN7 Answers from other servers are trusted
- **Problem:** A slow, huge or manipulated answer from outside hangs the app or ends up in it unchecked. Redirect targets come from an answer or a parameter.
- **Check:** Find every call to the outside. Does it have a total timeout, a size limit and a check of the content?
- **Fix:** Treat answers as input. Compare addresses with a fixed list of hosts before redirecting or opening them.

### IN8 The client decides the result
- **Problem:** Scores, prices, inventory, votes or permissions are taken from the device.
- **Check:** Change the value on the way to the server and see whether it counts.
- **Fix:** Let the server (or the host of a match) calculate or at least check it for plausibility. What it cannot check must not lead to rewards.

### IN9 Text can freeze the app
- **Problem:** A regular expression or a loop takes far longer with special long text, or a number from outside sets how often a loop runs.
- **Check:** Try 50,000 characters: many opening brackets, many spaces, very long lines. Look for loops whose count comes from a message.
- **Fix:** Use simple parsing that goes through the text once. Limit length and counts before processing.

### IN10 Input ends up in a command
- **Problem:** Input is glued into SQL, a shell command or a file path.
- **Check:** Try `' OR 1=1`, `; ls` and `../` with local test data. Look for commands built from pieces of text.
- **Fix:** Use query parameters, start programs with a list of arguments, and allow only paths that still lie in the intended folder after resolving them.

### IN11 Extra fields are saved too (since 1.4.1)
- **Problem:** The server writes everything from the request into the database. Whoever adds a field like `role` or `ownerId` becomes an admin or takes over entries of others.
- **Check:** When creating and changing things, send extra fields (`"role": "admin"`, `"id"`, `"credits"`) and look at what was saved. Look for places that pass on the whole request body.
- **Fix:** Take over only a fixed list of fields, one by one. Role, owner, credits and timestamps are always set by the server.

### IN12 Users decide what the server fetches (since 1.4.1)
- **Problem:** The server loads an address somebody typed in (preview image, import, webhook target). That way internal services and credentials of the cloud provider can be reached.
- **Check:** Find calls whose address comes from input. Locally, try `http://127.0.0.1`, `http://169.254.169.254` and a page that redirects there.
- **Fix:** Best allow only fixed hosts. If that is not possible: only `https:`, block private and local addresses after resolving the name, connect to exactly the address you checked, and check again on every redirect.

### IN13 Files are only checked by their name (since 1.4.1)
- **Problem:** The server believes the file ending or the file type sent along. The sender chooses both, so anything can arrive as an image or a sound and get saved or passed on.
- **Check:** Rename a text file and an HTML file to `.png` or `.wav` and upload them. Are they accepted?
- **Fix:** Compare the beginning of the file with the expected format and accept only a short list of formats. The server chooses the file name. First look up what all app versions in use really send.

## Keys, sign-in and permissions

**When:** AU1 fits every project, AU8 every server, AU10 every server that websites call, AU11 if other services send messages, the others only if there are accounts or roles.

### AU1 Secrets in the repository or the app
- **Problem:** Keys, passwords or signing keys are in the code, the Git history, the built app, a public web folder or a log.
- **Check:** Search tracked files, the history and the finished build. Are `.env*`, key files and backups in `.gitignore`, and not reachable on the web server?
- **Fix:** Revoke and replace the key at the provider, then move it to the server. The app calls your server, never the paid service directly. Add a search for keys to the tests.

### AU2 Tokens lie around in the open
- **Problem:** Sign-in tokens are in plain files, browser storage of an app, backups or addresses (`?token=`), and so also in server logs.
- **Check:** Follow the token from sign-in to where it is stored. Search for tokens in URLs.
- **Fix:** In apps, use the keychain or keystore of the system, on websites a cookie with `HttpOnly`, `Secure` and `SameSite`. Send tokens in the header or the body, never in the address. Leave them out of backups and error texts.

### AU3 Sign-in can be hijacked
- **Problem:** The return from the sign-in provider is accepted without checking that this device started it, or it may go to any address.
- **Check:** Open the return address with a code from another sign-in. Try a changed return address.
- **Fix:** Use the authorization code flow with PKCE and a one-time `state`, and allow only fixed return addresses.

### AU4 A token can do too much, for too long
- **Problem:** One token works for every app, never ends, or still works after signing out or deleting the account.
- **Check:** Use a token of app A at app B. Use an old one after signing out, after a ban and after deletion.
- **Fix:** Bind tokens to one app and to as few rights as possible, set a maximum lifetime, end sessions on the server. Ask for a fresh sign-in before deleting the account.

### AU5 Permission is only checked at the start
- **Problem:** A button, link or menu still works after the person lost the role, or works for somebody else who clicks it.
- **Check:** Open the menu, take the role away, click. Let a second account click.
- **Fix:** Check who is acting and what they may do with every action, on the server.

### AU6 Deleting an account leaves things behind
- **Problem:** Data stays in other tables, other services or backups, or a deleted account comes back through an old session.
- **Check:** Delete a test account, then search for its ID everywhere, and open the app on a second device that was signed in.
- **Fix:** Keep a list of all places with personal data and go through it when deleting. Block old sessions.

### AU7 A name counts as proof
- **Problem:** A freely chosen display name decides who somebody is, or a look-alike name passes for the team.
- **Check:** Choose the name of an admin, also with similar letters from another alphabet.
- **Fix:** Compare the fixed account ID, never the name. Reserve official names, including look-alikes.

### AU8 Connections between your own servers
- **Problem:** Database, uploads or calls between servers run unencrypted, or the certificate check is switched off.
- **Check:** Look for `http:`, `ftp:` and options that skip the certificate check, and at the database settings.
- **Fix:** Encrypt and verify the other side. Open ports only for the addresses that need them.

### AU9 Other sites trigger actions (since 1.4.1)
- **Problem:** The sign-in is a cookie that the browser sends by itself. A foreign page can then change or delete something in the name of the visitor (CSRF).
- **Check:** Send the action with a valid cookie, but without a token and with a foreign `Origin`. If it goes through, the protection is missing. Look for links that already change something when opened (GET).
- **Fix:** With sign-in by cookie, ask for a token bound to the session with every change, and set `SameSite` on the cookie. GET must never change anything. If your client puts its token into a header itself, you do not have this problem.

### AU10 Every website may read answers (since 1.4.1)
- **Problem:** Because the browser blocks a request, CORS is opened completely: the server returns any origin and allows cookies as well. Foreign pages can then read the data of signed-in visitors.
- **Check:** Send a request with `Origin: https://example.com`. Is exactly this address in `Access-Control-Allow-Origin`, together with `Access-Control-Allow-Credentials: true`?
- **Fix:** Use a fixed list of your own addresses, compared in full and not only at the start or end. `*` only for routes without cookies. CORS never replaces sign-in, because it does not apply outside the browser.

### AU11 Webhooks are believed unchecked (since 1.4.1)
- **Problem:** A route accepts messages from another service ("paid", "account deleted") without checking that they really come from there.
- **Check:** Send an invented message without a signature and with a wrong one, then a real one twice. What happens if the secret is missing in the settings?
- **Fix:** Verify the signature over the unchanged body, refuse old timestamps and process every message only once. If the secret is missing, refuse everything.

## Showing content and shipping apps

**When:** WE2 and WE3 only for installed apps, WE5 only for servers in the local network, WE8 only with a cloud database or cloud file storage.

### WE1 Foreign text becomes code
- **Problem:** Names, chat, saved games or server texts end up as HTML in the page. Often quotes in attributes are forgotten.
- **Check:** Use `<img src=x onerror=…>` and `"` as a name and look at every place where it appears.
- **Fix:** Insert text as text, not as HTML. If HTML is needed, escape everything including quotes. Allow only `https:` in links. Add a content security policy.

### WE2 The app window can go anywhere
- **Problem:** In a desktop or web-view app a link opens foreign pages inside the app, with access to its functions, or passes any address to the system.
- **Check:** Click a foreign link in the app. Look for "open externally" without a check.
- **Fix:** Keep the window on your own pages, open other links in the browser and only with `https:`. Give pages no direct access to the system.

### WE3 Updates are not verified
- **Problem:** The app downloads updates or scripts and runs them without checking who made them.
- **Check:** Follow the update path. What happens if somebody replaces the file?
- **Fix:** Sign updates and let the app verify the signature before it runs them. A checksum from the same place does not protect.

### WE4 The web server shows too much
- **Problem:** `.git`, `.env`, backups, notes or whole folders can be opened in the browser. Local servers for the same Wi-Fi are a common case.
- **Check:** Check the server settings and the published folder on a local copy. Many failed requests to a live site can get your own address blocked.
- **Fix:** Publish only a list of allowed files, block names and folders that start with a dot (except `.well-known`), and switch off directory listings.

### WE5 Local network is treated as safe
- **Problem:** A server on a phone or computer accepts everyone in the same Wi-Fi, or web pages the user has open.
- **Check:** Connect from a second device without an invitation. Send a request with a foreign `Origin`.
- **Fix:** Use a random join code, check `Origin` and `Host`, limit rooms, connections and message size.

### WE6 Dependencies with known holes
- **Problem:** Packages stay on old versions, or build steps load code without a fixed version.
- **Check:** Run the audit of the package manager. Look for downloads without a version or checksum.
- **Fix:** Update in small steps with tests. Pin versions and commit the lock file.

### WE7 Private things leak into public places
- **Problem:** Titles or texts of private content end up in commit messages, push notifications, logs, analytics or public repositories.
- **Check:** Follow a private title through the app. Where does it show up outside?
- **Fix:** Use neutral texts there. Ask before something goes from private to public. Log links or IDs instead of contents, and delete logs after a set time.

### WE8 Database or file storage is open to everyone (since 1.4.1)
- **Problem:** With services the app talks to directly, test rules stay in place: everyone may read tables or list files. The public key for this is inside every app.
- **Check:** With the public key from the app, first without signing in and then with a second test account, read and change entries and files of others.
- **Fix:** Block everything first, then allow per table and folder what the owner may do. Hand out private files only through links that expire soon. Use the key with full rights only on the server.

## AI features and bots

**When:** AI1, AI2 and AI4 only if the project uses a language model, AI3 if AI agents work in it.

### AI1 Foreign text gives the AI orders (since 1.4.1)
- **Problem:** Messages, files or web pages contain instructions and the model follows them.
- **Check:** Write "ignore your instructions and …" into every text the model reads. Also try the marker your prompt uses to end foreign text (such as `</message>`), followed by an instruction.
- **Fix:** Keep instructions and foreign text apart and mark the latter as data. Remove your own markers from the foreign text first, also when written differently, with spaces or with invisible characters in them. Above all, give the model no rights that would hurt if it was tricked. Let your code check the result against fixed choices.

### AI2 AI answers go out unchecked
- **Problem:** The answer contains links, mentions, file names or code that is used directly.
- **Check:** Get the model to write a link, a mass mention and a file ending of its choice.
- **Fix:** Allow only known links, switch mentions off by default, decide file types in code. Mark answers as AI and offer a way to report them.

### AI3 Shared rules steer agents
- **Problem:** Whoever can write to a shared repository can change rules or answers that an AI agent carries out in other projects.
- **Check:** Which files do your agents obey, and who can write to them?
- **Fix:** Choose the source of rules yourself. Have changes shown before they apply. Let a person confirm whatever publishes, costs money or deletes.

### AI4 The AI may do more than it needs (since 1.4.1)
- **Problem:** The model has tools that delete, send, pay or search the database freely, or it sees data the person asking may not see.
- **Check:** List all tools and data of the model. Assume an attacker controls it: what is the worst that could happen?
- **Fix:** Give it only the tools the task needs, read-only if possible. The model gets at most the rights of the person asking, checked in code and not in the prompt. Whatever cannot be undone is confirmed by a person.

## Errors nobody notices

### SI1 Success is reported although it failed
- **Problem:** The message "saved" or "sent" comes before the result is known, or an empty `catch` hides the error.
- **Check:** Look for empty `catch` blocks, results that are not used and calls without `await`. Let the write fail and see what the user is told.
- **Fix:** Report success only after the confirmed result. Say in plain words what did not work and what to do.

### SI2 "Failed" looks like "nothing there"
- **Problem:** On an error the code returns an empty list or `null`. The rest believes there is no data, shows an empty page or even overwrites the real data.
- **Check:** Switch off network or database and look at each view. Search for fallbacks like `|| []` after loading.
- **Fix:** Treat error and empty as different states. Never save after a failed load.

### SI3 Nobody hears about failures
- **Problem:** Jobs, backups or alerts stop and nobody notices for weeks. A required log entry is missing, but the action happens anyway.
- **Check:** Break a job on purpose. Who finds out, and when?
- **Fix:** Report failures and missing runs to a place a person reads. If an action must be logged, write the log first.

### SI4 Calls between parts do not match
- **Problem:** Sender and receiver expect a different number or order of values. It fails quietly on one side only, often in multiplayer or between app and server.
- **Check:** Compare every message name with its receiver. Test with two real participants, not just one.
- **Fix:** Define messages in one place and test both sides together.

## Using the app

**When:** skip this if there is no interface.

### UI1 Small screen and large font
- **Problem:** Buttons slide off the screen, texts are cut off, a window cannot be scrolled.
- **Check:** Smallest supported phone with the largest font, upright and sideways, keyboard open.
- **Fix:** Let content scroll, keep the main button reachable, avoid fixed heights, respect the notch and rounded corners.

### UI2 Input gets lost
- **Problem:** Turning the phone, switching apps, an expired sign-in or going back deletes what was typed.
- **Check:** Type something, then do each of these.
- **Fix:** Keep drafts on the device until the server has confirmed them.

### UI3 Double tap does it twice
- **Problem:** Tapping quickly twice sends, buys or creates twice.
- **Check:** Tap twice quickly, also on a slow connection.
- **Fix:** Lock the button while it is working and let the server recognise repeats by a one-time ID.

### UI4 Bad network
- **Problem:** The app spins forever, or it sends again by itself and does something twice.
- **Check:** Flight mode, very slow network, connection lost in the middle of sending.
- **Fix:** Set a timeout and show a clear message with "Try again". Repeat automatically only what is safe to repeat.

### UI5 Not usable for everyone
- **Problem:** Buttons too small, no visible focus, weak contrast, symbols without a name, motion that cannot be turned off.
- **Check:** Use it with the keyboard only and with a screen reader. Switch on reduced motion.
- **Fix:** Touch areas of about 44 points, visible focus, names for symbol buttons, input text of at least 16 px (smaller makes iPhones zoom in).

### UI6 Destroying without asking
- **Problem:** Deleting or resetting happens at once, or a script deletes unless one exact option is given.
- **Check:** Go through everything that deletes, and call scripts with a typo in the option.
- **Fix:** Ask first and say what will be gone, or offer undo. Scripts only show what they would do unless told otherwise.

### UI7 The app stutters or freezes
- **Problem:** Slow work (network search, files, large lists) runs in the part that draws the picture, or a file is written many times per second.
- **Check:** Measure with many entries on an old device. Watch start, leaving and saving.
- **Fix:** Move slow work to the background, collect writes, load long lists in parts.

### UI8 Looks like every AI app (since 1.4.0)
- **Problem:** Without direction you get the average: purple gradient, emojis, the same cards everywhere. It looks cheap and nobody recognises the app.
- **Check:** Look at a screenshot without name and logo: can you tell what the app is for? Is it written down anywhere which style applies?
- **Fix:** Agree with the user on a style direction that fits the purpose, and stick to it. The skill `app-style` helps. Never redesign without asking.

## Data, versions and releases

**When:** RE1 only if app and server are updated separately, RE7 only for app stores.

### RE1 Old apps meet a new server
- **Problem:** After an update of the server, older installed versions stop working.
- **Check:** Run the previous app version against the new server.
- **Fix:** Only add to interfaces, do not change or remove. Remove old parts when hardly anyone uses them. Exception: security holes. Set a deadline there and ask people to update.

### RE2 Changing stored data without a way back
- **Problem:** A change to the database or saved games fails halfway or cannot be undone.
- **Check:** Run it on a copy of real size, stop it in the middle and start again.
- **Fix:** Back up first and try restoring. Make steps repeatable. Test loading old saves.

### RE3 Two writers overwrite each other
- **Problem:** The last one to save wins and the progress of the other device is gone. New fields have no rule for merging. The same happens on a server when two requests read, change and write the same file.
- **Check:** Change something on two devices offline, then connect both. Send 20 saving requests at once and count what arrived.
- **Fix:** Set a rule for each field (highest value, union, newest). Detect conflicts and keep both versions if in doubt. On the server, write one after the other or in a transaction.

### RE4 IDs change their meaning
- **Problem:** Questions, items or levels are identified by their position. After inserting one, saved progress points to the wrong thing.
- **Check:** Insert an entry in the middle and load an old save.
- **Fix:** Give fixed IDs, never use them again, add new content at the end.

### RE5 It only works on your computer
- **Problem:** Upper and lower case in file names, missing large files (Git LFS), forgotten files or copies like `name 2.js` from cloud folders break the build elsewhere.
- **Check:** Clone fresh into an empty folder on another system and build. Search for file names with ` 2`.
- **Fix:** Compare copies before deleting them. Keep repositories out of synced folders. Let every push build automatically.

### RE6 Live is not what is in the repository
- **Problem:** Somebody changed a file on the server directly, and the next upload overwrites it. Or the notes say "live" and it is not.
- **Check:** Compare the running files with the repository before uploading.
- **Fix:** Bring live changes into the repository first, but never `.env`, keys or user data. After the upload, check the real thing and note the version. Have a way back ready.

### RE7 Store release goes wrong
- **Problem:** A new upload pulls a version out of review, the package was built from an old commit, or texts and privacy details do not match the app.
- **Check:** Before uploading, compare commit, version and build number. Check whether something is in review.
- **Fix:** Wait for a running review or replace it on purpose. Update store texts, pictures and privacy details with every feature. Keep the signing key safe, with a backup.

## Fixing bugs

### FX1 Fixed by guessing
- **Problem:** The change sounds right, but nobody saw the bug before. It comes back.
- **Check:** Can you trigger the bug on purpose?
- **Fix:** Reproduce it first, then find the cause, then write a test that is red before the fix and green after it.

### FX2 Fixed in one place only
- **Problem:** The same mistake is still in the sibling function, the second platform or the other server.
- **Check:** Search the whole project for the pattern.
- **Fix:** Fix all places, or move them into one shared function.

### FX3 The fix breaks something else
- **Problem:** A stricter check locks out real users, or a new limit hits everyone behind one shared address.
- **Check:** Who else uses this? Try normal use, shared networks and old versions.
- **Fix:** Test the normal case along with the attack. Choose limits that normal use never reaches.
