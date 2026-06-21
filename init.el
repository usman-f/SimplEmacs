;; Standalone entry point for the public distribution.
;;
;; Loading this file is enough to boot a working Emacs config: it sets up
;; package management, loads every topic file in order, then applies the
;; theme. Nothing here is aware of the surrounding repository or any
;; personal/per-machine layer — drop this folder somewhere on its own and
;; it just works.

;; Setup package
(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
		("nongnu" . "https://elpa.nongnu.org/nongnu/")
		))
(package-initialize)

;; Bootstrap use-package
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

;; Enable use-package
(eval-when-compile
  (require 'use-package))

;; Automatically install packages
(require 'use-package-ensure)
(setq use-package-always-ensure t)

;; Helper: load a file only if it exists. Exposed so wrappers can use it
;; for their own optional files without redefining the same one-liner.
(defun my/load-if-exists (path)
  "Load PATH when it exists, otherwise do nothing."
  (when (file-exists-p path)
    (load path)))

(let ((dir (file-name-directory (or load-file-name buffer-file-name))))
  (dolist (f '("load-packages.el"
               "my-functions-move-edit.el"
               "my-functions-utilities.el"
               "my-functions-collected.el"
               "my-functions-ui.el"
               "config-ui.el"
               "config-misc.el"
               "config-misc-modes.el"
               "config-ibuf.el"
               "config-orgmode.el"
               "config-deft.el"
               ;; Keybindings load last so they win over anything set up earlier
               "keybindings.el"))
    (load (expand-file-name f dir))))

;; Apply at the end
(set-monochrome-dark-theme)
(add-hook 'window-setup-hook #'change-font-to-non-monospaced)
