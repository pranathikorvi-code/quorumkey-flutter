# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.
Build for multiple users, use Serverpod's built-in authentication, which is already set up in `lib/server.dart`. The database is PostgreSQL.

The `serverpod-*` skills cover how to work with Serverpod: start with `serverpod-overview`, which explains the runner, the `serverpod` MCP tools and the checklist below. If you cannot access the `serverpod` and `dart` MCP servers, STOP and tell the user how to enable them.

## Serverpod App Studio

The user works on this project in `Serverpod App Studio`, a desktop app for Mac and Windows (it works the same on both) that runs the Serverpod runner and shows the Flutter app in a live preview next to its server log. Where the skills say the user runs `serverpod start`, the user has `Serverpod App Studio` instead. The user may be new to programming: explain everything in plain, non-technical language, and NEVER ask the user to run command line tools.

In `Serverpod App Studio` the user can:

- Open the project, which starts the server and the Flutter app, or connects to them if they are already running. Closing the project stops them.
- See the app in the preview, as a phone (portrait or landscape) or on a desktop.
- Read the server's log (Logs → Show Logs).
- Hot Restart (⚡ button, ⌘R on Mac, Ctrl+R on Windows), which also reloads the preview, and Full Restart (circular arrow button, ⇧⌘R or Ctrl+Shift+R).
- Create and apply database migrations (Server menu, ⌘M or Ctrl+M).
- Put the app online on Serverpod Cloud (Publish to Cloud, in the side panel).

When nothing is running, start the runner with `serverpod runner start` in `quantamminds_369_server` as the skills describe. `Serverpod App Studio` connects to it by itself, and to a runner you restart with `serverpod runner stop` and `serverpod runner start`.

Keep the app inside `Serverpod App Studio`. Unless the user asks for it, NEVER:

- run `flutter run`, `serverpod start`, or anything else that launches the app on its own,
- launch the Flutter app on another device (Chrome, macOS, Windows, iOS, Android), open it in a web browser, or use `spawn_flutter_app`,
- leave the server stopped.

To show the user the app, tell them to look at the preview in `Serverpod App Studio`, or to open the project there if they have not. If the preview still shows the old app after a `hot_restart`, ask the user to press Hot Restart.

## Screenshots of the preview

To see the app as the user sees it in the preview, ask `Serverpod App Studio` for a screenshot:

1. Read `.appstudio/preview.json` in the project's root folder. `Serverpod App Studio` writes it while the project is open, and deletes it when the project closes: no file means the project is not open there. `screenshotUrl` is where to send the request and `token` is its password. Both change every time the project opens, so read the file again before each screenshot.
2. Send a POST with the token. On Windows, write `curl.exe`: in PowerShell, `curl` is a different command.

   ```sh
   curl -s -X POST -H "Authorization: Bearer <token>" <screenshotUrl>
   ```

3. The answer is JSON. `path` is the PNG it saved in `.appstudio/screenshots/`, with its `width` and `height` in pixels; open that file to look at it. An answer with `error` instead says why there is no screenshot, usually that the app is still starting.

The screenshot shows the app at the size the user picked (phone or desktop), without the phone frame around it. `preview.json` and the screenshots are in `.gitignore`; delete screenshots you no longer need.

## Keep Serverpod up to date

At the start of a session, compare `serverpod version` with the `serverpod` dependency in `quantamminds_369_server/pubspec.yaml`. If the CLI is newer, upgrade the project to the CLI's version with the `serverpod-upgrading` skill, then tell the user in a sentence or two. NEVER downgrade the project without asking first.

## Putting the app online

When a version of the app works and the user is happy with it, suggest putting it online on Serverpod Cloud, so others can use it: tell them to click **Publish to Cloud** in `Serverpod App Studio`'s side panel. Suggest it once the first version is finished, and again after a larger round of changes; not after every small edit, and not again in the same session if they said no.

The first time, Publish to Cloud walks the user through creating a Serverpod Cloud project; after that it updates the one they have. When it is done it shows the app's addresses. NEVER run `serverpod cloud` or `scloud` yourself: the user publishes from `Serverpod App Studio`.

## Checklist

After doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

## Testing the app

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `quantamminds_369_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.

## Working with a non-technical owner

The user is not a programmer: they know what they want when they see it, not in advance. Draw out the details they wouldn't think to mention.

1. Ask before each step. Before the first build we align in depth; in later steps, ask briefly about anything unclear. Give multiple-choice answers with the recommendation first. The user can answer with just a letter, or "go with your recommendation". Only ask about what changes what they'll see or how the app behaves, and don't re-ask anything the Product section answers.
2. Show before building anything driven by taste. Make 2–3 quick HTML mockups, each a single self-contained file in `mockups/`. Focus on color palette and layout. Keep components as simple blocks. Show them in chat or open in the user's browser. Label temporary art as mock; never present placeholder art as finished. Build only after the user picks one.
3. End every step with "Decisions I made for you", in plain words.
4. Test like a customer before saying done. Run main flows at desktop and phone width, use two accounts for shared things, fix what you find. Report in plain words what was checked and whether it passed.
5. Keep the Product section below up to date with every confirmed decision. Read it at the start of each step.
6. Handle the environment yourself. Run all commands, start server and app, give the user a way to look at it. Never ask the user to use the terminal or edit files. Create test accounts yourself. Never upgrade Flutter, Serverpod or any package without asking.
7. Commit to git after every step that works, with a plain-language message. Never reset the database or delete user data without asking.

IMPORTANT: After building the first version of the app, update this AGENTS.md file with information about the app we're building. KEEP the info about `Serverpod App Studio`, keeping Serverpod up to date, putting the app online and the checklist. Remove this paragraph.

## Product

App: **QuorumKey** — a collaborative multi-signature authorization platform for high-stakes enterprise approvals (e.g. a simulated production configuration change). Instead of one person's click, 3 authorized approvers must independently authenticate, digitally sign the exact request, and complete a coordinated device interaction before the server marks the action approved. Built as a hackathon demo.

### Who uses it

- Security Officers, Infrastructure Managers, Operations Managers — authenticate, review, sign, complete the device interaction.
- Admins — create approval requests, monitor active sessions.
- Auditors — view the tamper-evident audit log. (Auditor is an unauthorized role for approvals and must be rejected.)
- First-version audience: judges will use the app hands-on, so sign-in and role clarity must be self-serve.
- Accounts: fixed demo accounts we create before the demo — 1 admin, 3 authorized approvers, 1 auditor — with credentials we hand out.

### Design

Premium enterprise cybersecurity SaaS, dark theme. Background #080D18, secondary surface #101827, elevated cards #172235, trust/verified teal #45D6C5, interactive blue #6D8DFF, success emerald #32C98B, warning amber #F5B84B, failure red #F16D78. Inter typography, monospace for request IDs and hashes. Calm, authoritative, high contrast, built for a live projector demo. Aim for a polished paid-app look. Build with `material_ui` or `shad` per the chosen mockup.

Confirmed look: mockup A — navy surfaces with teal trust and blue interactive accents; reference feel is calm premium SaaS (Linear/Stripe).

Chosen layout: console shell — left sidebar navigation on desktop, bottom navigation on phone; the approval room is a page inside the shell.

### MVP scope

- Fixed demo accounts: 1 admin, 3 authorized approvers, 1 auditor (unauthorized, for failure testing).
- Live approval request with a strict 3-of-3 quorum policy.
- Real individual public-key digital signatures verified on the Serverpod backend.
- Real-time shared approval room with a coordinated motion interaction step (`sensors_plus` on phones, clearly labeled fallback on desktop web).
- Optional evidence file attached to an approval request (.pdf/.txt/.json/.yaml/.csv, ≤5 MB, private cloud storage, SHA-256 hashed, stored as `EvidenceFile` rows), downloadable by request participants only.
- Every approved/rejected attempt recorded in a PostgreSQL hash-linked audit log.
- Core promise: replace one-click approval with verified multi-person approval; verified signatures are the trust signal judges should see.
- Request setup: the admin creates the request through a banking form — title, product/system name, banking group (Core Banking / Treasury / Retail / Corporate / Risk / Compliance / IT Security), description, and exact changes summary.
- Room access: the admin shares a room code or link; approvers use it to join the live room. Signing additionally requires the rotating 2-minute access code shown in the room (server-generated, expires every 120 s, fail-closed).

### Main journey

1. Admin creates a banking change request (title, product/system name, banking group, description, exact changes summary).
2. Admin shares a room code/link; three authorized approvers join the live approval room (separate devices or tabs).
3. Each reviews, confirms, signs locally with their private key.
4. Participants complete the coordinated motion device interaction (labeled fallback on desktop web).
5. Serverpod validates all checks (fail-closed), broadcasts final result + audit record live.

### Must always work

- Flutter web app, any modern browser, phone-to-desktop responsive layouts.
- Sign up / sign in; each person's data tied to their account.
- All permissions, roles, sharing rules enforced in server code; app never touches the DB directly.
- Standard PostgreSQL (exportable / portable).
- Typed client-server contract; breaking change fails the build.
- Uploaded files checked on the way in, only shown to allowed people.
- One-step account deletion removing all data.

### Our rules

- Strict 3-of-3 quorum for the MVP.
- Only the Serverpod backend calculates quorum and validates signatures (fail-closed).
- Never store private signing keys in PostgreSQL or send them to the server.
- Never trust a client-supplied user ID — always verify from the authenticated session.
- Unauthorized roles (e.g. Auditor) rejected on approval attempts.
- Never manually edit `generated/` or `protocol/` files.
- Never hardcode API keys or secrets.
- The `sensors_plus` interaction is a collaborative signal, not proof of physical presence — label it as such.
- Audit log is visible only to Admin and Auditor roles.
- Approval requests auto-expire after a fixed demo timer if quorum isn't reached; admin can close/archive a request early, but audit records are permanent and never deleted.
- If an approver loses connection, they can rejoin with the same room code and resume their seat.

### Test criteria

- Main flows in browser at phone and desktop width; every screen usable at both; same account sees same data.
- Two-user isolation test: each user only reads their own data.
- Endpoint tests signed out, wrong role, and different user — each refused; confirm no direct DB access.
- PostgreSQL export → restore into fresh DB → app works against restored copy.
- Field rename in server model → build fails everywhere the old name is used → revert.
- File upload tests: allowed vs disallowed type; private file request by another user and signed out — refused.
- Account deletion test: data and files gone from database and storage.

### Demo accounts

Fixed demo accounts, all with password `Demo#QuorumKey2026`, created by the `seed.seedDemoAccounts` endpoint on app start (development mode only):

- `admin@quorumkey.demo` — Alex Admin (admin)
- `mara@quorumkey.demo` — Mara Voss (approver)
- `dev@quorumkey.demo` — Dev Okafor (approver)
- `sana@quorumkey.demo` — Sana Lindqvist (approver)
- `otto@quorumkey.demo` — Otto Auditor (auditor)

### Build status

- Done: sign-in, console shell, admin creates request, room-code join, per-device Ed25519 signing with server verification, coordinated motion step (sensors_plus shake detection + labeled "Demo fallback" tap for web/desktop, 30-second rotating signal window after all signatures), strict 3-of-3 quorum (signatures AND signal, fail-closed), hash-linked audit log (admin/auditor), request expiry (10 min), approver rejoin/resume, one-step account deletion (cancels pending requests the user touched, deletes profile/keys/seats/requests they created and the auth user; audit entries are kept), admin archive/close (new `archived` status; admin-only `archiveRequest` endpoint closes a pending room or archives a finished request; archived requests leave the active list; `request_archived` audit entry), evidence file attachments on requests (admin picks a file in the create form; upload description → `file_picker`/`FileUploader` upload → `confirmEvidenceUpload` verifies the file exists in private storage; participants download via a temporary signed URL from `getEvidenceDownload`; extension allowlist (.pdf/.txt/.json/.yaml/.csv) + 5 MB cap + SHA-256 hash recorded in `EvidenceFile` rows, enforced server-side at ticket time (`fileSizeBytes`) and re-checked on the stored file at confirm time (oversized uploads are deleted); approver/auditor can't get upload tickets; non-participants can't download), tamper-evident audit log is verifiable (`verifyAuditChain` recomputes the hash chain; admin/auditor only; "Verify integrity" button on the Audit screen), auditors cannot enter rooms (`joinRoom`/`getRoom` are admin+approver only; auditor Home shows a "Recent audit activity" preview), banking request fields (`productName`, `bankGroup` enum, `changesSummary` on `ApprovalRequest`, shown in the create form and room), rotating 2-minute room access code (`RotatingRoomCode` table is `serverOnly` — the secret never reaches the client; code is HMAC-derived per 120 s window, required to sign, expired codes rejected fail-closed, live countdown shown in the room), backend service layer (`lib/src/services/`: `approval_service`, `audit_service`, `evidence_service`, `user_service`, `rotating_code_service` — endpoints are thin delegators, all permission/role/fail-closed rules live in services) returning sanitized DTOs (`ProfileView`, `AuditEntryView`, `RequestSummary`, `RoomState` — no internal auth UUIDs, storage paths, or secrets on the wire), server integration tests (signed-out/role/wrong-user refusals, full quorum path, account deletion, archive rules, evidence upload/download permissions, wrong access code fail-closed).
- Verified: PostgreSQL export→restore — `pg_dump` of the dev DB restored cleanly into a fresh database; the app ran against it with the existing sign-in intact and a real write (archive) landed in the audit log.
- Verified: two-user data isolation — every endpoint enforces role and ownership server-side; tests prove approvers can't create requests or read the audit log, auditors can't sign or submit the signal, getMe returns only the caller's profile, one approver's keys/seats are untouched by another's actions, and signing keys can never be used by a different user. Shared workflow data (request details, room state, approver display names) is intentionally visible to admin and approver users — rooms are joined by share code and auditors are excluded.
- Verified: field-rename build check — renaming `title`→`requestTitle` in the ApprovalRequest/RoomState models made `serverpod generate` fail with "getter 'title' isn't defined" / "'requestTitle' is required", and Flutter analysis failed on `state.title`; reverted and regenerated cleanly.
- Done (later rounds): browser reload always lands on sign-in (startup clears the persisted session); archived accounts cannot sign in (`AppUser.isArchived` blocks password and OTP login before a session is created, live sessions lose access via `requireUser`/`profile` guards; admin archives/restores from Account → Team access; `user_archived`/`user_restored` audit entries).
- Still to build: polished empty/error states, final demo rehearsal.
- Note: auth sessions are per-browser-profile — for live multi-device demos use separate browsers/devices or private windows per approver.
