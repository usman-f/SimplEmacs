(defun toggle-window-split ()
  (interactive)
  (if (= (count-windows) 2)
      (let* ((this-win-buffer (window-buffer))
         (next-win-buffer (window-buffer (next-window)))
         (this-win-edges (window-edges (selected-window)))
         (next-win-edges (window-edges (next-window)))
         (this-win-2nd (not (and (<= (car this-win-edges)
                     (car next-win-edges))
                     (<= (cadr this-win-edges)
                     (cadr next-win-edges)))))
         (splitter
          (if (= (car this-win-edges)
             (car (window-edges (next-window))))
          'split-window-horizontally
        'split-window-vertically)))
    (delete-other-windows)
    (let ((first-win (selected-window)))
      (funcall splitter)
      (if this-win-2nd (other-window 1))
      (set-window-buffer (selected-window) this-win-buffer)
      (set-window-buffer (next-window) next-win-buffer)
      (select-window first-win)
      (if this-win-2nd (other-window 1))))))


(defun list-known-bindings (key)
  (interactive "kList known bindings for key: ")
  (with-current-buffer (get-buffer-create "*known bindings*")
    (erase-buffer)
    (mapatoms (lambda (sym)
                (when (or (eq sym 'global-map)
                          (and (boundp sym)
                               (symbol-value sym)
                               (s-ends-with-p "-mode-map" (symbol-name sym))
                               (keymap (symbol-value sym))))
                  (let ((binding (lookup-key (symbol-value sym) key t)))
                    (when (and binding
                               (not (numberp binding)))
                      (insert (format "%-40s `%s'\n"
                                      (format "`%s'" sym)
                                      (if (keymap binding)
                                          "KEYMAP"
                                        binding))))))))
    (sort-lines nil (point-min) (point-max))
    (goto-char (point-min))
    (insert
     (format "Known bindings for key: %s\n\n" (key-description key))
     (format "%-40s %s" "Map" "Binding\n")
     (s-repeat 40 "-") " " (s-repeat 30 "-") "\n") 
    (display-buffer (current-buffer))))

(defun other-window-ignore (arg &optional all-frames)
  "Ignore some windows while calling `other-window'."
  (interactive "p")
  (let (result-win)
    (while (progn
             (other-window arg all-frames)
             (setq result-win (selected-window))
             ;; Set window to ignore here:
             ;; Change '*ignore-this*' to the buffer-name
             ;; or window-name you want to ignore.
             (with-selected-window result-win 
               (string= (buffer-name) "*Ibuffer*"))))
    result-win))
