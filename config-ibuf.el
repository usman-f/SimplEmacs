(add-to-list 'ibuffer-never-show-predicates "^\\*")

(defun my/replace-no-ext-in-name (name)
  "Strip a trailing '.org' from NAME, leaving other names untouched."
  (if (and (> (length name) 4)
           (string-equal (substring name -4) ".org"))
      (replace-regexp-in-string "\\.org\\'" "" name)
    name))

(define-ibuffer-column no-ext-in-name
  (:name "Modified Name"
         :inline t)
  (my/replace-no-ext-in-name (buffer-name buffer)))

;ibuffer settings
(setq ibuffer-formats
      '((mark " " (no-ext-in-name))))

(setq ibuffer-show-empty-filter-groups nil)
;(setq ibuffer-use-header-line nil)
(setq ibuffer-display-summary nil)

(add-hook 'ibuffer-mode-hook
  (lambda ()
    (setq ibuffer-filter-groups
          '(("Files" (filename . ".*"))  ; All buffers with a filename
            ("Temporary" (name . ".*"))))  ; All other buffers
    (ibuffer-update nil t)))

(defadvice ibuffer-update-title-and-summary (after remove-column-titles)
   (save-excursion
      (with-current-buffer "*Ibuffer*")
;      (toggle-read-only 0)
      (goto-char 1)
      (search-forward "-\n" nil t)
      (delete-region 1 (point))
      (let ((window-min-height 1)) 
        ;; save a little screen estate
        (shrink-window-if-larger-than-buffer))
      ;(toggle-read-only)
      ))
  
  (ad-activate 'ibuffer-update-title-and-summary)

;(add-hook 'ibuffer-hook (lambda () (setq inhibit-message nil)))
(add-hook 'ibuffer-hook
          (lambda ()
            (ibuffer-do-sort-by-filename/process)))

(add-hook 'ibuffer-hook (lambda () (setq truncate-lines t)))



; Don't ask for cofirmation when killing buffers
(setq ibuffer-expert t)

(add-hook 'ibuffer-mode-hook (lambda () (ibuffer-auto-mode 1)))

