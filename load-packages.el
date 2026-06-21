(use-package doom-themes
  :preface (defvar doom-nord-region-highlight t))

(use-package tao-theme)

;; Theme is applied at the end of init.el via `set-monochrome-dark-theme`.
;; This second `use-package doom-themes` declaration is intentional — needed
;; for first-run install (see CLAUDE.md).
(use-package doom-themes)
;; (setq doom-theme 'doom-one) ; doom-emacs-only variable, no effect here

(use-package org)
(require 'org-mouse) ; Click on star to open close

(require 'epa-file)

(use-package smex)

(use-package ibuffer)
(require 'ibuf-ext)

(use-package company)

(use-package markdown-mode)

(use-package region-bindings-mode)

(require 'dired)

(use-package workgroups2
  :ensure t
  :config
;  (setq wg-prefix-key (kbd "C-c w"))
  (setq wg-default-session-file (expand-file-name ".workgroups" user-emacs-directory))
  (workgroups-mode 1))

(use-package rainbow-delimiters
  :ensure t
  :hook (emacs-lisp-mode . rainbow-delimiters-mode))

(use-package aggressive-indent
  :ensure t)
(add-hook 'emacs-lisp-mode-hook #'aggressive-indent-mode)


(use-package ido-vertical-mode)
(use-package helm)
(use-package crux)
(use-package deft)
(use-package avy)

(use-package projectile
  :ensure t
  :init
  (setq projectile-indexing-method 'alien) ; Ensure compatibility with large projects
  :config
  (projectile-mode +1))

(use-package org-superstar)
(use-package move-text)
(use-package web-search)
