# Findora – Making Every Find Count
**NUST Lost & Found Management System** · ICT & Fundamentals of Programming · Class BSAI26-A

| Team member | Responsibility (fixed) |
|---|---|
| **Adeena Umer** | **Website Homepage** · **Lost Item Reporting** · related C++ functions and APIs |
| **Meerab Azhar** | **Found Item Reporting** · **Search** · **Automatic Item Matching** · related C++ functions and APIs |
| **Aneesa Batool** | **Claims and Claim Verification** · **Admin Panel** · **Real-Time Notifications** · related C++ functions and APIs |
| **All three** | **Database integration · frontend–backend integration · testing · final integration** |

Findora is a web application: **HTML + CSS + JavaScript** in the browser, **C++** on the server (its own small web server, the matching rules, the WebSocket server), **SQLite** as database. Students and staff report lost or found items (with an optional photo), search, see possible matches with a score and reasons, send claims and receive **live notifications**; the admin verifies ownership before handover.

> ## ⚠ START HERE – never open `index.html` by double-clicking it
> Findora is a program that **serves** the website. If you open `frontend/index.html` from inside the ZIP or by double-clicking, the page looks broken (no styles, no data) because only that file is loaded and there is no C++ server behind it. **Extract the whole ZIP → `build.bat` → `run.bat` → open http://localhost:8080.** (`START_HERE.html` repeats these steps; the pages themselves now explain the problem if it happens.)

> ## Honest status
> * Built and tested on **Linux** (g++ 13, SQLite 3.45.1, headless Chromium): **0 compiler warnings, 131/131 backend tests, 101/101 real-browser tests** (`docs/TESTING.md`).
> * **Windows 11 has NOT been tested** by the person who prepared the project. The Windows scripts and Winsock code are unverified: **Windows compatibility is not claimed** until your team has done the checklist in `docs/TESTING.md` (section C).
> * SQLite's source files are not included (no internet where this was prepared): `setup_sqlite.bat` downloads them once.
> * **Crow is not used** (see the technology table). The web server is our own `src/server.cpp`.

## 1. What the application does
* **Home page (Adeena):** two-column hero with search bar, *Report Lost Item* / *Report Found Item*, trust message; statistic cards (Lost Reports, Found Reports, Automatic Matches, Items Returned); Recently Reported Items; Browse by Category (Electronics, Accessories, Documents, Books, Bags, Others); How Findora Works; Possible Match section; call to action; Lost & Found Desk information; footer. All numbers and items come from the database; an empty database shows honest empty states; sample data is labelled **DEMO MODE**.
* **Lost reporting (Adeena):** form with category list, colour, place (editable suggestions), date picker, description, contact, optional photo with preview; validation in browser and C++.
* **Found reporting, search, matching (Meerab):** found form; search with words, category, lost/found, hide-resolved; item details; **automatic matching** by C++ rules (no AI) with score, per-rule points, reasons, *View possible match* and *Submit a claim*.
* **Claims, admin, notifications (Aneesa):** claim with proof; admin panel (summary cards, lost/found reports, pending/approved/rejected claims, **ownership verification dialog**, status management, delete, read-only matches, notification log); **WebSocket notifications** with bell, unread count, history, links, reconnection.
* **Shared:** accounts (register/login, hashed passwords, sessions), SQLite database, user dashboard (My Lost Reports, My Found Reports, Possible Matches, My Claims, Notifications), design system.

## 2. Technologies: proposal versus reality
| Technology in the proposal | What the project really uses |
|---|---|
| C++ | C++17 (standard library only) |
| HTML, CSS, JavaScript | yes, no framework; Poppins font bundled |
| SQLite | **yes** – SQLite 3 via its C API, prepared statements (`Query` class); `database/schema.sql` is executed by the program at every start |
| WebSockets | **yes, real** – own implementation of RFC 6455 (`src/websocket.cpp`, ~200 lines), no polling |
| **Crow** | **No.** Own HTTP server `src/server.cpp` with a router (`routeRequest()`). Crow needs the Asio library, could not be downloaded or tested here, and untested code is risky. Its role (routes, request/response, static files) is done by our code; moving to Crow later means replacing the `if (path == …)` lines by `CROW_ROUTE` handlers that call the same module functions. |
Plain `ws://` only (no TLS), server listens on `127.0.0.1` only. Details: `docs/GUIDE_COMMON_FLOW.md`.

## 3. Folder structure
```
Findora/
├── README.md  START_HERE.html  TEAM_GUIDE.md  GITHUB_GUIDE.md  .gitignore
├── build.bat  run.bat  setup_sqlite.bat  reset_data.bat        (Windows)      build_linux.sh (optional)
├── src/          C++ backend. The owner of every file is written in its first lines
├── frontend/     HTML pages, css/style.css, js/*.js, fonts/ (Poppins), img/
├── config/       settings.example.txt (template; settings.txt is created from it and is NOT uploaded),
│                 categories.txt, locations.txt, desk.txt
├── database/     schema.sql, sample_data.sql, sample_users.txt
├── data/         findora.db and uploads/ appear here at the first start (not uploaded to GitHub)
├── third_party/sqlite/   sqlite3.c and sqlite3.h go here (setup_sqlite.bat)
├── tools/        make_file_map.py, make_guides.py, migrate_v1_text_to_sql.py
├── tests/        api_test.py, ui_test.py, crypto_test.cpp, run_*.sh, result files (*.tsv)
└── docs/         guides, testing report, report, presentation, viva, file map, screenshots/
```

## 4. Documentation map
| File | For |
|---|---|
| `docs/WINDOWS_GUIDE.md` | exact install / build / run steps and troubleshooting |
| `docs/GUIDE_COMMON_FLOW.md` | **everybody:** browser → backend → database flow, Crow comparison, shared tasks |
| `docs/GUIDE_ADEENA.md` · `GUIDE_MEERAB.md` · `GUIDE_ANEESA.md` | **individual learning guides** (files, functions, inputs/outputs, steps, dry runs, C++ concepts, connections, viva Q&A) |
| `docs/FILE_MAP.md` | every file, its owner, its functions (generated from the code) |
| `docs/TESTING.md` | what was tested, results, what was not tested, Windows checklist |
| `docs/Findora_Project_Report.docx`, `Findora_Presentation.pptx`, `Viva_Preparation.docx`, `Team_Contribution_Report.docx` | submission material |
| `TEAM_GUIDE.md`, `GITHUB_GUIDE.md` | teamwork and GitHub |

## 5. Run on Windows 11 (64-bit)
Full steps: **`docs/WINDOWS_GUIDE.md`**. Short version:
1. **Extract the whole ZIP** (right-click → Extract All).
2. Install **MinGW-w64 g++** (GCC 9+; MSYS2 or WinLibs) and add its `bin` folder to PATH; check `g++ --version` in a *new* Command Prompt.
3. Double-click **`setup_sqlite.bat`** once (or copy `sqlite3.c`/`sqlite3.h` into `third_party\sqlite\`).
4. Double-click **`build.bat`** → "SUCCESS: findora.exe was created".
5. Double-click **`run.bat`** → black window (keep it open) and the browser opens **http://localhost:8080**.
6. **First start:** `config\settings.txt` is created from `settings.example.txt`; the admin account is created from it (`admin@findora.local` / `ChangeMe-Admin1` – change it in `settings.txt` and run `reset_data.bat`). The database starts **empty**.
7. **Demo mode (optional):** set `loadSampleData=yes` in `config\settings.txt`, run `reset_data.bat`, start again. Demo students `student1@example.com … student4@example.com`, finders `finder1@example.com … finder4@example.com`, password `Demo@1234`. The website labels demo data with a yellow banner.

## 6. Demo script (about 5 minutes)
Two browsers (or one normal + one private window). Browser 1: log in as the owner and open the **Dashboard**. Browser 2: log in as another user.
1. **Adeena:** show the home page (statistics, categories, recent items; search bar); *Report Lost Item* with a photo (try the empty form first).
2. **Meerab:** Browser 2 → *Report Found Item* with a similar item. **Watch Browser 1: the bell and a toast appear by themselves.** Open *Possible Matches*: score, reasons, bars. Show the search page.
3. **Aneesa:** Browser 1 → *Submit a claim*. Third window: admin → *Claims → Verify* → Approve. Browser 1 shows the decision at once. Close the black window → "Offline – retrying…" → restart → "Live".

## 7. Security in short
Passwords stored as salted hashes; sessions in `HttpOnly` `SameSite=Strict` cookies; 401/403 checks on every protected address; owners change only their own reports; claims are tied to the logged-in user and the item; SQL only with prepared statements; uploads checked by size and file content; contact details only for the owner and the admin; `config/settings.txt` (passwords) is **not** committed; CSRF header and Content-Security-Policy. Limits: e-mail not verified, simple password hashing (not bcrypt), plain `ws://`.

## 8. Limitations (honest list)
Windows build untested; Chromium only; phones emulated only; one request at a time (classroom demo, not load-tested); localhost only; no TLS; e-mail not verified; no password-reset page; login lock-out is kept in memory; matching rules are simple (typos can be missed); photos are not resized; desk information and campus locations are **sample text**, not official NUST data. Out of scope: payments, delivery, GPS/maps, chat, mobile app.
