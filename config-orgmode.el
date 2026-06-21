(add-hook 'find-file-hook #'my-file-open-hook)
(defun my-file-open-hook ()
  (when (and (derived-mode-p 'org-mode)
             (stringp buffer-file-name)
             (string-match "\\.org\\'" buffer-file-name)
             (< 0 (buffer-size))
             (char-after))
    (when (string-match "#" (string (char-after))) ; if it is on a non char then go to the start of next word
      (let ((pos (point)))
        (re-search-forward "*" nil t) ; kill till one of these
        (backward-char)))))

;; My org functions
(fset 'my-org-archive
   (kmacro-lambda-form [?\C-a ?\C-f ?\C-x ?t ?  ?\M-r ?A ?r ?c ?h ?i ?v ?e tab return] 0 "%d"))

(fset 'org-to-bullets
      (kmacro-lambda-form [?\C-x ?H ?\M-% ?* ?  return return ?! ?\C-x ?H ?\M-% ?* return ?\C-a tab return ?!] 0 "%d"))

;; So that images open in viewer instead of emacs
(add-hook 'org-mode-hook
      '(lambda ()
             (setq org-file-apps
                   (append '(
                             ("\\.png\\'" . default)
                             ) org-file-apps ))))


;; Org keep refile target collapsed
(defun my/org-refile-preserve-collapsed-parent ()
  (org-up-heading-safe)
  (when (save-excursion
          (end-of-line)
          (org-invisible-p))
    (outline-hide-subtree)))

(add-hook 'org-after-refile-insert-hook #'my/org-refile-preserve-collapsed-parent)

;; Use it to quickly see the todo items without affecing the main buffer
;; I customized the function so that it doesn't keep creating indirect buffers
;; I also customized so that the command doesn't run if it is already in the todo buffer so doesn't close it.
(defun my-org-todo-buffer ()
  "Create new indirect buffer with sparse tree of undone TODO items"
  (interactive)
  (catch 'my-catch
    (if (equal (buffer-name) "my-org-todo-buffer")
	(throw 'my-catch "") ; Whereever need to exit
      )
    (when (get-buffer "my-org-todo-buffer")
      (kill-buffer "my-org-todo-buffer"))
    (clone-indirect-buffer "my-org-todo-buffer" t)
    (org-show-todo-tree nil) ; mimics interactive usage
    (org-remove-occur-highlights)
    (delete-other-windows)
    )
  )

(add-hook 'org-mode-hook 'org-indent-mode)		; Indent mode for org-mode. Indented asterisk instead of multiple asterisks
(setq org-indent-indentation-per-level 1)
(setq org-adapt-indentation t)

(setq org-use-speed-commands 1)

;; Refile within the current buffer only.
(setq org-refile-targets '((nil :maxlevel . 50)))
(setq org-outline-path-complete-in-steps nil)         ; Refile in a single go
(setq org-refile-use-outline-path t)                  ; Show full paths for refiling

(setq org-archive-location "./backup/%s_archive::") ; so that org archives are in subfolder

(setq org-todo-keywords
      '((sequence "TODO" ; Generic Todo
		  "|"
		  "DONE"
		  )))


(setq org-catch-invisible-edits 'show) ; show if anything invisible is edited. Can be set to error to prevent changes

; org-mode html export in bullets format so that all headlines are bullet items. Great for writing emails in org-mode; Disable it for the JS
(setq org-export-headline-levels 0) 
(setq org-export-with-section-numbers nil)


(setq org-cycle-separator-lines 0) ; So that empty lines at the end of content always get folded.

(setq org-startup-with-inline-images t)

; Open files folded
(setq org-startup-folded t)

(set-face-attribute 'org-level-1 nil :weight 'normal)
(set-face-attribute 'org-level-2 nil :weight 'normal)
(set-face-attribute 'org-level-3 nil :weight 'normal)
(set-face-attribute 'org-level-4 nil :weight 'normal)
(set-face-attribute 'org-level-5 nil :weight 'normal)
(set-face-attribute 'org-level-6 nil :weight 'normal)
(set-face-attribute 'org-level-7 nil :weight 'normal)
(set-face-attribute 'org-level-8 nil :weight 'normal)

(defun call-after-theme-function ()
(set-face-attribute 'org-priority  nil :height '0.8)
(set-face-attribute 'org-todo  nil :height '0.8)
(set-face-attribute 'org-done  nil :height '0.8)
(set-face-attribute 'org-date  nil :height '0.8)
)


(setq org-cycle-open-archived-trees nil)

(defun org-subtree-to-indirect-buffer ()
  (interactive)
  (let ((ind-buf (concat (buffer-name) "-narrowclone")))
    (if (get-buffer ind-buf)
        (kill-buffer ind-buf))
    (clone-indirect-buffer-other-window ind-buf t)
    (org-narrow-to-subtree)
    (switch-to-buffer ind-buf)))

(setq org-hide-emphasis-markers t)

(setq org-pretty-entities t)
(setq org-superstar-headline-bullets-list '(8226 8226 8226 8226 8226 8226 8226 8226)) ; small filled bullet
(add-hook 'org-mode-hook (lambda () (org-superstar-mode 1)))
(setq org-startup-indented t)

(setq org-ellipsis "  ¬")


(defun my-set-org-mode-line-spacing ()
  "Set the line spacing in the current buffer to a specific value."
  (setq line-spacing 1))  ; Adjust the 0.2 to the value you prefer
(add-hook 'org-mode-hook 'my-set-org-mode-line-spacing)

;; Set default text size
;(set-face-attribute 'default nil :height 100)
(set-face-attribute 'org-level-1 nil :height 1.1)
(set-face-attribute 'org-level-2 nil :height 1.1)
(set-face-attribute 'org-level-3 nil :height 1.1)
(set-face-attribute 'org-level-4 nil :height 1.1)
(set-face-attribute 'org-level-5 nil :height 1.1)
(set-face-attribute 'org-level-6 nil :height 1.1)
(set-face-attribute 'org-level-7 nil :height 1.1)
(set-face-attribute 'org-level-8 nil :height 1.1)

(setq org-default-priority ?A)


					; Functions for addressing next line in org not going to start of heading

(defun my-next-line (arg)
  (interactive "p")
  (catch 'my-catch
    (next-line)
    (if (and (org-at-heading-p) (looking-at "*"))
	(beginning-of-line)
      )
    )
  )

(defun my-previous-line (arg)
  (interactive "p")
  (previous-line)
  (if (and (org-at-heading-p) (looking-at "*"))
      (beginning-of-line)
    )
  )



  (defvar org-last-heading-pos nil
    "Store the position of the last heading toggled with `org-toggle-progressively`.")

(defvar org-last-toggle-depth 0
  "Track the current toggle depth for `org-toggle-progressively`.")

(defun org-toggle-progressively ()
  "Toggle showing progressively deeper subheadings, then collapse back."
  (interactive)
  (save-excursion
    (org-back-to-heading t)
    (let ((current-pos (point))
          (current-level (org-outline-level)))
      ;; Determine if the heading has changed
      (if (not (equal org-last-heading-pos current-pos))
          (progn
            ;; New heading, start from first sub-level
            (setq org-last-heading-pos current-pos)
            (setq org-last-toggle-depth 1)
            (org-show-entry)
            (org-cycle-hide-drawers 'all)
            (hide-subtree)
            (org-show-children org-last-toggle-depth)
            (message "Showing subheadings up to level %d" org-last-toggle-depth))
        ;; Same heading, check depth
        (if (org-subheading-deeper? current-level org-last-toggle-depth)
            (progn
              ;; Increment depth
              (setq org-last-toggle-depth (1+ org-last-toggle-depth))
              (org-show-entry)
              (org-cycle-hide-drawers 'all)
              (hide-subtree)
              (org-show-children org-last-toggle-depth)
              (message "Showing subheadings up to level %d" org-last-toggle-depth))
          ;; Maximum depth reached, collapse
          (progn
            (hide-subtree)
            (org-show-entry)
            (setq org-last-toggle-depth 0)
            (message "Collapsed to heading.")))))))

(defun org-subheading-deeper? (level depth)
  "Check if there is at least one subheading deeper than the specified depth from the base level."
  (save-excursion
    (org-show-subtree)  ; Temporarily show all to accurately measure depth available.
    (let ((deeper-exists nil))
      (outline-next-heading)
      (while (and (not deeper-exists) (not (eobp)))
        (when (> (org-outline-level) (+ level depth))
          (setq deeper-exists t))
        (outline-next-heading))
      deeper-exists)))

(defun toggle-bold ()
  "Toggle smart bold formatting for the selected text in Org mode.
Removes asterisks if found, otherwise adds bold formatting ensuring no leading or trailing spaces."
  (interactive)
  (if (use-region-p) ; Check if the region is active
      (let ((beg (region-beginning))
            (end (region-end))
            (found-asterisks nil))
        (save-excursion
          ;; Check for asterisks and remove them if found
          (goto-char beg)
          (while (re-search-forward "\\*" end t)
            (replace-match "" nil t)
            (setq found-asterisks t)
            (setq end (1- end))) ; Adjust end due to removal of an asterisk

          ;; If no asterisks were found, adjust the selection and add bold formatting
          (unless found-asterisks
            (goto-char beg)
            ;; Skip leading spaces
            (skip-chars-forward " \t" end)
            (setq beg (point))
            (goto-char end)
            ;; Skip trailing spaces
            (skip-chars-backward " \t" beg)
            (setq end (point))
            ;; Add asterisks
            (goto-char end)
            (insert "*")
            (goto-char beg)
            (insert "*")))

        ;; Refresh fontification to display changes
        (font-lock-ensure beg end))
    (message "No region selected")))



(defun toggle-non-bold-visibility ()
  "Toggle visibility of non-bold text in the current buffer.
Bold text is denoted by *...*."
  (interactive)
  (catch 'my-catch

    ;; Check if any overlay exists
    (let ((overlays-present nil)
          (overlays (overlays-in (point-min) (point-max))))
      (setq overlays-present (not (null overlays)))
      ;; If overlays exist, remove all overlays and end function
      (if overlays-present
          (progn
            (dolist (ov overlays)
              (delete-overlay ov))
            (throw 'my-catch nil)))
      )

    ;; If no overlays, add overlays to hide non-bold text
    (save-excursion
      (goto-char (point-min))
      (cl-loop while (not (eobp)) do
               (beginning-of-line)

	       ;; Check if the line starts with asterisks (org-mode heading) and move to beginning of heading
               (if (looking-at "\\*+")
                   (goto-char (search-forward " " (line-end-position) t)))

	       ;; Check if the remaining part of the line contains any asterisk
               (if (not (search-forward "\*" (line-end-position) t))
                   (let (
			 (overlay (make-overlay (line-beginning-position) (line-end-position)))
			 )
                     (overlay-put overlay 'invisible t))

		 ;; If some asterisks present, now we good deep into selective hiding in the line		   
		 (while (< (point) (line-end-position))
		   ;; Search for the next asterisk
		   (if (search-forward "\*" (line-end-position) t)

		       (let (
			     (non-bold-start (point))
			     (non-bold-end (1- (search-forward "\*")))
			     )
			 ;; Hide text from current point to the position before the asterisk
			 
			 (let (
			       (overlay (make-overlay non-bold-start non-bold-end))
			       )
			   (overlay-put overlay 'invisible t))
			 (goto-char non-bold-end)
			 (forward-char 1)
			 )
		     )
		   
		   
		   ;; Search for the closing asterisk of bold
		   (if (search-forward "\*" (line-end-position) t)
		       ;; if bold closing * found, move after it
		       (progn
			 (goto-char (search-forward "\*" (line-end-position)))
			 (unless (eolp) (forward-char 1))
			 )
		     
		     ;; If no closing asterisk is found, hide till the EOL
		     (let (
			   (overlay (make-overlay (point) (end-of-line)))
			   )
		       (overlay-put overlay 'invisible t))
		     ) ; next * found
		   ) ; End loop to hide non bold portions in line
		 
		 ) ; End of If to check if hide the whole line or not
	       
	       (forward-line 1)
	       ) ; End of line-by-line loop
      )))


					; Disable subscripts
(setq org-use-sub-superscripts nil)


(setq org-default-notes-file "~/capture.org")  ;; Set your capture file

;; Org agenda scans the notes folder (see `my/notes-dir' in config-misc.el).
;; A plain directory in `org-agenda-files' is only scanned at its top level,
;; so notes filed under the deft subfolders (<documents>/emacs/deft/<Category>/)
;; would never reach the agenda. Expand to every .org file under the tree
;; instead so the whole deft/ hierarchy is included.
(defun my/refresh-org-agenda-files ()
  "Set `org-agenda-files' to every .org file under `my/notes-dir'.
Recomputed on demand so folders/files added under the notes tree show
up in the agenda without restarting Emacs."
  (setq org-agenda-files
        (when (file-directory-p my/notes-dir)
          (directory-files-recursively my/notes-dir "\\.org\\'"))))

;; Populate once at load, then refresh before every agenda command so newly
;; added deft categories or notes are picked up automatically. `org-agenda'
;; is the single dispatcher entry point bound in keybindings.el, so advising
;; it covers the agenda, todo list, and every other agenda view.
(my/refresh-org-agenda-files)
(advice-add 'org-agenda :before
            (lambda (&rest _) (my/refresh-org-agenda-files)))

(setq org-capture-templates
      '(
	("t" "Todo" entry (file+headline org-default-notes-file "Tasks")
         "* TODO %?")
	("m" "Meeting notes" entry (file+headline org-default-notes-file "Meeting notes")
	 "* %?\n")
	("b" "Blank" entry (file+headline org-default-notes-file "All")
	 "* %?\n")
	))

;; If I want to go directly to a specific template
;; (defun my-org-capture-blank ()
;;   (interactive)
;;   (org-capture nil "b"))  ;; "b" matches the key in `org-capture-templates`

(defvar my/org-capture-window-state nil
  "Stores the window state before invoking org-capture.")

(defun my/org-capture-fullscreen ()
  "Save the window layout using winner-mode and maximize the capture buffer."
  (winner-save-unconditionally) ;; Save current layout explicitly
  (delete-other-windows)) ;; Maximize capture buffer

(defun my/org-capture-restore-layout ()
  "Restore the window layout after org-capture is done."
  (when (winner-undo)
    (setq my/org-capture-window-state nil))) ;; Undo window changes

(add-hook 'org-capture-mode-hook 'my/org-capture-fullscreen)
(add-hook 'org-capture-after-finalize-hook 'my/org-capture-restore-layout)
(add-hook 'org-capture-after-finalize-hook 'save-buffer t) ;; Run save-buffer after restoring layout

(add-hook 'org-capture-before-finalize-hook 'save-buffer)


(defun org-paste-subtree-at-current-level ()
  (interactive)
  (org-paste-subtree (org-current-level)))

(defun my-quick-capture ()
  "Quickly capture to inbox without template selection."
  (interactive)
  (org-capture nil "b"))

(defun my/org-return ()
  "Handle newline behavior in org-mode. If a region is selected, deselect it and insert a newline."
  (interactive)
  (if (use-region-p)
      (insert-newline-and-deselect)
    (org-return)))
