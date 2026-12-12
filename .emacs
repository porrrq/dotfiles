; -*- lexical-binding: t; -*-
(set-language-environment "utf-8")
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(setq package-check-signature nil)

; Add Melpa Repo
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://stable.melpa.org/packages/") t)
(package-initialize)

; Disable Emacs Start Screen
(setq inhibit-startup-screen t)
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)

; Relative Line
; (global-display-line-numbers-mode 1)
; (setq display-line-numbers-type 'relative)

; fonts
; (set-fontset-font t 'thai (font-spec :family "Sarabun"))
(setq inhibit-compacting-font-caches t)
(set-face-attribute 'default nil :font "Garuda" :height 140)

(use-package vertico
  :ensure t
  :init
  (vertico-mode))
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion)))))

; Theme & Visual Stuff
(use-package solarized-theme :ensure t)
; (use-package gruber-darker-theme :ensure t)
; (use-package eink-theme :ensure t)
(load-theme 'solarized-dark-high-contrast t)
; Add  padding around the inside edge of the Emacs frame
(add-to-list 'default-frame-alist '(internal-border-width . 10))
; Set line height
(setq-default line-spacing 0.05)
(use-package olivetti :ensure t)


; Dictionary
(global-set-key (kbd "C-c l") #'dictionary-lookup-definition)
; (setq dictionary-server "dict.org")
; Spell-check
(setq ispell-program-name "aspell")


; Org stuff
(setq org-startup-indented t
      org-src-fontify-natively t
      org-pretty-entities t
      org-fontify-whole-block-delimiter-line t
      org-indent-mode t)

; Writing stuff
(global-visual-line-mode)
(setq sentence-end-double-space nil)
