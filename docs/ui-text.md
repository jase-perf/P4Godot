# Writing on-screen text

How P4Godot's dialogs, buttons, menus, tooltips and messages are worded. The
aim is text that feels familiar from P4V, Godot and other source control tools,
and that can be understood at a glance.

Where guides disagree, follow
[Godot's editor style guide](https://contributing.godotengine.org/en/latest/development/engine/editor_style_guide.html),
because this text sits beside Godot's own.

## Rules

1. **Say what happened, or ask the question, in the first sentence.** Name the
   file or the number of files. Not "Are you sure?" or "Careful".
2. **Keep it short.** One or two sentences for most dialogs, three at most,
   not counting a list of files. Leave out the plugin's reasoning, how it works
   inside, and what each button does when the label already says it.
3. **Never leave out a loss.** If work will be deleted or overwritten, or
   can't be recovered, say so plainly: "Your changes to this file will be
   lost." No capitals for emphasis.
4. **Errors: what happened, then what to do, then where the details are.**
   Start with "Can't ..." or "Couldn't ...". Perforce's own error text goes on
   its own line, unchanged. End with "See the P4Godot log for details." only
   when the log really has more.
5. **Buttons are verbs that name the result**, matching the question:
   "Revert 3 files?" has **Revert** and **Cancel**. One to three words. No
   Yes/No, no first person, nothing clever.
6. **Cancel** backs out of something the user started. **Not Now** declines
   something P4Godot offered unasked. **OK** closes a message. **Skip** passes
   over one item of several.
7. **Programs don't talk.** Not "Perforce says", "Perforce refused", "Godot
   asked". Say what happened: "Can't check out player.gd".
8. **No conversational filler:** "just", "actually", "as it turns out", "if
   you really mean to", "by itself", "Done.", "please", "sorry", jokes.
9. **Use contractions** ("can't", "isn't").
10. **Count properly:** "1 file", "3 files", never "file(s)". Use
    `_count(n, "file")`.
11. **Title Case** for window titles, buttons, menu items and column headings.
    Sentence case with a full stop for messages and tooltips. Checkboxes,
    radio choices and settings are sentence case without a full stop.
12. **End a menu item or button with `...`** when it opens a dialog first.
    Work in progress also ends with `...`: "Submitting files...".
    Name a button or menu item in a sentence as it is labelled, without
    quotes: "press Get Latest..." for buttons, "choose Resolve..." for menus.
13. **Tooltips** are one or two short sentences starting with a verb, and add
    something the label doesn't say.
14. **Log lines** are plain past-tense facts: "Checked out player.gd."

## Terms

One word for each thing, the one Perforce users already know.

| Use | Not |
|---|---|
| **Check Out**, checked out | open for edit, open in Perforce |
| **Mark for Add**, **Mark for Delete** | open for add, line up to be added |
| **Get Latest** | sync, fetch, download everyone's work |
| **Submit** | send, check in, "Perforce took it" |
| **Revert** | throw away, put back, undo my change |
| **Discard** (unsaved changes in the editor only) | throw away |
| **Changelist**, default changelist | list, change |
| **Shelve**, **Unshelve**, shelved files | put on the shelf, take from the shelf |
| **Resolve**; **merge** for combining two versions | combine |
| **your version** / **their version**, or **the shelved version** | mine, theirs, yours can go in |
| **newer version on the server** | out of date with, behind head |
| **on the server** | in the depot, up there |
| **your workspace** | your computer's copy, the disk |
| **checked out by sam** | sam has it, sam is working on it |
| **Reconcile** | sort out, find what changed |
| **P4Godot panel**, **P4Godot log** | dock, P4 Log, "press Log in the panel to see what it said" |
| **the Perforce server** | Perforce (when the server is meant) |

"Read-only" and "writable" are fine: Windows, macOS and Godot all use them.

## Examples

| Before | After |
|---|---|
| P4Godot needs p4, a small program from Perforce, and couldn't find it on this computer. / **I Have It Already...** | The Perforce command-line tool (p4) isn't installed. / **Locate p4...** |
| Throw away your changes to player.gd? / **Throw Away My Changes** | Revert player.gd? Your changes to this file will be lost. / **Revert** |
| Perforce refused 2 of the 5 file(s). Press "Log" in the panel to see what it said. | Couldn't check out 2 of 5 files. See the P4Godot log for details. |
| As it turns out, everything had already arrived. | All files were downloaded before the cancel took effect. |
