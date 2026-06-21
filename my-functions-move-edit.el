
(defun delete-or-kill-line ()
  "If mark is active, kill line with Ctrl+K, otherwise, delete backwards with DEL"
  (interactive)
  (if (use-region-p)
      (kill-line)
    (delete-backward-char 1)))

(defun forward-word-advanced (arg)
  (interactive "^p") ;; The "^" ensures shift-selection works
  (catch 'my-catch
    (if (string-match "[\n]" (string (following-char)))
        (progn
          (forward-to-word 1)
          (throw 'my-catch "")))
    (if (string-match "[^a-zA-Z0-9]" (string (char-after)))
        (progn
          (forward-char)
          (re-search-forward "[a-zA-Z0-9()\t\n]" nil t)
          (backward-char)
          (throw 'my-catch "")))
    (if (string-match "[a-zA-Z0-9]" (string (char-after)))
        (forward-to-word 1))))

(defun backward-word-advanced (arg)
  (interactive "^p") ;; The "^" ensures shift-selection works
  (catch 'my-catch
    (if (looking-at "[^a-zA-Z0-9]")
        (progn
          (backward-word)
          (throw 'my-catch "")))
    (if (looking-at "[a-zA-Z0-9]")
        (progn
          (backward-word 1)
          (throw 'my-catch "")))
    (backward-word))) ;; Default fallback movement

;; Deletions without kill ring

(defun my-delete-forward-word (arg)
  "Delete characters forward until encountering the end of a word.
With argument, do this that many times.
This command does not push text to `kill-ring'."
  (interactive "p")
  (delete-region
   (point)
   (progn
     (forward-word-advanced arg)
     (point))))

(defun my-delete-backward-word (arg)
  "Delete characters forward until encountering the end of a word.
With argument, do this that many times.
This command does not push text to `kill-ring'."
  (interactive "p")
  (delete-region
   (point)
   (progn
     (backward-word-advanced arg)
     (point))))


(defun my-forward-kill-word-and-whitespace ()
  "If `point' is followed by whitespace kill that.
Otherwise call `kill-word'"
  (interactive)
  (catch 'my-catch 			; Used to exit the function on throw 'my-catch
    (if (looking-at "[ \t]") 		; If on space or tab: Delete spaces and tabs
	(progn
	  (let ((pos (point)))
	    (re-search-forward "[^ \t]" nil t) ; kill till one of these
	    (backward-char)
	    (delete-region pos (point)))
	  (throw 'my-catch ""))
      )
    
    (if (looking-at "[^A-Za-z0-9\n]") ; If not one of these
	(let ((pos (point)))
	  (re-search-forward "[A-Za-z0-9 \n]" nil t) ; kill till one of these
	  (backward-char)
	  (delete-region pos (point))
	  (throw 'my-catch ""))
      )
    
    (if (looking-at "[A-Za-z0-9\n]") ; If on an alphanumeric
	(progn
	  (my-delete-forward-word 1) ; Delete the forward word
	  (if (looking-at "[ \t]")
	      (progn
		(let ((pos (point)))
		  (re-search-forward "[^ \t]" nil t) ; kill till one of these - so that all blank spaces after the word are deleted as well.
		  (backward-char)
		  (delete-region pos (point)))
		)
	    (throw 'my-catch ""))
	  )
      )
    )
  )


(defun my-delete-line ()
  "Delete text from current position to end of line char.
This command does not push text to `kill-ring'."
  (interactive)
  (delete-region
   (point)
   (progn (end-of-line 1) (point)))
  (delete-char 1))

(defun my-delete-line-till-end-only ()
  "Delete text from current position to end of line char.
This command does not push text to `kill-ring'."
  (interactive)
  (delete-region
   (point)
   (progn (end-of-line 1) (point)))
  )

(defun my-delete-line-backward ()
  "Delete text between the beginning of the line to the cursor position.
This command does not push text to `kill-ring'."
  (interactive)
  (let (p1 p2)
    (setq p1 (point))
    (beginning-of-line 1)
    (setq p2 (point))
    (delete-region p1 p2)))

(defun my-smart-delete-line ()
  (interactive)
  (catch 'my-catch
    (if (looking-at "[\n]")
	(progn
	  (my-delete-line)
	  (throw 'my-catch "")
	  )
      )
    (my-delete-line-till-end-only) ; if the above hasn't exited
    )
  )



(defun my-zap-up-to-char (arg char)
  "Delete up to, but not including ARGth occurrence of CHAR.
Case is ignored if `case-fold-search' is non-nil in the current buffer.
Goes backward if ARG is negative; error if CHAR not found.
Ignores CHAR at point."
  (interactive "p\ncZap up to char: ")
  (let ((direction (if (>= arg 0) 1 -1)))
    (delete-region (point)
		 (progn
		   (forward-char direction)
		   (unwind-protect
		       (search-forward (char-to-string char) nil nil arg)
		     (backward-char direction))
		   (point)))))

(defun my-zap-up-to-char-backward (arg char)
  "Delete up to, but not including ARGth occurrence of CHAR.
Case is ignored if `case-fold-search' is non-nil in the current buffer.
Goes backward if ARG is negative; error if CHAR not found.
Ignores CHAR at point."
  (interactive "p\ncZap up to char: ")
  (let ((direction (if (>= arg 0) 1 -1)))
    (delete-region (point)
		 (progn
		   (backward-char direction)
		   (unwind-protect
		       (search-backward (char-to-string char) nil nil arg)
		     (forward-char direction))
		   (point)))))

(defun my-zap-to-char (arg char)
  "Kill up to and including ARGth occurrence of CHAR.
Case is ignored if `case-fold-search' is non-nil in the current buffer.
Goes backward if ARG is negative; error if CHAR not found."
  (interactive (list (prefix-numeric-value current-prefix-arg)
		     (read-char "Zap to char: " t)))
  ;; Avoid "obsolete" warnings for translation-table-for-input.
  (with-no-warnings
    (if (char-table-p translation-table-for-input)
	(setq char (or (aref translation-table-for-input char) char))))
  (delete-region (point) (progn
			 (search-forward (char-to-string char) nil nil arg)
			 (point))))

;;If text selected and press enter, do not replace text with enter
(defun insert-newline-and-deselect ()
  "Insert a newline at the end of the selection and deselect the text."
  (interactive)
  (let ((end (max (point) (mark))))
    (goto-char end)
;    (insert "\n")
    (deactivate-mark))) 

(defun toggle-char-case ()
  "Toggle the case of the character at point."
  (interactive)
  (let ((char (char-after)))
    (when char
      (if (>= char ?a)
          (if (<= char ?z)
              (replace-char char (- char 32)) ;; Convert lowercase to uppercase
            (replace-char char (+ char 32))) ;; Convert uppercase to lowercase
        (if (>= char ?A)
            (if (<= char ?Z)
                (replace-char char (+ char 32)) ;; Convert uppercase to lowercase
              (replace-char char (- char 32)))))))) ;; Convert lowercase to uppercase

(defun replace-char (old new)
  "Replace OLD character at point with NEW character."
  (delete-char 1)
  (insert-char new))


(defun cut-whole-line ()
  "Cut the entire line where the cursor is located and place it in the clipboard."
  (interactive)
  (let ((beg (line-beginning-position))
        (end (line-beginning-position 2)))  ;; Ensures we capture the newline
    (kill-region beg end)  ;; Remove from buffer
    (when (display-graphic-p)
      (gui-set-selection 'CLIPBOARD (current-kill 0)))  ;; Place in clipboard
    (message "Line cut to clipboard.")))  ;; Feedback




