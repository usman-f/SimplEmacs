# SimplEmacs

I've tried many notes and task management applications, but nothing comes close to the ease and speed I get out of Emacs, especially the ability to do everything without ever reaching for the mouse.

I've been refining and expanding my Emacs configuration over many years. This is a sub-set of that configuration that I thought would be a good starting point for anyone.

The purpose of this repo is to minimize the upfront effort needed to try out Emacs. Simply install Emacs and load this configuration to have something ready to use with familiar defaults (e.g., Ctrl C, Ctrl V for copy paste, which is not the case with default Emacs configuration).

---

## Installation

1. **Install Emacs** from <https://www.gnu.org/software/emacs/download.html>.
   - *For Windows:* go to <http://ftp.gnu.org/gnu/emacs/windows/>, open the latest release version folder, then download and run the `emacs-installer.exe` inside it.
2. **Place this configuration in your Emacs folder**: `~/.emacs.d` on Linux/macOS, or `%APPDATA%\.emacs.d` on Windows (type `%APPDATA%` in Windows Explorer address bar and press Enter, create a `.emacs.d` folder, and put the contents of this repo in that folder). Back up anything already there first.
   - *With Git:* clone the [SimplEmacs repo](https://github.com/usman-f/simplemacs): `git clone https://github.com/usman-f/simplemacs ~/.emacs.d`
   - *Manually:* download this repo as a ZIP and extract it so the files land directly inside that folder.
3. **Start Emacs.** The first launch installs every package, so give it 5-10 minutes. When done, you'll see some installation related messages. Then restart emacs.

---

## Optional setup

Emacs works best when you have **Ctrl mapped to Caps Lock and Enter**, which makes the keyboard shortcuts described below far more comfortable.

See <https://github.com/usman-f/better-ctrl-ahk> for that additional optional feature.

---

## Usage Guide

### Quick Notes

- Press **F5** (for personal notes) or **F6** (for work notes).
- Type a note title and press **Enter**.
- As you start typing, any existing notes that match are listed.
- If a matching existing note is present but you still want a *new* one, press **Ctrl-C** then **Ctrl-N**.

### Working with files

- Press **Ctrl-Shift-O** to open an existing file or create a new one.
- You'll see a find-file prompt with auto-complete; start typing and the path narrows as you go.
- To switch between files you already have open, press **Ctrl-P**.
- Switching away from Emacs (to another app or window) autosaves all your open files, so you rarely need to save by hand. If you do want to save on the spot, press **Ctrl-X** then **S**.

### Working with org-mode (an excellent organizer)

Org-mode is an excellent outliner and organizer, and it's the heart of how many Emacs users handle notes and task tracking. Everything lives in ordinary text files (any file created through Quick Notes above, or any file ending in `*.org`), so your notes stay portable, searchable, and future-proof, with no database or proprietary format to lock them in.

The orgmode files are tree of headings that fold, expand, nest, and move around. A single file can hold anything from a throwaway scratch list to a full project outline.

<p align="center"><img src="assets/example.png" width="420" alt="Example org file"></p>

The shortcuts for all of this live in the keymaps below.

### Keyboard shortcuts

Almost every shortcut in SimplEmacs works the same way: hold a modifier key or two (Ctrl, or Ctrl together with Shift) and press a single letter. **Ctrl** is most comfortable on Caps Lock or Enter (see *Optional setup* above). The four maps below cover most keyboard shortcuts, split by the modifier keys to hold. In every map blue is cursor movement or navigation, red is deletion or editing, purple is the modifier, and orange marks keys that need the [better-ctrl-ahk](https://github.com/usman-f/better-ctrl-ahk) script (Emacs can't bind those itself); uncoloured keys are other commands. Each map repeats the colour legend it uses.

The caret-movement and text-editing cluster is the **same set of motions** as the better-ctrl-ahk script, which you can use if you want similar text movement and editing shortcuts everywhere else on your Windows machine.

#### Hold Ctrl

![Ctrl shortcuts](assets/keymap-ctrl.png)

Cursor movement at three granularities (**character**, **word**, and **line**), word and character deletion, and the everyday commands (search, undo, copy / cut / paste, window splits, switching buffers, themes) all sit one Ctrl-plus-a-key away on the home row.

#### Hold Ctrl + Shift

![Ctrl+Shift shortcuts](assets/keymap-ctrl-shift.png)

Adding **Shift** extends the cursor keys into selections (select by character, word, or line), jumps to the start / end of the file, restructures org headings, and adds a few editing extras. The standout is **delete-till-char**: press it, then type any character to delete from the caret up to (but not including) that character.

#### Org speed keys

![Org speed keys](assets/keymap-speedkeys.png)

In an org file, when the caret sits at the **start of a heading**, single bare keys (no Ctrl) reorganize your outline. Press **Ctrl-H** first to jump to the heading start. Blue keys navigate (parent, headings, siblings, fold); red keys edit the tree (cut / copy / paste, refile, archive, TODO, priority). Most actions sit on both the `w/s/f/e/d` home keys and the `i/j/k/l` cluster, so they line up with the cursor motions you already know.

#### Org speed keys (hold Shift)

![Org speed keys, Shift layer](assets/keymap-speedkeys-shift.png)

With the caret still at the start of a heading, holding **Shift** turns those same navigation keys into structure edits: move the whole subtree up or down, and promote or demote it. A typical flow is `C-h`, then `k k k` to step down past three headings, then `L` (Shift-l) to make it a child of the heading above, reorganizing the outline without a single mouse move.

---

## Other keybindings

Additional keyboard shortcuts that would be helpful are:

| Key | What it does |
| --- | --- |
| `F7` | Spell-check the current buffer |
| `C-⏎` | New org heading |
| `C-c c` | Quick capture (jot a note without leaving the buffer) |
| `C-c o` | Open your main notes file |
| `C-c a` | Org agenda (TODOs across files) |
| `C-c t` | Sparse TODO view of the buffer |
| `C-c x` | Cut the whole line |
| `C-c d` | Duplicate the line / region |
| `C-c j` / `C-c l` | Undo / redo the window layout |
| `C-x t` | Insert a timestamp |

To customize any binding, edit `keybindings.el` and restart Emacs. Or, while in `keybindings.el`, press **Ctrl-T**, run `eval-buffer`, and your changes apply immediately. `simplemacs/keybindings.el` is the authoritative list.

---

## Menu bar

I prefer to hide the menu bar but I've left it visible for simplEmacs. It's a friendly place to start: you can browse what's available, click around, and discover features without memorizing anything first. That's deliberately beginner-friendly.

The real payoff of Emacs, though, is being keyboard-focused. The whole point of the shortcuts is to never reach for the mouse or a menu. Once the bindings start becoming muscle memory, the menu bar mostly just takes up a row of screen space, and hiding it is a small nudge toward leaning on the keyboard instead.

When you're ready, open `simplemacs/config-ui.el`, comment out the line that shows the menu bar, and uncomment the one that hides it:

```elisp
;(menu-bar-mode 1)   ; show the menu bar (the beginner-friendly default)
(menu-bar-mode -1)   ; hide the menu bar and go fully keyboard-focused
```

Restart Emacs (or evaluate the buffer with **Ctrl-T** then `eval-buffer`) and the menu bar is gone.

---

That's the whole tour. Most of these bindings become muscle memory within a week. Enjoy.
