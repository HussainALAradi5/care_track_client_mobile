# Project instructions

## Profile

- CareTrack mobile: Flutter, Riverpod 3, Material 3
- Server: `../care_track_server_side`; web: `../care_track_client_side`
- Build and test: `flutter analyze`, `flutter test`; on Windows build with `-Pkotlin.incremental=false`. `flutter pub get` changes the generated plugin registrants under `linux/`, `macos/`, `windows/`: don't commit those
- Docs: `../caretrack-docs`; read the pages of what you change first, and update them in the same change. Current phase: `../caretrack-docs/phases/`
- Roles: platform administrator, doctor, nurse, scheduler, pharmacist, accountant, HR, patient
- Skills: D:/IT/reusable-fullstack-skills (shared, web-mobile); skills in <group>/skills, task prompts in <group>/prompts/tasks; if your tool didn't load a skill, read its SKILL.md there
- CI: pull requests only

## Always

- clean-code-standards on every task. Scope each task across server, web, mobile, and docs; fullstack-contracts when it spans the server and a client.
- Build and test every changed part, reporting exact commands and results. Not run is "Not run".
- One pull request per phase, feature, or fixed issue, after pull-request-review. Delete merged branches.
- No AI attribution in commits, pull requests, code, or docs. Commit, push, or open pull requests only when asked.
- Success responses are bare DTOs and the flat page result, not `{data, meta}`.
