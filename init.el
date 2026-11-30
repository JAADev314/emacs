;;; -*- lexical-binding: t; -*-

;; configuration config ---------------------------------------
(require 'package)
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)
(dolist (archive '(("melpa" . "https://melpa.org/packages/")
		   ("org" . "https://orgmode.org/elpa/")
		   ("melpa-stable" . "https://stable.melpa.org/packages/")
		   ))
  (add-to-list 'package-archives archive))

(setq my-emacs-directory
      (cond
       ((eq system-type 'windows-nt) "~/emacs/")
       (t "/emacs/")))
(setq emacs-custom-directory
      (cond
       ((eq system-type 'windows-nt) "~/.emacs.d/custom.el")
       (t "/emacs/custom.el")))

(setq custom-file emacs-custom-directory)
(load-file custom-file)
(load (concat my-emacs-directory "rc.el"))
(load (concat my-emacs-directory "myfunctions.el"))

(package-initialize)

;; visuals --------------------------------------------------
(setq visible-bell 1
;;      display-line-numbers-type 'relative
      inhibit-splash-screen t)
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode)

(use-package modus-themes)
(modus-themes-load-theme 'modus-vivendi-tinted)


;; ------------------------------------------------------------
(use-package swiper)
(use-package ivy
  :diminish
  :bind (("C-s" . swiper))
  :config (ivy-mode 1))

(use-package counsel)


;; move-text
(rc/require 'move-text)
(global-set-key (kbd "M-p") 'move-text-up)
(global-set-key (kbd "M-n") 'move-text-down)

;; multiple-cursors
(rc/require 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;; emacs' windows
(rc/require 'ace-window)
(global-set-key (kbd "M-o") #'ace-window)

;; helm keybinds
(rc/require 'helm-descbinds)
(global-set-key (kbd "C-h b") 'helm-descbinds)
(global-set-key (kbd "C-h B") 'describe-bindings)

;; misc
(global-set-key (kbd "C-,") 'duplicate-and-move-down)
(global-set-key (kbd "C-c l") 'mark-whole-line)
(global-set-key (kbd "C-c i") #'open-init-el)

;; org-mode
(rc/require 'org)
(rc/require 'org-bullets)
(setq org-startup-indented t)
(defun org-setup ()
  (setq org-bullets-bullet-list '("◉" "○" "△" "◇" "⬡" "▪")) ;; see below for other possible characters
  (setq org-ellipsis " ▾")
  (setq org-hide-emphasis-markers t)
  (org-bullets-mode 1)
  )
(add-hook 'org-mode-hook #'org-setup)
    ;; ● ○ ◉ ◎ ◌ ◍ ⦿ ⊙ ⊚ | ▲ △ ▼ ▽ ◀ ◁ ▶ ▷ ◢ ◣ | ◆ ◇ ◈ ◊ ⬖ ⬗ | ■ □ ▪ ▫ ▣ ▤ ▥ ▦ | ⬟ ⬠ ⬡ ⬢ | ✦ ✧ ✶ ✳ ✴ ✺ ✹ ❖

;; lsp
(use-package lsp-mode
  :commands (lsp lsp-deferred))

;;magit
(rc/require 'magit)
(global-set-key (kbd "C-c g") 'magit)

;; misc
(global-set-key (kbd "C-c c") #'compile)
(global-set-key (kbd "M-<f11>") #'toggle-frame-fullscreen)
(rc/require 'markdown-mode)
(add-hook 'markdown-mode-hook 'markdown-mode)
