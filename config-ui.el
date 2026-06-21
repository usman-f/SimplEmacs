(setq visible-bell 1)					; Stop ringing on errors
(setq inhibit-splash-screen t)				; Don't show initial Emacs-logo and info
(setq epa-pinentry-mode 'loopback)			; Keep the password entry within Emacs rather than a popup
(add-hook 'emacs-startup-hook 'toggle-frame-maximized)	; Start emacs maximized
(global-visual-line-mode 1)				; Word wrap for long lines
(menu-bar-mode 1)					; Show Menu Bar - left on to stay beginner-friendly (see "Menu bar" in the README)
;(menu-bar-mode -1)					; Hide Menu Bar - uncomment to go fully keyboard-focused
(tool-bar-mode -1)					; Hide Tool Bar - only the menu bar should show
;(tool-bar-mode 1)					; Show Tool Bar - uncomment to bring back the icon toolbar
(setq initial-scratch-message "")			; Blank Scratch Message at the start

;(setq cursor-type (quote box))
(setq blink-cursor-mode nil)
(setq scroll-bar-mode nil)
(setq frame-title-format "")
(setq inhibit-message nil)

(setq-default mode-line-format nil)
(setq-default header-line-format " %b")

(fset 'yes-or-no-p 'y-or-n-p) ;  Change all yes/no questions to y/n type

(setq save-place t)
(setq save-place-mode t)

(setq mouse-wheel-scroll-amount '(0.06))
(setq mouse-wheel-progressive-speed nil)

; (setq display-buffer-base-action display-buffer-same-window)	; Note working Open buffer list in the current window
;;(setq confirm-nonexistent-file-or-buffer nil) ; Don't ask for confirmation when creating new file or buffer

(advice-add 'load-theme :before (lambda (&rest _) (disable-all-themes)))

;; Trust the themes shipped with this distribution so a fresh user is not
;; prompted with "Loading a theme can run Lisp code... mark as safe?" on
;; first startup. Without this, the "mark as safe" choice only gets
;; persisted into the user's own custom-file, so the prompt keeps coming
;; back until they save customizations.
(setq custom-safe-themes t)




