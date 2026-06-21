(defun yank-to-buffer-end () ; Paste at the end of the buffer
  (interactive)
  (save-excursion
    (end-of-buffer)
    (insert "\n\n")
    (yank)
    ))

(defun add-timestamp-to-filename () ; Dired: Add time stamp to filename
  (interactive)
  (save-excursion
    (dired-do-rename-regexp "^.*$" (concat (format-time-string "%Y-%m-%d %H%M") " \\&"))
    ))

(defun timestamp ()
  (interactive)
  ;(insert (format-time-string "[%Y-%m-%d %A %H:%M]")))
  (insert (format-time-string "[%Y-%m-%d %A]")))

(defun getweeknumber ()
  (interactive)
  (insert (format-time-string "%W") ))

(defun search-google ()
  (interactive)
(web-search (read-string "Search Google: "))
  )

(defun insert-tab (&rest args)
  (interactive "p")
  (insert "	")
  )

(defun my-right-click-copy-paste (&rest args)
  (interactive "r")
  (if (use-region-p)
      (apply 'kill-ring-save args)
    (yank)
    )
  )
