;; Global and mode-local key bindings.

;; Unset from modes
(define-key ibuffer-mode-map (kbd "C-t") nil)
;;(define-key ibuffer-mode-map (kbd "<return>") nil) ; Going back to pressing enter going to buffer in same window
;;(define-key ibuffer-mode-map (kbd "<return>") 'ibuffer-visit-buffer-other-window)
(define-key org-mode-map (kbd "C-j") nil)
(define-key org-mode-map (kbd "C-\'") nil) 
(global-unset-key (kbd "C-j"))
(define-key dired-mode-map (kbd "C-t") nil) ; So that C-t can be used as command in Dired

(global-unset-key (kbd "C-p"))
(global-unset-key (kbd "C-S-p"))
(global-unset-key (kbd "C-S-i"))
(global-unset-key (kbd "C-S-k"))
(global-unset-key (kbd "C-k"))

(define-key org-mode-map (kbd "C-,") nil) ;
(define-key org-mode-map (kbd "C-.") nil) ; 
(define-key org-mode-map (kbd "C-'") nil) ;
(global-unset-key (kbd "C-c c"))

;; Needed for preferred functionality
(define-key region-bindings-mode-map (kbd "RET") 'insert-newline-and-deselect)
(global-unset-key (kbd "<delete>"))
(global-set-key (kbd "<delete>") 'delete-or-kill-line) ; Replace default delete with my own version

;; To distinguish using C-i from tab
(keymap-set input-decode-map "C-i" [C-i])
(keymap-set input-decode-map "C-S-i" [C-S-i])

;; ________________________________________

;; Misc important and frequently used
(global-set-key (kbd "C-t") 'helm-M-x)

(global-set-key (kbd "C-n") 'other-window-ignore) ; own version of other window, will cause a crash if multiple windows are only buffer windows
(global-set-key (kbd "C-y") 'avy-goto-word-1)

(define-key global-map (kbd "C-:") 'my-zap-up-to-char)
(define-key global-map (kbd "C-S-u") 'toggle-char-case)

(global-set-key (kbd "C-{")  'move-text-up)
(global-set-key (kbd "C-\"")  'move-text-down)

(global-set-key (kbd "C-p") 'ido-switch-buffer)
(with-eval-after-load 'message
  (define-key message-mode-map (kbd "C-p") 'ido-switch-buffer))

;; Cursor position
(global-set-key (kbd "C-S-h")  'pop-to-mark-command) 
(global-set-key (kbd "C-S-n") 
		(lambda ()
		  (interactive)
		  (push-mark (point) t nil)))
(global-set-key (kbd "C-&")  'beginning-of-buffer) ; 
(global-set-key (kbd "C-*")  'end-of-buffer) ; 

;; Line cursor movements
(global-set-key (kbd "C-h") 'beginning-of-line)
(global-set-key (kbd "C-;") 'end-of-line)
(global-set-key (kbd "C-k") 'next-line) ; it seems my-next-line not needed
(global-set-key (kbd "C-<i>") 'previous-line) ; it seems my-previous-line not needed

;; Line deletions
(global-set-key (kbd "C-'") 'my-smart-delete-line)
;; C-S-' (same chord as C-") collided with move-text-down / org heading move,
;; so the delete-line-backward binding is disabled to clear the conflict. The
;; `my-delete-line-backward' function stays defined in my-functions-move-edit.el
;; if you want to re-enable it.
;; (global-set-key (kbd "C-S-'") 'my-delete-line-backward) ; Ctrl+Shift+k

(global-set-key (kbd "C-c x") 'cut-whole-line)

;; Word cursor movements
(global-set-key (kbd "C-l") 'forward-word-advanced);So that the cursor moves to be next word instead to the end of the current word
(global-set-key (kbd "C-j") 'backward-word-advanced);So that the cursor moves to be next word instead to the end of the current word

;; Word deletions
(global-set-key (kbd "C-o") 'my-forward-kill-word-and-whitespace)
(global-set-key (kbd "C-u") 'my-delete-backward-word)
(global-set-key (kbd "C-<backspace>") 'my-delete-backward-word)

;; Characters cursor movements
(global-set-key (kbd "C-.") 'right-char)
(global-set-key (kbd "C-,") 'left-char)

(global-set-key (kbd "C->") (kbd "S-<right>"))
(global-set-key (kbd "C-<") (kbd "S-<left>"))

;; Character deletions
(global-set-key (kbd "<delete>") 'delete-char)
(global-set-key (kbd "DEL") 'backward-delete-char-untabify)
(global-set-key (kbd "C-/") 'delete-char) ; forward-delete a char (mirrors better-ctrl-ahk ^/::Send {Del})

;; Other text manipulations
(global-set-key (kbd "C-a") 'mark-whole-buffer)

(global-set-key (kbd "C-c d") 'crux-duplicate-current-line-or-region)
(global-set-key (kbd "C-c e") 'yank-to-buffer-end)
(global-set-key (kbd "C-z") 'undo)

;; Text insertaion
(global-set-key (kbd "C-x t") 'timestamp)

;; Window and Buffer management
(global-set-key (kbd "C-S-p") 'ibuffer)
(global-set-key (kbd "C-w") (lambda () (interactive) (kill-this-buffer)))

(define-key ibuffer-mode-map (kbd "k") 'ibuffer-forward-line) ; Map 'k' to move forward
(define-key ibuffer-mode-map (kbd "i") 'ibuffer-backward-line) ; Map 'i' to move backward

(global-set-key (kbd "C-0") 'delete-window)
(global-set-key (kbd "C-1") 'delete-other-windows)
(global-set-key (kbd "C-2") 'split-window-below)
(global-set-key (kbd "C-3") 'split-window-right)

(global-set-key (kbd "C-c j") 'winner-undo)
(global-set-key (kbd "C-c l") 'winner-redo)

;; C-S-m disabled — the indirect-buffer binding didn't work reliably.
;; (global-set-key (kbd "C-S-m") 'org-tree-to-indirect-buffer)

;; File Management
(global-set-key (kbd "C-S-o") 'ido-find-file) ; to make it similar to vscode open project
(define-key projectile-mode-map (kbd "C-r") 'projectile-switch-project)
(define-key dired-mode-map (kbd "C-o") 'dired-find-file-other-window)

;; GUI
(global-set-key (kbd "C-<f2>") 'change-font-to-non-monospaced)
(global-set-key (kbd "C-<f3>") 'change-font-to-monospaced)
(global-set-key (kbd "C-<f5>") 'set-my-standard-theme)
(global-set-key (kbd "C-<f6>") 'set-monochrome-dark-theme)
(global-set-key (kbd "C-<f7>") 'set-monochrome-light-theme)
(global-set-key (kbd "C-<f8>") 'set-monochrome-light-theme2)
(define-key global-map (kbd "C-=") 'text-scale-increase)
(define-key global-map (kbd "C--") 'text-scale-decrease)
(global-set-key [double-mouse-3] 'scroll-and-menu-bar-mode)
(global-set-key [double-mouse-1] 'toggle-frame-fullscreen)

;; Make search similar to other applications - work in progress
(global-set-key (kbd "C-f") 'isearch-forward)
(define-key isearch-mode-map (kbd "RET") 'isearch-repeat-forward) ; not working
(define-key isearch-mode-map (kbd "ESC") 'isearch-exit)

;; Programming
(global-set-key (kbd "C-?") 'comment-line)

;; ________________________________________

;; Orgmode
(global-set-key (kbd "C-c c") 'my-quick-capture)

(define-key org-mode-map (kbd "C-{") (kbd "M-<up>"))
(define-key org-mode-map (kbd "C-\"") (kbd "M-<down>"))
(define-key org-mode-map (kbd "C-}") (kbd "M-S-<left>"))
(define-key org-mode-map (kbd "C-|") (kbd "M-S-<right>"))


(define-key org-mode-map (kbd "C-S-<return>") 'org-meta-return)

(setq org-speed-commands
      '(

	
	;; Go to parent heading
	("w" . outline-up-heading)
	("u" . outline-up-heading)

	;; Same level - previous and next
	("s" . org-backward-heading-same-level)
	("j" . org-backward-heading-same-level)
	("f" . org-forward-heading-same-level)
	("l" . org-forward-heading-same-level)

	;; Any level - previous and next
	("e" . org-previous-visible-heading)
	("i" . org-previous-visible-heading)
	("d" . org-next-visible-heading)
	("k" . org-next-visible-heading)
	
	;; Toggle heading expansion
	("a" . org-cycle)
	(";" . org-cycle)

	;; Refile tree
	("r" . org-refile)
	("o" . org-refile)
	
	;; Archive tree
	("'" .  org-archive-subtree)
	("g" .  org-archive-subtree)
					; (";" . org-archive-to-archive-sibling)

	;; Cycle TODO state
	("t" . org-todo)
					;	("'" . org-todo)
	;; org-shiftleft cycles the TODO keyword; org-shiftdown changes priority.
	("," . (lambda () (interactive) (org-shiftleft)))   ; TODO
	("." . (lambda () (interactive) (org-shiftdown)))   ; Priority

	;; Cut/copy/paste subtree
	("x" . org-cut-subtree)
	("c" . org-copy-subtree)
	("v" . org-paste-subtree-at-current-level)

	;; Changed heading identation
	("E" . org-move-subtree-up)
	("D" . org-move-subtree-down)
	("S" . org-promote-subtree)
	("F" . org-demote-subtree)
	("I" . org-move-subtree-up)
	("K" . org-move-subtree-down)
	("J" . org-promote-subtree)
	("L" . org-demote-subtree)

	))

(define-key org-mode-map (kbd "C-c r") 'my-org-archive)
(define-key org-mode-map (kbd "C-c t") 'my-org-todo-buffer)
(define-key org-mode-map (kbd "<tab>") 'org-cycle) ;
(define-key org-mode-map (kbd "C-<tab>") 'insert-tab) ;
(define-key org-mode-map (kbd "M-r") 'org-refile)
(global-set-key (kbd "C-c u") 'org-previous-visible-heading)
(global-set-key (kbd "C-c C-u") 'outline-up-heading)
(define-key org-mode-map (kbd "C-S-b") 'toggle-bold)
(define-key org-mode-map (kbd "RET") 'my/org-return)

					;(global-set-key (kbd "C-c c") 'my-org-capture-blank)
(global-set-key (kbd "C-c a") 'org-agenda)
(global-set-key (kbd "C-c o") (lambda () (interactive) (find-file org-default-notes-file)))

;; ________________________________________

;; File management
(global-set-key (kbd "C-c I") 'crux-find-user-init-file)


(global-set-key (kbd "C-]") 'search-google)

;; ________________________________________

;; Deft note categories (personal/keybindings.el rebinds these per machine).
;; The distribution ships the generic `deft-personal' and `deft-work'
;; categories; the remaining spare keys point at `deft-personal' too, and the
;; other categories live in personal/.
(global-set-key (kbd "<f5>") 'deft-personal)   ; was deft-technicalreference
(global-set-key (kbd "<f6>") 'deft-work)
(global-set-key (kbd "<f7>") 'ispell-buffer)   ; spell-check buffer; was deft-codesnippets
(global-set-key (kbd "<f8>") 'deft-personal)   ; was deft-projects
(global-set-key (kbd "<f9>") 'deft-personal)   ; was deft-general
(global-set-key (kbd "<f10>") 'deft-personal)  ; was deft-life

;; Custom function keys
(global-set-key (kbd "C-M-<f15>") 'org-archive-subtree)
