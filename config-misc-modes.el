;; deft
(setq deft-use-filename-as-title t)
(setq deft-use-filter-string-for-filename t)
(setq deft-auto-save-interval 0)
;(setq deft-text-mode 'org-mode) ;Disabling since I want to use text as well.
;(setq deft-recursive t) ; Disabling search in sub directories so that I can archive stuff


;; smex
(smex-initialize) 	; Can be omitted. This might cause a (minimal) delay when Smex is auto-initialized on its first run.
(advice-add 'smex :around
  (lambda (orig-fun &rest args)
    (let ((ido-cannot-complete-command
           `(lambda ()
              (interactive)
              (if (string= " " (this-command-keys))
                  (insert ?-)
                (funcall ,ido-cannot-complete-command)))))
      (apply orig-fun args))))


;; avy
(setq avy-keys (number-sequence ?a ?z))

;; ido
; remove auto-completion using space so that I can have spaces in file and buffer names
(with-eval-after-load 'ido
  (add-hook 'ido-setup-hook
            (lambda ()
              (define-key ido-completion-map (kbd "SPC") nil))))

(ido-mode t)
(ido-vertical-mode t) ; Vertical listings in find files
;(setq ido-enable-flex-matching t) ; if not matches, tries to find sequence of letter. i.e. acronyms

;; dired
; So that find-name-dired results don't contain unnecessary details
(defun xah-dired-mode-setup ()
  "to be run as hook for `dired-mode'."
  (dired-hide-details-mode 1))
(add-hook 'dired-mode-hook 'xah-dired-mode-setup)

(put 'dired-find-alternate-file 'disabled nil)		; In dired, 'a' can be used to keep the current buffer

(setq dired-free-space nil)
(defun my-dired-mode-hook ()
  "Custom behaviours for `dired-mode'."
  ;; `truncate-lines' is automatically buffer-local.
  (setq truncate-lines t))

(add-hook 'dired-mode-hook #'my-dired-mode-hook)


;; region bindings mode
(region-bindings-mode t)
