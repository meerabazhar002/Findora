# TEAM GUIDE – who owns what (fixed), and how we work together

## 0. About the code and fairness
The code in this repository was **prepared with AI assistance**. This guide does not claim that any member "originally wrote" these files. Each member is the **owner/maintainer** of the files below: you must read them, run them, test them, improve them and be able to explain them. Write commit messages about what you really did; the Team Contribution Report must match reality.

## 1. Fixed responsibilities (never exchanged, combined or reassigned)
| Member | Responsible for |
|---|---|
| **Adeena Umer** | Website Homepage · Lost Item Reporting · related C++ functions and APIs |
| **Meerab Azhar** | Found Item Reporting · Search · Automatic Item Matching · related C++ functions and APIs |
| **Aneesa Batool** | Claims and Claim Verification · Admin Panel · Real-Time Notifications · related C++ functions and APIs |
| **All three** | Database integration · frontend–backend integration · testing · final integration |

### Adeena Umer – Homepage and Lost Item Reporting
| Files | Main functions / APIs |
|---|---|
| `src/home_module.cpp` | `getHomeStats()`, `getRecentItems()`, `getAppConfig()` → `GET /api/stats`, `/api/recent`, `/api/config` |
| `frontend/index.html`, `frontend/js/home.js` | the home page |
| `src/lost_module.cpp` | `validateLostItem()`, `saveLostItem()`, `reportLostItem()`, `getMyLostItems()`, `updateMyLostItem()` → `POST /api/lost`, `GET /api/my/lost`, `POST /api/my/lost/update` |
| `frontend/lost.html`, `js/lost.js`, `js/dash_lost.js` | lost form, dashboard tab *My Lost Reports* |
Database: table `lost_items`. Guide: `docs/GUIDE_ADEENA.md`.

### Meerab Azhar – Found Reporting, Search, Automatic Matching
| Files | Main functions / APIs |
|---|---|
| `src/found_module.cpp` | `validateFoundItem()`, `saveFoundItem()`, `reportFoundItem()`, `getMyFoundItems()`, `updateMyFoundItem()` → `POST /api/found`, `GET /api/my/found`, `POST /api/my/found/update` |
| `src/search_module.cpp` | `searchItems()`, `getItemDetail()` → `GET /api/search`, `GET /api/item` |
| `src/match_module.cpp` | `calculateMatchScore()`, `matchItems()`, `getMyMatches()`, `getAllMatches()` → `GET /api/my/matches`, `GET /api/admin/matches` (read only) |
| `frontend/found.html`, `search.html`, `item.html`, `js/found.js`, `search.js`, `item.js`, `js/dash_found.js` | found form, search, details, *My Found Reports*, *Possible Matches* cards |
Database: tables `found_items`, `matches`. Guide: `docs/GUIDE_MEERAB.md`.

### Aneesa Batool – Claims, Admin Panel, Real-Time Notifications
| Files | Main functions / APIs |
|---|---|
| `src/claims_module.cpp` | `submitClaim()`, `getMyClaims()`, `verifyClaim()`, `updateClaimStatus()`, `getAllClaims()` → `POST /api/claims`, `GET /api/my/claims`, `/api/admin/claim`, `/api/admin/claims`, `/api/admin/claim-status` |
| `src/admin_module.cpp` | `adminGetStats()`, `adminGetItems()`, `adminUpdateItemStatus()`, `adminDeleteItem()` → `/api/admin/…` |
| `src/notification_module.cpp`, `src/websocket.cpp` | `sendNotification()`, `getNotifications()`, `markNotificationsRead()`, `pushToUser()` … → `GET /api/notifications`, `POST /api/notifications/read`, **WebSocket `/ws`** |
| `frontend/claim.html`, `admin.html`, `js/claim.js`, `js/admin.js`, `js/admin_claims.js`, `js/realtime.js`, `js/dash_claims.js` | claim page, admin panel, WebSocket client, *My Claims*, *Notifications* |
Database: tables `claims`, `notifications`. Guide: `docs/GUIDE_ANEESA.md`.

### Shared by all three (database, frontend–backend, testing, final integration)
`src/Item.h`, `src/Network.h`, `src/server.cpp`, `src/main.cpp`, `src/database.cpp`, `src/db_items.cpp`, `src/utils.cpp`, `src/crypto.cpp`, `src/upload.cpp`, `src/auth_module.cpp`, `database/schema.sql`, `database/sample_*`, `config/*`, `frontend/js/common.js`, `js/items-ui.js`, `js/imageform.js`, `js/auth.js`, `login.html`, `dashboard.html`, `js/dashboard.js`, `css/style.css`, `404.html`, `.bat`/`.sh` scripts, `tests/*`, `tools/*`. Nobody changes these alone (section 4). Everybody must understand how their own module uses them (`docs/GUIDE_COMMON_FLOW.md`).
The generated list of every file with owner and functions: **`docs/FILE_MAP.md`**.

## 2. How the modules connect
`reportLostItem()` (Adeena) and `reportFoundItem()` (Meerab) call `matchItems()` (Meerab), which calls `sendNotification()` (Aneesa), which calls `pushToUser()` (Aneesa) → the owner's browser. The home page (Adeena) links to search (Meerab), the forms and the claim process (Aneesa). `submitClaim()`/`updateClaimStatus()` (Aneesa) read found items (Meerab) and set lost items (Adeena) to `Resolved`. `verifyClaim()` (Aneesa) uses `calculateMatchScore()` (Meerab). Status words (never invent new ones): lost `Open / Possible Match / Resolved` · found `Available / Claim Pending / Claimed` · claim `Pending / Approved / Rejected`.

## 3. A genuine task for each member (review → improve → test → commit)
**Everyone first:** (a) extract the whole ZIP, build and run on Windows and fill the checklist in `docs/TESTING.md` section C; (b) read your guide; (c) explain one function of your module to a teammate.
| Member | Review | Improve (small, safe) | Test |
|---|---|---|---|
| **Adeena** | Compare `validateLostItem()` with `validateItemForm()`; read `getHomeStats()` and explain why the numbers are never invented | Add "a lost date may not be older than one year" in both places; add a fifth statistic card (tell the team: API change) | Add 3 lost-form tests to `tests/api_test.py`; test the home page at 1366×768 and on a phone |
| **Meerab** | Predict the points of 5 pairs, then check on screen; explain the safety rule | Add a synonym list (phone = mobile) to `scoreName()`, or a *location* filter to `searchItems()` | Write 5 search tests; document one pair the rules miss |
| **Aneesa** | Watch the WebSocket frames in DevTools; draw `sendNotification()` → `pushToUser()` → `realtime.js` | Add `cancelClaim()` with a button in `dash_claims.js`, or an admin claim date filter | Run the reconnect test by hand on Windows; test 3 tabs of one user |

## 4. Rules that stop us overwriting each other
1. Edit only your own files. A change in a **shared** file: tell the group first; one person edits in a **small separate branch/PR**; the others pull before continuing.
2. `Item.h` and `schema.sql` are contracts: never rename a field or change a function's parameters alone.
3. Branches: `adeena-lost-module`, `meerab-found-matching`, `aneesa-claims-admin`; pull `main` into your branch every day.
4. Merge only through a Pull Request; after each merge **everybody** builds, runs and does the demo script (final integration is shared).
5. Never commit `findora.exe`, `build/`, `data/findora.db`, `data/uploads/*`, **`config/settings.txt`** (`.gitignore` blocks them).

## 5. Final presentation
| Presenter | Topics |
|---|---|
| Adeena | The problem, the home page, lost reporting with photo upload |
| Meerab | Found reporting, search, **automatic matching** (points table, match cards) |
| Aneesa | Claims, admin verification, **real-time WebSocket notifications** (live demo with two browsers) |
| All three | Architecture (browser → C++ → SQLite), testing results, limitations, how the parts were integrated |

## 6. Testing responsibilities (shared by all; test IDs in `docs/TESTING.md`)
Adeena – homepage (H*, HM*), lost form (L*, A*, U*); Meerab – found form, search, matching (F*, S*, M*); Aneesa – claims, admin, notifications, WebSocket (C*, D*, AD*, W*, N*, RT*, RC*, Z*). Everybody – the Windows checklist and the final demo.
