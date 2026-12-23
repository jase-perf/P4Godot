
<p align="center">
  <img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/header.jpg" alt="The Perforce bee and Godot robot plushes in front of the Godot editor" width="850">
</p>

# P4Godot

**Use Perforce without leaving the Godot editor.**

Perforce P4 is a version control system: a server that keeps every version of
every file in your game, so a whole team can work on it without overwriting
each other. Game studios use it because it handles big art files well. It
used to be called Helix Core, and you'll see it written as "P4".

P4Godot (P4G for short) brings it into Godot 4. Start changing a file and it
offers to *check the file out* — to tell the server you're working on it.
Everything you've changed is put in a "changelist" in a panel at the bottom of the editor,
where you can compare it against the server's copy and send it to your team.
No alt-tabbing to another program.

New to version control? This page assumes you've never used it. P4
words that show up — *open*, *revert*, *check out* — are
all in the [glossary](https://github.com/jase-perf/P4Godot/blob/main/docs/glossary.md).

P4Godot is written in GDScript, so there's nothing to compile. Behind the
scenes it runs `p4`, Perforce's command-line program, for you.

<p align="center">
  <img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/hero-checkout.gif" alt="Typing in a script that isn't checked out: P4Godot asks to check it out, and after Check Out the file is listed under Default changelist in the P4G panel" width="760">
</p>

## What you get

<table>
  <tr>
    <td width="50%"><a href="#the-p4g-panel-everything-you-have-changed"><img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/changelist-dock.png" alt="The P4G panel listing changed files by changelist, with a file's right-click menu open"></a></td>
    <td width="50%"><a href="#diff-viewer"><img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/diff-viewer.png" alt="The diff viewer showing a script's changed lines side by side"></a></td>
  </tr>
  <tr>
    <td><b>One panel for everything you've changed.</b> Compare, revert, move between changelists, and submit with a confirmation that lists every file.</td>
    <td><b>See exactly what changed</b> before you send it: diff your copy beside the original</td>
  </tr>
  <tr>
    <td><a href="#files-you-edited-in-photoshop-blender-or-anywhere-else"><img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/watcher.png" alt="Files changed outside Godot, listed in the panel"></a></td>
    <td><a href="#a-files-history"><img src="https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/history.png" alt="A file's history: who changed it, when, and why"></a></td>
  </tr>
  <tr>
    <td><b>Art edited outside Godot is caught too.</b> Files you change in Photoshop or Blender are checked out for you, or just listed for you if you don't want automatic checkout.</td>
    <td><b>Every file's history</b>: who changed it, when, and why, with any previous version just a click away.</td>
  </tr>
</table>

Also: [Get Latest](#getting-everyone-elses-work) that gets updated from others on your P4 server,
[shelves](#shelving-share-work-without-submitting-it) for storing or sharing wor0in-progress
without submitting it, and a **P4** menu when you right-click a file,
[in the file browser](#right-click-actions-in-godots-file-browser) and
[in the editor](#p4-in-the-editors-other-menus).

## Quick start

This is for joining a project that's already in Perforce, which is the usual
case. If nobody has put your project in your P4 server yet, one person does the
[first-time setup](https://github.com/jase-perf/P4Godot/blob/main/docs/first-time-setup.md) once, then comes back here.

You do two things in P4V, Perforce's desktop app, and the rest in Godot.

### What you need

- **Godot 4.7 or later.**
- **Your server address, user name, and password.** Ask whoever runs your
  team's Perforce server. The address looks like
  `ssl:perforce.example.com:1666`. No server yet? Perforce is
  [free for up to five users](https://www.perforce.com/products/helix-core).
- **P4V.** [Download it here.](https://www.perforce.com/downloads/helix-visual-client-p4v)

P4Godot also runs `p4`, a small Perforce program, behind the scenes. You don't
have to install it yourself: if your computer doesn't have it, P4Godot offers
to download it from Perforce the first time you open your project.

### In P4V: download the project

1. **Log in.** Open P4V and enter your server address, user name, and
   password.
2. **Make a workspace.** A workspace links a folder on your computer to your
   team's project on the server. Workspaces are unique to each machine, folder, and user,
   so if you work on two different computers you will set up a workspace on each.
   Choose **Connection → New Workspace** and fill in three things:
   - **Workspace name**: the suggested name is fine or you can edit it.
   - **Workspace root**: an empty folder where the project will live.
   - **Stream**: click **Browse** and pick your team's stream. A stream is
     the server's copy of the project files (a branch). Most teams have one called `main`;
     ask your admin if you see several.

   Tick **Automatically get all revisions**, then confirm.
   *You should see* the project's files appear in the folder you chose. If
   the folder stays empty, select it in P4V's **Workspace** tab and click
   **Get Latest** in the toolbar.

Now your project has been downloaded to your workspace folder and you can use the P4Godot plugin.

### In Godot: turn on P4Godot

3. **Open the project.** In Godot, import the `project.godot` file inside
   your workspace folder.
4. **Check whether the plugin is already there.** Look for a **P4G** tab at
   the bottom of the editor. If your team already uses P4Godot, it came down
   with the project: skip to step 5. If there's no tab:
   - Download `p4godot-*.zip` from the
     [latest release](https://github.com/jase-perf/P4Godot/releases/latest),
     under **Assets** — not either of the "Source code" zips.
   - Copy the `addons` folder inside it into your project folder, next to
     `project.godot`. If you already have an `addons` folder, merge them.
   - In Godot, open **Project → Project Settings → Plugins** and tick
     **P4Godot**. If Godot says it can't write `project.godot`, go to P4V,
     right-click that file → **Check Out**, and tick the box again.

   *You should see* the **P4G** tab appear.
5. **Connect.** If P4Godot says it couldn't find `p4`, press **Install p4**.
   Then P4Godot asks for any information it needs,
   which is usually your password and potentially your server address. Pick the
   workspace you made in step 2.
   *You should see* your user name and workspace in the P4G toolbar.
6. **If you installed the plugin in step 4, share it with your team.** Press
   **Reconcile...** in the P4G panel. It finds the new `addons/p4godot/`
   files and adds them to your **changelist**, the group of files you send to
   the server together. Then send it: right-click **Default changelist** →
   **Submit Changelist...**, type what you did, and confirm. Your teammates
   now get the plugin with the project, so they skip straight to step 5.
   [Why this matters.](#keep-the-plugin-itself-in-perforce)

   Read the list Reconcile shows before you accept it:
   - Anything it calls *missing* gets deleted for the whole team when you
     submit. If a file shows up as deleted that you don't expect, cancel. You probably haven't
     downloaded everything yet.
   - If it lists files under `.godot/`, cancel. That folder is Godot's
     private cache, and your project is missing the file that tells Perforce
     to leave it alone.
     [Add the ignore file](https://github.com/jase-perf/P4Godot/blob/main/docs/first-time-setup.md#3-add-an-ignore-file),
     then press Reconcile again.

Now edit a scene or script. P4Godot offers to check it out the moment you
change it. Files that aren't in Perforce yet get no prompt: add them with
**Reconcile...**.

## Your first change, start to finish

This is the loop you'll repeat all day. Five steps.

1. **Get everyone else's work.** Press **Get Latest...** in the P4G panel.
   It lists what's about to arrive before downloading anything. Your own
   changes are never thrown away, saved or not: a tab with unsaved changes
   isn't reloaded, and where you and a teammate changed the same file,
   P4Godot can check yours out and help you combine the two (see
   [Getting everyone else's work](#getting-everyone-elses-work)).
   *You should see* the files land, and open tabs without unsaved changes
   reload.
2. **Change something.** Move a node, edit a script, whatever. The moment you
   do, P4Godot asks whether to check the file out. Say **Check Out**.
   The other button, **Discard My Changes**, reloads the file from disk, which
   throws away *everything* unsaved in that scene — not just the change you
   just made. Press it only if you meant to undo the lot.
   *You should see* the file appear in the P4G panel under **Default
   changelist**.
3. **Work and save normally.** Ctrl+S behaves as it always has. Files you
   change get added to the panel as you go.
4. **Look at what you're about to send.** In the P4G panel, right-click a
   file → **Diff vs Depot** shows exactly what you changed — the *depot* is
   the server's copy of everything. If you changed
   something by mistake, → **Revert This File** throws your changes away and
   puts the file back to the server's version. That deletes work, so read
   the confirmation.
5. **Send it to the team.** Right-click **Default changelist** →
   **Submit Changelist...**, and type a sentence saying what you did.
   P4Godot shows you the file list before anything is sent.
   *You should see* the files leave the panel. They're on the server now.

If a submit is refused, it's almost always because a teammate changed the
same file first. Get their version (step 1), combine it with yours, and
submit again.

## Keep the plugin itself in Perforce

Put `addons/p4godot/` in the depot — the server's copy of the project —
however you installed it.

**Why it matters:** Godot stores the list of enabled plugins inside
`project.godot`, which your team *does* keep in Perforce. If a teammate gets
the project but not the plugin files, Godot quietly drops P4Godot from that
list — and the next time anyone saves project settings, that removal can be
submitted, switching the plugin off for everyone. P4Godot checks for this at
startup and offers to add itself.

Nothing about the plugin needs to be writable at runtime: it keeps its cache
and temporary files in your user cache folder, never inside `addons/`.

Make sure your ignore rules aren't blocking the plugin folder. Run
`p4 ignores -i -v addons/p4godot/x` in your project folder — here you *want*
the answer **not ignored**. Many ready-made `.p4ignore` files for game
projects skip all of `addons/` to avoid build output, which would silently
leave the plugin out of Perforce. If the answer is `ignored`, it names the
rule and the line to change.

### Updating P4Godot to a new version

Tracked files are read-only, so an installer can't overwrite them. Check the
folder out first, whichever way you install:

1. **Check out** `addons/p4godot/` — right-click it in the FileSystem dock →
   **P4 → Check Out**, or `p4 edit addons/p4godot/...`.
2. **Install the new version**, from the asset store or by extracting the zip
   over the folder.
3. **Reconcile.** A new version can add or remove files, which a checkout
   alone doesn't cover.
4. **Revert Unchanged**, so the changelist holds only what really changed.
5. **Submit.** Everyone else gets it on their next sync; they should restart
   Godot afterwards.

One person does this for the team. If you forget step 1, P4Godot offers you the
changed files the next time you switch back to Godot.

## Features

### Getting everyone else's work

**Get Latest...** downloads every file in the project that someone has
submitted since you last looked. It shows you the list and the total size
first, then downloads, then reloads anything you had open — so an open scene
shows the new version instead of quietly keeping the old one.

It never throws away your work. Where you changed a file that a teammate also
changed, the new version can't simply be downloaded, and P4Godot handles it
like this:

- **A file you changed and saved without checking it out.** Perforce refuses
  to overwrite it. The confirmation names those files and offers **Check Out
  Mine, Then Get Latest**: P4Godot checks them out, downloads, and then
  combines your changes with the new version (see the next point). **Get
  Latest** instead leaves them as they are for now. It checks each file's
  contents to find them (a "safe sync"), so this holds even for a file that
  still looks locked.
- **A file open in the editor with changes you haven't saved.** P4Godot
  doesn't reload it: it checks the file out if it isn't already, so your
  changes stay in the tab. Save, then right-click it in the P4G panel →
  **Resolve...** to combine your changes with the new version. (Resolve waits
  for the save, because until then the copy on disk doesn't have your
  changes.) If the file can't be checked out (a teammate has it locked), Get
  Latest stops before downloading anything and says why.
- **A file you have checked out that someone else changed too.** Perforce
  leaves yours alone and expects the two versions to be combined — *resolved*,
  in Perforce's word. P4Godot names those files and offers to combine them;
  right-click one marked "needs resolve" → **Resolve...** to do it later.

  For an image, a model or a sound there is nothing to combine: resolving means
  keeping one version and losing the other. Talk to whoever made the other
  change before you pick. The way to stop this happening to art at all is
  `+l`, exclusive checkout, which lets only one person hold a file at a time —
  see [filetypes for art](https://github.com/jase-perf/P4Godot/blob/main/docs/first-time-setup.md#4-in-a-terminal-lock-art-files).

It covers the Godot project, not the whole workspace, because a workspace
often holds more than one project. Single files still have right-click →
**P4 → Get Latest Version**.

### Claiming files as you edit them

- Offers to check out a file the moment you first modify it in the editor. A
  dropdown in the prompt picks the pending changelist, and it defaults to the
  default changelist.
- Checks out edited files automatically right before the editor saves them.
- If a save fails because a file is read-only, offers to check it out and
  save again, with the same changelist dropdown.
- In `allwrite` workspaces (a workspace option that leaves synced files
  writable instead of read-only; see [Leaving files
  writable](#leaving-files-writable)), Godot saves without waiting on the
  server, and a file saved while not checked out is checked out right after
  the save if the save changed it. An untouched Ctrl+S checks nothing out.

### Why files are locked until you check them out

Files you haven't checked out are read-only. That's Perforce asking you to
claim a file before you change it — and it's the friction P4Godot exists to
remove, because Godot rewrites files whether or not anything changed: every
open scene and its resources on each save, and every reimported asset's
`.import` file.

Left alone, that makes Godot stall for seconds, log "Safe save failed", and
leave `.tmp` files behind, and a fresh download of a project hits it for every
asset. So P4Godot makes each file writable just long enough for Godot's write,
then checks out the ones whose contents really changed and puts the rest back
to read-only. You shouldn't notice any of it.

The details, if you hit one:

- A reimport that changes more than 20 `.import` files at once (usually after
  a Godot upgrade) asks before checking them out.
- If Perforce refuses a checkout — someone else holds an exclusive lock, say —
  your saved file stays on disk and writable so a download can't overwrite it,
  and P4Godot tells you it isn't in a changelist yet.
- Changing an asset's settings in the Import dock works even when its
  `.import` isn't checked out.

### Connecting to your server

If the project doesn't already resolve to a Perforce workspace, a short setup
flow opens at startup and asks only for what's missing:

- **Server address**, if none is configured.
- **Server trust**, the first time you connect to an `ssl:` server. P4Godot
  shows the fingerprint so you can compare it with the one your admin gave
  you.
- **Login**, if your ticket is missing or expired. If the ticket expires
  mid-session, a re-login prompt appears right away.
- **Workspace**, suggested from your existing workspaces on the server,
  ranked by whether their root contains this project. The list says which
  server and user it is for. If that's the wrong server, press **Change
  Server or User...** instead of picking.

To change any of this later, open the settings menu in the P4G toolbar and
choose **Connection Settings...**. It asks for the server and user, then the
workspace. Emptying a box goes back to your normal Perforce settings.

Before it asks anything, P4Godot uses the Perforce configuration you already
have: `P4CONFIG` files, values saved with `p4 set`, and login tickets. On
macOS, variables exported in a shell profile don't reach apps launched from
the Dock, so use `p4 set` or these prompts instead of your shell profile.

Whatever you choose here is stored per project and per user, and passed to
`p4` as command-line flags. Your terminal, P4V, and other projects are
unaffected.

![Connection setup offering the workspace whose root contains the project, with Use This Workspace, Cancel and Change Server or User buttons](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/connection-setup.png)

### The P4G panel: everything you have changed

The P4G panel shows your pending changelists and the files in each.
From there you can:

- **Create, edit, submit, and delete changelists.** Editing the default
  changelist's description turns it into a numbered changelist.
- **Drag and drop files between changelists**, or move them from the
  right-click menu.
- **Diff, revert, sync, and reload** individual files, and open a file's
  **History**.
- **Shelve** a changelist for review, and unshelve yours or a teammate's
  (see [Shelving](#shelving-share-work-without-submitting-it)).
- **Get Latest** the whole project, and **Reconcile** it to find edits, adds,
  and deletes made outside the editor. Read Reconcile's list before accepting:
  files it calls *missing* get deleted for everyone when you submit.
- **Revert Unchanged** to clean up files with no actual edits. Files open in
  the editor are skipped, so unsaved changes are never lost.
- See files **outside the Godot project** too: an art folder beside it in
  the same workspace shows as `../art/hero.psd`. Double-click one to show it
  in Explorer or Finder (not to open it: that would run a script or program).
- Check out what the watcher found, under **Changed, not checked out** (see
  [files you edited elsewhere](#files-you-edited-in-photoshop-blender-or-anywhere-else)).

![The P4G panel: files changed outside Godot, the default changelist with an edit, an add and a file outside the project, two numbered changelists (one with a shelf), and the right-click menu on a file](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/changelist-dock.png)

Submitting always shows a confirmation that lists the files and the
description first. That list comes from the server as you press Submit, so it
includes files in the same changelist that live outside the Godot project.

While a submit or **Get Latest** runs, a progress window shows how many files
and how much data have moved, and how long it has taken. You can keep working,
or close the window; the transfer carries on. **Cancel** stops it. A cancelled
download keeps the files that had finished and removes the unfinished ones. A
cancelled submit is checked with the server, and you're told whether it
stopped in time.

If a submit doesn't finish cleanly, P4Godot asks the server what happened
before telling you. A dropped connection can leave a submit that went through
anyway, so the message says which it was: submitted, not submitted, or
unknown, with what to do next.

![The submit confirmation, listing the description and the three files about to be submitted](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/submit-confirm.png)

### A file's history

Right-click a file → **P4 → History...** (in the FileSystem dock or the P4G
panel) lists every submitted revision: who, when, which changelist, and the
whole description. It follows the file back through moves and renames, so a
file renamed last month still shows its earlier revisions under the old name.

![History of player.gd: three revisions by two people, with the selected
revision's whole description below](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/history.png)

- **Diff vs Previous** compares a revision with the one before it. Select two
  revisions and it becomes **Diff Selected**. Double-clicking a revision does
  the same.
- **Diff vs Workspace** compares a revision with the file on your computer.
- **Get This Revision...** puts an older revision on your computer in place of
  the one there. Nothing on the server changes, and **Get Latest** brings the
  file back up to date. It refuses a checked-out file: submit or revert it
  first.

Binary files (images, sounds, models) and text files over 1 MB list their
revisions but can't be shown side by side.

### Shelving: share work without submitting it

A shelf puts copies of a changelist's files on the server without submitting
them. A teammate can look at them, or unshelve them into their own workspace
to try them out, and nothing reaches the rest of the team until someone
submits. It's how a change gets reviewed before it goes in, and how you move
unfinished work to another computer.

**Your own changelists.** Right-click a changelist in the P4G panel:

- **Shelve Files...** shelves the files in it. Files in the default
  changelist move to a new numbered changelist first, because Perforce only
  shelves numbered ones. Once a changelist has a shelf this reads **Update
  Shelf...**, and the shelf becomes exactly the files open in it now.
- **Shelve and Revert...** shelves the files, then reverts them, so your
  workspace goes back to the server's versions and the work waits on the
  server. Before reverting, P4Godot checks that the shelf holds what is on
  your disk, and reverts nothing if it doesn't.
- **Unshelve Files...** puts the shelved files back into the changelist.
- **Delete Shelved Files...** removes the shelf; your checked-out files are
  untouched.

A changelist with a shelf shows a **Shelved** row listing the shelved files;
right-click one to compare it with the revision it was made from or with your
copy. Submitting deletes the shelf first, because Perforce won't submit a
changelist while it has one, and the confirmation says so.

The shelf takes what is saved on disk. Save in Godot before shelving, and
before **Shelve and Revert** in particular: reverting reloads the files, and
anything unsaved in them is lost. The confirmation lists the changelist's
files that are open in Godot.

**Everyone's shelves.** **Shelves...** in the P4G panel's toolbar lists the
newest shelved changelists with files in this project, everyone's or only
yours, and opens any changelist by its number - the one in a code review or a
teammate's message. Pick one to see its description and files:

![The Shelves window: a shelved changelist, its three files and its
description](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/shelves.png)


- **Diff vs Base** shows what the shelf changes in a file: the shelved version
  beside the revision it was made from. Double-clicking a file does the same.
  Nothing in your workspace changes.
- **Diff vs Workspace** compares the shelved version with your copy.
- **Unshelve...** copies the shelved files (all of them, or the ones you
  selected) into your workspace, checked out in a changelist you pick or in a
  new one named after the shelf.

Unshelving never throws your work away. A file you have checked out keeps
your edits, and P4Godot offers to combine them with the shelved version, as
for a teammate's newer submit. A file that is writable on your computer but
not checked out is left alone, because it may hold changes Perforce doesn't
know about. An exclusive-checkout (`+l`) file someone else has open can't be
unshelved. Afterwards P4Godot says which files came in, which need combining,
which moved from another of your changelists, and which were left out and
why.

A shelf made against older versions of its files unshelves at those
versions. Submitting it then asks you to combine it with the newer ones
first.

### Right-click actions in Godot's file browser

- **Right-click P4 actions** on any file (not folders), in a **P4**
  submenu: **Check Out**, **Mark for Add**, **Diff vs Depot**,
  **History...**, **Get Latest Version**, **Revert...**, and **Show Status
  in Log**. Checking out an imported
  asset also checks out its `.import` file, which holds its import settings.
  The menu is hidden while Perforce isn't connected.
- **Hover tooltips** show each file's Perforce status: the revision you have
  vs. head, any pending action, and who else has it checked out. The first
  hover over a file starts the lookup in the background, and the status shows
  from the next hover, so hovering never waits on the server.
- **Delete, move, and rename tracking.** Deleting a file offers to open it
  for delete. Moving or renaming offers to record a Perforce move, so the
  file keeps its history under the new name even if you also changed it
  (`p4 edit` + `p4 move -k`). The `.import` and `.uid` files Godot moves
  along with an asset are recorded too, and reverting a moved file undoes the
  move for all of them. A rename that only changes capital letters
  (`Hero.png` → `hero.png`) can't be recorded on a server that ignores case;
  P4Godot says so and explains the two-step way round. These actions prompt
  by default, or apply silently with the "Check out, delete and move without
  asking" setting.

### P4 in the editor's other menus

The same actions are on a **P4** submenu wherever a file is in front of you:

- **Scene tabs** and **script tabs**: right-click a tab → **P4** acts on that
  scene or script.
- **The code editor**: right-click in a script → **P4** acts on the script,
  and adds **Who Changed This Line?**. It names the change that last touched
  the line under the cursor, who made it, when, and its description, and
  **Show in History** opens the file's history at that change. It follows the
  file back through renames. A line you changed yourself and haven't
  submitted is called yours.
- **The scene tree**: right-click a node → **P4 → enemy.tscn** and
  **P4 → enemy.gd** act on the scene the node is an instance of and the script
  it has.

**Changed lines are marked in the code editor.** A thin bar beside the line
numbers marks lines added (green) or changed (blue) since the version you
downloaded, and a red tick marks where lines were removed. The marks follow
what is in the editor, saved or not, and catch up after Get Latest or a
submit.

### Files you edited in Photoshop, Blender, or anywhere else

Textures, models and audio get edited in Photoshop, Blender and Audition,
which know nothing about Perforce. P4Godot watches your whole workspace,
including art folders beside the Godot project, and opens what those
programs changed in your default changelist without asking: edited files
are checked out, new files marked for add, deleted files marked for delete,
and a renamed file recorded as a move, so its history follows it. It looks
each time Godot regains focus, and every half minute or so while Godot is
open.

A file is only marked for delete if P4Godot saw it on your disk before, and
is still missing at its next look. A file that never arrived (a download
that failed part-way) isn't touched, because marking it deleted would
remove it for everyone; **Reconcile** finds those. More than 20 new or
deleted files at once - a first look at a workspace full of files Perforce
doesn't have yet, or a folder deleted by mistake - are listed and asked
about once, instead of opened.

**When a teammate has the file locked.** Some files, usually art, can be
changed by only one person at a time. In a normal Perforce workspace you
find that out when you try to check the file out, before you start. With
writable files you find out when P4Godot tries to check it out after your
edit - so it asks at once, naming who has the file:

- **Revert My Change** puts back the version you had. Your change is lost.
- **Keep It** leaves your change on your computer, listed in the P4G panel
  under **Changed, not checked out** with who has the lock. P4Godot checks
  it out as soon as they let go. Until then it can't be submitted, and if
  they submit first, your change has to be redone on their version.

Turn off **Check out changed files automatically** to choose for yourself:
everything the watcher finds is then listed under **Changed, not checked
out**, each with its own **Check Out**, **Mark for Add**, **Mark for
Delete** or **Record the Move**, and **Revert My Change...** for edits and
deletes. Right-click the group's row to open everything in it at once.

**Folders it doesn't watch.** P4Godot doesn't look inside folders your
workspace doesn't map at all, or folders your ignore file (`.p4ignore`)
leaves out, such as build output. A folder the view maps only part of is
still watched. It checks each new folder once, and again every
ten minutes or when an ignore file changes. An ignored folder that still
holds files in Perforce stays watched, since edits to those files count.
If any ignore file has a `!` rule (which can bring single files back into
an ignored folder), P4Godot watches ignored folders after all, to be safe.

P4Godot also keeps your changelists honest about files on disk. A file you
marked for add and then deleted is taken out of its changelist, so the
submit doesn't fail on a file that isn't there. A file marked for delete
that comes back (restored from the Recycle Bin, say) is put back as it was
if it's unchanged, and checked out in the same changelist if it changed.
Submit runs the same check just before it sends anything. P4Godot only
does this for a change it saw happen - the file was there at one look and
gone at the next, or the other way round - so files left that way on
purpose (`p4 delete -k`, a virtual integrate) are left alone.

Watching is cheap after the first look. P4Godot remembers each file's
modification time once Perforce has confirmed the file, and asks Perforce
only about files that changed since. The first look at a workspace checks
every file once, in the background, while Godot stays usable. With 20,000
small files and a server on the same Windows machine, that first look took
30 seconds, and nearly two minutes on the very first launch, before the
files were in the disk cache. Later looks took about a second and checked
nothing that hadn't changed. Over a network the first look takes longer.

![Changed, not checked out: a deleted README, a new image and a script edited in another program, with the right-click menu on the new image](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/watcher.png)

### Leaving files writable

Perforce workspaces normally keep files read-only until you check them out.
P4Godot copes with that around Godot's own saves (see [why files are
locked](#why-files-are-locked-until-you-check-them-out)), but you can also
switch the workspace to leave files writable: **Leave workspace files
writable** in the settings menu, which P4Godot also offers once, the first
time it opens a project in a read-only workspace. It sets the workspace's
`allwrite` option and makes the files on disk writable to match.

With writable files, no save ever fails, and the watcher checks out what
changed. Get Latest, in P4Godot or P4V, still never overwrites a file you
changed without checking it out: Perforce answers "can't update modified
file" and leaves it alone (verified with P4 2026.1 and the default
`noclobber` option). Switching back makes unchanged files read-only again
and leaves any changed, unopened file writable, so nothing can overwrite it.

![The FileSystem dock's right-click menu with its P4 submenu open on a checked-out script: Check Out and Mark for Add are greyed out](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/filesystem-dock.png)

### Diff viewer

Diff any file against the depot from the dock, the changelist tree, or the
FileSystem dock. A side-by-side window shows the revision you last synced on
the left and your workspace file on the right, with line numbers, aligned rows, and
colored change bands. Within a changed line, the exact span that differs is
highlighted. Line-ending differences are ignored, because Godot writes LF
while Windows workspaces usually sync CRLF.

![The diff viewer: the downloaded version of player.gd beside the copy on disk, with changed, removed and added lines highlighted](https://raw.githubusercontent.com/jase-perf/P4Godot/main/docs/images/diff-viewer.png)

### Speed, and the activity log

p4 commands run on a background thread, so the editor stays responsive
while the server works. The exception is the work right before a save (a
status check and any checkout), which has to finish before Godot writes. The
**Log** window records every state-changing command and its output (very
long output is truncated), and the Verbose setting adds the read-only status
queries.

## Settings

The settings button on the right of the P4G panel toolbar, next to **Log**
(tooltip "P4Godot settings"), holds these settings, grouped as below. They
are stored per project and per user, and never written into project files,
except **Leave workspace files writable**, which is the workspace's own.

| Setting | Default | What it does |
| --- | --- | --- |
| **Editing in Godot** | | |
| Check out on edit | on | Offer to check out a file the moment it is first modified. |
| Check out on save | on | Check files out just before Godot writes them, and take care of locked files around saves. Leave this on — turning it off means saves can fail. See [Why files are locked](#why-files-are-locked-until-you-check-them-out) and [Turning "Check out on save" off](#turning-check-out-on-save-off). |
| Check out, delete and move without asking | off | Record edits, deletes, and moves you make in Godot (the FileSystem dock, the editor) silently, with no confirmation dialogs. Changes made in other programs follow **Check out changed files automatically** instead. |
| **Other programs** | | |
| Watch the workspace for changes | on | Look for files changed by any program, anywhere in the workspace, when Godot regains focus and every half minute or so (see [files you edited elsewhere](#files-you-edited-in-photoshop-blender-or-anywhere-else)). |
| Check out changed files automatically | on | Open what the watcher finds in Perforce without asking: edits, new files, deleted files and renames. When off, they're listed under **Changed, not checked out** in the P4G panel, to open one by one. |
| **Workspace** | | |
| Leave workspace files writable | the workspace's own setting | Switch the workspace between leaving files writable (`allwrite`) and keeping them read-only until checked out (see [Leaving files writable](#leaving-files-writable)). This one changes the workspace on the server, so it applies everywhere you use it. |
| **Troubleshooting** | | |
| Verbose log | off | Also log the commands that only ask questions and change nothing (`fstat`, `opened`, `where`, `changes`). |

One setting lives in **Editor Settings → Perforce** because it applies to
every project: **Executable Path**, the full path to `p4` if P4Godot can't
find it on its own.

### Turning "Check out on save" off

On Windows, saving a scene to a file you haven't checked out fails, and
P4Godot asks what you want to do. Saving a script shows Godot's own error
message instead.

On macOS and Linux nothing blocks the save, so the file is written. If the
contents really changed, P4Godot checks it out afterwards.

## Known limitations

- **Declining the checkout prompt reloads the file.** Choosing **Discard My
  Changes** reloads the file from disk. For a scene, that discards all of its
  unsaved changes, not only the edit that triggered the prompt. A script's
  tab is closed and reopened on the file's contents, which loses that file's
  undo history.
- **`project.godot` isn't covered by change detection while you edit it.**
  Godot writes it without telling plugins. The workspace watcher picks it up
  within half a minute, and **Reconcile** always does.
- **New files aren't added the moment you create them**, because Godot
  doesn't announce them. The watcher lists them under **Changed, not checked
  out** within half a minute; to add one straight away, use right-click →
  **P4 → Mark for Add**, or Reconcile.
- **The watcher trusts what Perforce last confirmed.** A Get Latest that
  changes Perforce's records without touching the files (`p4 sync -k`, or
  P4V's "Update Have List Only") isn't noticed; press **Reconcile** after
  one. On Linux, two files whose names differ only in case share one entry
  in the watcher's memory. It stops counting at 400,000 files; narrow a
  bigger workspace's view.
- **Import groups** (atlas textures and other assets imported as a group)
  aren't covered by the read-only reimport handling. Check out their
  `.import` files before reimporting.
- **An unreachable server costs one long wait.** If the server stops
  answering mid-command, p4 gives up after 2 minutes (30 seconds for the
  checks right before a save). Submit and Get Latest have no limit; their
  progress window tells you when nothing is moving and has a Cancel button.
  But connecting to a server that's
  unreachable, for example after a VPN drop, takes the operating system's
  connect timeout (about 21 seconds on Windows). After one such failure,
  saves and status checks skip the server for a minute and saves go ahead
  without checkout. Press Refresh to retry sooner.
- **Single sign-on:** the login prompt asks for a password. With SSO, log in
  once with `p4 login` or P4V, and P4Godot uses that ticket.
- **Merging the same lines by hand needs P4V.** When you and a teammate
  changed the same lines of a file, P4Godot's **Resolve** can keep one version
  or the other but can't combine them line by line; do that in P4V
  (right-click → **Resolve**). For art files, resolving isn't a merge at all —
  you keep one version and lose the other, so `+l` on art is worth setting up.
- **Shelves are compared file by file.** The Shelves window has no diff of a
  whole shelf at once, and binary files in a shelf can't be shown side by
  side.

## Troubleshooting

- **"Perforce won't let you edit this file."** Someone else is working on
  it. Studios mark art files — images, models, audio — so only one person
  can change them at a time, because there's no way to combine two people's
  edits to the same `.png`. The message names who has it; ask them to submit
  their work or set it aside. Meanwhile your own changes are safe: they stay
  in the editor, or on disk if you already saved, and P4Godot keeps the file
  unlocked so a download can't overwrite them. It tries again every time you
  save.
- **"Addon 'res://addons/p4godot/plugin.cfg' failed to load. No directory
  found."** Whoever set this project up didn't put the plugin's own files
  into Perforce. Ask them to, or install P4Godot yourself. Don't ignore it:
  Godot switches the plugin off when it sees this, and that can get
  submitted and switch it off for the whole team. See
  [Keep the plugin itself in Perforce](#keep-the-plugin-itself-in-perforce).
- **P4Godot says it can't add itself.** Your `.p4ignore` covers the plugin
  folder. Run `p4 ignores -i -v addons/p4godot/x` — if it answers `ignored`,
  it names the rule and the line number to change.
- **"Perforce would not overwrite" some files after Get Latest.** Those files
  are changed on your disk but not checked out, so Perforce left your version
  alone rather than throw it away. That's usually a checkout it refused
  earlier, or a file another program wrote. Press **Get Latest...** again and
  choose **Check Out Mine, Then Get Latest**: P4Godot checks them out and asks
  you to combine the two versions.
- **"Not connected" in the toolbar.** Click it, or press Refresh (the
  circular-arrow button at the left end of the P4G toolbar), to rerun
  connection setup. It names what's missing. The P4 Log window (toolbar →
  **Log**) shows the exact error.
- **"P4Godot needs p4..., and couldn't find it on this computer."** Press
  **Install p4**. It downloads `p4` from Perforce, checks it against the
  checksum Perforce publishes (and Perforce's signature on macOS), and puts it
  in your own application data folder, so it needs no administrator password.
  Only P4Godot uses that copy; it isn't added to your `PATH`. Behind a proxy,
  set it in **Editor Settings → Network → HTTP Proxy**.

  Already have `p4`? Choose **I Have It Already...** and pick the file, or
  [install it yourself](https://www.perforce.com/downloads/helix-command-line-client-p4)
  and press Refresh; your own copy is always used first. P4Godot looks on your
  `PATH`, then in `C:\Program Files\Perforce` on Windows and Homebrew's
  folders on macOS — that fallback exists because apps launched from the macOS
  Dock don't see your shell's `PATH`. If your copy is somewhere else again, set
  **Editor Settings → Perforce → Executable Path** to its full path.
- **Wrong workspace, server, or user.** Open the settings menu in the P4G
  toolbar and choose **Connection Settings...**. Clicking the connection
  status (it shows `user @ workspace`) goes straight to the workspace list.
  The choice is stored per project. If you'd rather use a `P4CONFIG` file in the workspace root, it
  works as long as you haven't picked a workspace in P4Godot's setup for this
  project.
- **A Load Error writing `project.godot` when the project opens.** Godot
  4.7 writes `project.godot` every time the editor starts, changed or not,
  which fails while the file is read-only. P4Godot offers once to fix it.
  To do it yourself, give the file the always-writable filetype with
  `p4 edit -t +w project.godot`, then submit. To make that the default for
  new projects, see
  [filetypes for art and `project.godot`](https://github.com/jase-perf/P4Godot/blob/main/docs/first-time-setup.md#4-in-a-terminal-lock-art-files).
- **Something else.** Turn on **Verbose log** in the settings menu and
  repeat the action. The log shows every command and its output. Please
  include it when you
  [open an issue](https://github.com/jase-perf/P4Godot/issues).

## Compatibility and status

**0.15.0, the first public release.** Built and tested on Windows 11 with
Godot 4.7 and a Perforce 2025.2 server. It's written to work on macOS and
Linux as well, but those have had less testing. Please
[open an issue](https://github.com/jase-perf/P4Godot/issues) if something
misbehaves.

Working on the plugin itself? See [CONTRIBUTING.md](https://github.com/jase-perf/P4Godot/blob/main/CONTRIBUTING.md).

## License

The code is licensed under the [MIT License](LICENSE).

The screenshots show Godot's
[Skeleton2D demo](https://github.com/godotengine/godot-demo-projects/tree/master/2d/skeleton)
from the [Godot demo projects](https://github.com/godotengine/godot-demo-projects)
(MIT License, Godot Engine contributors). Its GBot character is by Andreas
Esau and its rigging and animation by RustyStriker, both under the MIT
License. `tools/run-live-tests.sh` makes them fresh: see
[docs/test-automation.md](https://github.com/jase-perf/P4Godot/blob/main/docs/test-automation.md).

The Perforce and P4 names and logos are trademarks of Perforce Software, Inc.,
used here to identify the product this plugin integrates with. This is a
community plugin, not an official Perforce product.
