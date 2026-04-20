# Mac Classroom Kiosk Deployment Kit

This pack gives you two things:

1. A small Vercel-ready Node.js web app starter.
2. A Mac kiosk launcher that opens Google Chrome in app+kiosk mode to a single URL.

## What this kit does

- Opens a chosen URL in Chrome app mode.
- Runs Chrome fullscreen using kiosk mode.
- Auto-starts at login for the chosen student account using a LaunchAgent.
- Gives you install, uninstall, and URL-change scripts.

## What this kit does not do

- It does **not** provide hard OS-level lockdown.
- A determined student may still escape by restart, Force Quit, or other local actions.
- For exam-grade lockdown, use MDM / managed device controls.

## Folder structure

- `web-app/` — deploy this to Vercel.
- `mac-scripts/` — run these on each MacBook student account.

---

## Part 1: Deploy the web app to Vercel

### Local test

```bash
cd web-app
npm install
npm run dev
```

Open:

```bash
http://localhost:3000
```

### Deploy to Vercel

```bash
git init
git add .
git commit -m "Initial classroom kiosk web app"
vercel
```

After deployment, note your final URL, for example:

```bash
https://classroom-kiosk.vercel.app
```

You can replace the starter page with your real app, or change the kiosk URL later to any route such as:

```bash
https://classroom-kiosk.vercel.app/assessment/year9
```

---

## Part 2: Install the kiosk on a MacBook

### Requirements

- macOS user account for the student
- Google Chrome installed in `/Applications`
- access to Terminal

### Install

```bash
cd mac-scripts
chmod +x *.sh
./install-kiosk.sh
```

Paste in your full deployed Vercel URL when prompted.

That script will:

- save the kiosk URL to `~/.classroom-kiosk.env`
- install the launcher script to `~/.local/bin/classroom-kiosk-launch.sh`
- install a LaunchAgent to `~/Library/LaunchAgents/com.classroom.kiosk.plist`
- auto-load the agent for that user

### Start immediately

```bash
~/.local/bin/classroom-kiosk-launch.sh
```

### Change the URL later

```bash
./change-url.sh
~/.local/bin/classroom-kiosk-launch.sh
```

### Remove the kiosk

```bash
./uninstall-kiosk.sh
```

---

## Recommended classroom hardening

For each student account on the MacBook:

- use a standard user, not admin
- remove Terminal from the Dock
- remove System Settings from the Dock
- turn on automatic login only if your school permits it
- disable Hot Corners
- auto-hide the Dock
- keep only Chrome visible if practical

---

## Teacher exit code helper

The included `teacher-exit.scpt` is an AppleScript example that closes kiosk Chrome if the passcode entered is `1234`.

Important:
- change that code before use
- save it as an app with Script Editor if you want a clickable teacher-only exit tool

---

## Chrome flags used

The launcher uses these important flags:

- `--kiosk`
- `--app=<URL>`
- `--no-first-run`
- `--disable-session-crashed-bubble`
- `--incognito`

---

## Rollout pattern for a class set

1. Deploy the web app once to Vercel.
2. Test the final URL on one MacBook.
3. Run the install script on one student account.
4. Reboot and confirm auto-start.
5. Clone the same setup to the rest of the MacBooks.

---

## Suggested next upgrades

- add teacher PIN inside your web app
- add session timer inside your web app
- add a teacher dashboard route on Vercel
- add a heartbeat / attendance check from each student browser
- add auto-refresh or remote close logic inside the app
