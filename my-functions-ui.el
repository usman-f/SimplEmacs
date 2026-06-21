

(defun change-font-to-monospaced ()
  (interactive)
  (set-frame-font "Consolas")
  ;(set-frame-font "DejaVu Sans Mono-11.25")
  ;(set-default-font "Cousine-12")
  )

(defun change-font-to-non-monospaced ()
  (interactive)
					;  (set-frame-font "Calibri")
  (set-frame-font "Segoe UI")
  (set-face-attribute 'default nil :height 130)
  )

(defun set-monochrome-dark-theme ()
  (interactive)
  (disable-all-themes)
  (load-theme 'doom-challenger-deep)
  (call-after-theme-function)
  )

(defun set-monochrome-light-theme ()
  (interactive)
  (disable-all-themes)
  (load-theme 'tao-yang)
  (call-after-theme-function)
  )

(defun set-monochrome-light-theme2 ()
  (interactive)
  (disable-all-themes)
					;  (enable-theme 'doom-acario-light)
  (load-theme 'doom-ayu-mirage)
  (call-after-theme-function)  
  )

(defun set-my-standard-theme ()
  (interactive)
  (disable-all-themes)
  (load-theme 'doom-one)
  (call-after-theme-function)
  )

;; Enable/Disable ScrollBar/MenuBar
(defun scroll-and-menu-bar-mode (arg)
  (interactive "p")
       (setq arg
	    (if (frame-parameter nil 'vertical-scroll-bars) -1 1))
    (setq arg (prefix-numeric-value arg))
  (scroll-bar-mode arg)
  (menu-bar-mode arg)
  )

;; Adjust current window
(defun my/shrink-window-horizontally (&optional columns)
  "Shrink the current window's width by COLUMNS or a default amount."
  (interactive "P")
  (setq columns (if columns (prefix-numeric-value columns) 3))  ; Default to 3 columns
  (shrink-window-horizontally columns))

(defun my/enlarge-window-horizontally (&optional columns)
  "Enlarge the current window's width by COLUMNS or a default amount."
  (interactive "P")
  (setq columns (if columns (prefix-numeric-value columns) 3))  ; Default to 3 columns
  (enlarge-window-horizontally columns))


(defun toggle-mode-line () "Toggles the mode-line."
  (interactive)
  (setq mode-line-format
        (if mode-line-format
            nil
          (default-value 'mode-line-format))))

; Disable previous theme before enabling a new one
(defun disable-all-themes ()
  "disable all active themes."
  (dolist (i custom-enabled-themes)
    (disable-theme i)))


(setq-default left-margin-width 3 right-margin-width 0) ; Define new widths.
 (set-window-buffer nil (current-buffer)) ; Use them now.
