; -*- lexical-binding: t; -*-
(set-language-environment "utf-8")
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(setq package-check-signature nil)
(setq default-directory "c:/Users/por/")


; Add Melpa Repo
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://stable.melpa.org/packages/") t)
(package-initialize)

; Disable Emacs Start Screen
(setq inhibit-startup-screen t)
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)

; fonts
(set-fontset-font t 'thai (font-spec :family "Leelawadee UI"))
(setq inhibit-compacting-font-caches t)
(set-face-attribute 'default nil :font "Cascadia Mono" :height 140)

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

(use-package olivetti :ensure t)
(use-package solarized-theme :ensure t)
(use-package ivory-themes
  :vc (:url "https://github.com/khzaw/ivory-themes.git"
       :rev :newest)
  :demand t
  :custom
  (ivory-themes-bold-constructs t)
  (ivory-themes-italic-constructs nil))
(use-package gruber-darker-theme :ensure t)
; (use-package eink-theme :ensure t)
(use-package leuven-theme :ensure t)
(use-package zenburn-theme
  :ensure t
  :config
  (setq zenburn-use-variable-pitch t
	zenburn-scale-org-headlines t
	zenburn-scale-outline-headlines t))
					; Set line height
(use-package gruvbox-theme :ensure t)
(load-theme 'gruvbox-dark-soft t)
(setq-default line-spacing 0.3)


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
      org-indent-mode t
      org-hide-emphasis-markers t
      org-list-allow-alphabetical t)


(use-package org-superstar
  :ensure t
  :hook (org-mode . org-superstar-mode)
  :config
  (setq org-superstar-headline-bullets-list '("◉" "○" "✸" "✿")))
;; (use-package org-modern
;;   :ensure t
;;   :hook (org-mode . org-modern-mode)
;;   :custom
;;   (org-modern-list '((?- . "•")
;;                      (?+ . "◦")
;;                      (?* . "▪"))))

;; (global-org-modern-mode)


; Writing stuff
(global-visual-line-mode)
(setq sentence-end-double-space nil)

					; Modes
					; Autohotkey
(use-package ahk-mode
  :ensure t
  :mode "\\.ahk\\'")

					; Shortcuts
(global-set-key (kbd "C-;") 'comment-line)
(global-set-key (kbd "C-?") 'undo-redo)

(defun duplicate-line ()
  "Duplicate current line"
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))
(global-set-key (kbd "C-,") 'duplicate-line)

(use-package move-text
  :ensure t
  :config
  (move-text-default-bindings))
