					; To enable kill line with ZMK config
(delete-selection-mode 1)

;; CUA mode: familiar Ctrl-C / Ctrl-X / Ctrl-V / Ctrl-Z for copy / cut /
;; paste / undo, the headline reason this config feels approachable to
;; newcomers. C-c and C-x only copy / cut when a region is active, so they
;; keep working as the usual Emacs prefix keys otherwise. Move the
;; rectangle-mark key off the default C-<return> so it doesn't clash with
;; the org new-heading binding. Set the rectangle key BEFORE enabling
;; cua-mode: cua--init-keymaps only ever adds a binding for the current
;; key value and never unbinds the previous one, so if cua-mode turns on
;; while the key is still the default C-<return> that binding sticks
;; around even after we move it to C-^. Setting the variable first means
;; cua-mode initializes with C-^ from the start and never grabs
;; C-<return>, leaving it free for org's new-heading command.
(customize-set-variable 'cua-rectangle-mark-key (kbd "C-^"))
(cua-mode 1)

;; ---------------------------------------------------------------------------
;; Notes folder
;;
;; On Windows, Emacs' HOME (and therefore `~') usually resolves to AppData,
;; so deriving paths from `~' lands files under AppData instead of the real
;; user Documents folder. `my/documents-dir' sidesteps that by reading the
;; USERPROFILE environment variable on Windows (the actual C:/Users/<you>
;; profile), falling back to `~' everywhere else.
(defun my/documents-dir ()
  "Return the user's Documents folder as a directory path."
  (file-name-as-directory
   (expand-file-name
    "Documents"
    (or (and (eq system-type 'windows-nt) (getenv "USERPROFILE"))
        "~"))))

;; One place that deft categories, the org agenda, and the first file
;; prompt all point at. Defaults to "<documents>/emacs/".
;; Override `my/notes-dir' in personal/ if your notes live elsewhere.
(defvar my/notes-dir (expand-file-name "emacs/" (my/documents-dir))
  "Base folder for notes, the org agenda, and initial file prompts.")

(defvar my/start-in-notes-dir t
  "When non-nil, the first file prompt opens in `my/notes-dir'.
Set to nil in personal/ to keep Emacs' usual startup directory.")

;; Start the first file prompt (C-S-o etc.) in the notes folder. File
;; commands open in the current buffer's `default-directory'; on a fresh
;; start that's wherever Emacs was launched from, so point the startup
;; buffers at the notes folder instead. This only affects the first prompt:
;; once you visit a file elsewhere, prompts follow you. Everything is
;; checked at startup so personal/ can flip `my/start-in-notes-dir' off or
;; repoint `my/notes-dir'. The folder is created if missing so opening or
;; creating new files defaults there on a fresh setup; creation is wrapped
;; in `ignore-errors' so the config still boots standalone if the location
;; isn't writable.
(add-hook 'emacs-startup-hook
          (lambda ()
            (when (and my/start-in-notes-dir
                       (stringp my/notes-dir))
              (ignore-errors (make-directory my/notes-dir t))
              (when (file-directory-p my/notes-dir)
                (setq-default default-directory my/notes-dir)
                (dolist (buf '("*scratch*" "*GNU Emacs*"))
                  (when (get-buffer buf)
                    (with-current-buffer buf
                      (setq default-directory my/notes-dir))))))))

(setq org-support-shift-select t)
(setq shift-select-mode t)

(add-to-list 'focus-out-hook (lambda () (save-some-buffers t nil))) ; Save all file buffers on loss of focus
(setq delete-by-moving-to-trash t) ; send deleted files to recycle bin.

(setq sentence-end-double-space nil)			; Define sentence as ending with . and not require double space

(setq apropos-sort-by-scores t) ; so that it is easier to find help
(setq auto-save-default nil) ; to potentially get rid of "no such file" errors
(put 'set-goal-column 'disabled nil)			; Can save the column position while moving lines

;; Always expand files in ediff sessions
(add-hook 'ediff-prepare-buffer-hook #'show-all)

;; Managing backup files - So that backup files are in sub folders
(let ((dir "backup"))
  (setq auto-save-file-name-transforms `(("\\([^/]*/\\)*\\([^/]*\\)\\'" ,(concat dir "/\\2")))
        backup-directory-alist `((".*" . ,dir))))
;; End backup file location change

;; Ask before killing a buffer if modified
(advice-add 'kill-buffer :around
  (lambda (orig-fun &rest args)
    "If `buffer-offer-save' is non-nil and a buffer is modified, prompt before closing."
    (if (and buffer-offer-save (buffer-modified-p))
        (when (yes-or-no-p "The document isn't saved. Quit? ")
          (apply orig-fun args))
      (apply orig-fun args))))

;; Go to the beginning of the search term when exiting the iSearch
(define-key isearch-mode-map (kbd "<C-return>")
  (defun isearch-done-opposite (&optional nopush edit)
    "End current search in the opposite side of the match."
    (interactive)
    (funcall #'isearch-done nopush edit)
    (when isearch-other-end (goto-char isearch-other-end))))

;; disable space in minibuffer
(define-key minibuffer-local-completion-map " " nil)

(setq epa-file-cache-passphrase-for-symmetric-encryption t) ; Don't ask password each time saving the file

;; built in 
(winner-mode)

;; Load el files from the following location
(add-to-list 'load-path (expand-file-name "manual/" user-emacs-directory))


; So that files don't ask for encoding upon first save
(setq-default buffer-file-coding-system 'utf-8-unix)
(put 'narrow-to-region 'disabled nil)


;;(delete-selection-mode t) ; Replace the selected text on typing

; Regex to ignore in ispell spell checking
(add-to-list 'ispell-skip-region-alist '("[^ ]*?[0-9][^ ]*?"))
(add-to-list 'ispell-skip-region-alist '("'"))


;; no backups - to reduce additional files created
(setq make-backup-files nil)


;; ---------------------------------------------------------------------------
;; Spell checker (Hunspell)
;;
;; On Windows, Emacs can't find hunspell.exe unless we tell it where it
;; lives. Install Hunspell (see README) and either put hunspell.exe on
;; PATH, or drop it in one of the locations probed below. On Linux/macOS
;; install via your package manager; this block is a no-op if hunspell
;; is already on PATH.
(let ((candidates
       '("C:/Programs/Hunspell/bin/hunspell.exe"
         "C:/Program Files/Hunspell/bin/hunspell.exe"
         "C:/Program Files (x86)/Hunspell/bin/hunspell.exe"
         "C:/hunspell/bin/hunspell.exe"
         "~/../hunspell/bin/hunspell.exe")))
  (cond
   ((executable-find "hunspell")
    (setq ispell-program-name (executable-find "hunspell")))
   (t
    (catch 'found
      (dolist (path candidates)
        (let ((expanded (expand-file-name path)))
          (when (file-exists-p expanded)
            (setq ispell-program-name expanded)
            (throw 'found expanded))))))))

(with-eval-after-load 'ispell
  (defun ispell-get-coding-system () 'utf-8))

;; ---------------------------------------------------------------------------
;; Shell (Git Bash on Windows)
;;
;; Several packages (projectile, magit) expect a real bash. On Windows
;; install Git for Windows and the default install puts bash.exe at the
;; path probed below; if you installed somewhere else, override
;; `shell-file-name' in your own config. On Linux/macOS this block is a
;; no-op — the system shell already works.
(when (eq system-type 'windows-nt)
  (let ((git-bash-candidates
         '("C:/Program Files/Git/bin/bash.exe"
           "C:/Program Files (x86)/Git/bin/bash.exe")))
    (catch 'found
      (dolist (path git-bash-candidates)
        (when (file-exists-p path)
          (setq shell-file-name path)
          (setq shell-command-switch "-c")
          (throw 'found path))))))
