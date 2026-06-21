;; Deft configuration. Note categories live under `my/deft-base-dir', a
;; "deft" subfolder of `my/notes-dir' (defined in config-misc.el), so by
;; default "<documents>/emacs/deft/". Override my/deft-base-dir or redefine
;; individual category functions in personal/config-deft.el to point at your
;; own folder layout.

(defvar my/deft-base-dir (expand-file-name "deft/" my/notes-dir)
  "Root directory for deft note categories.")

;; New notes default to .org; individual categories can override below.
(setq deft-default-extension "org")

(setq deft-directory (expand-file-name "Personal" my/deft-base-dir))

(defun my-deft-call-function (path)
  (make-directory path t)		; create the note folder (and parents) if missing
  (setq deft-directory path)
  (deft)
  (deft-refresh)
  (deft-filter-clear))

(defun deft-temp (x)
  (interactive "sEnter Folder Path: ")
  (setq deft-default-extension "txt")
  (setq deft-current-sort-method 'title)
  (my-deft-call-function x))

(defun deft-personal ()
  (interactive)
  (setq deft-default-extension "org")
  (my-deft-call-function (expand-file-name "Personal" my/deft-base-dir)))

(defun deft-work ()
  (interactive)
  (setq deft-default-extension "org")
  (my-deft-call-function (expand-file-name "Work" my/deft-base-dir)))

;; The remaining note categories (TechnicalReference, Learnings, CodeSnippets,
;; Projects, General, Life) are personal folder conventions and live in
;; personal/config-deft.el rather than the shareable distribution.
