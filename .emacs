;; options
(setq custom-file "~/.emacs.d/custom-file.el")
(set-language-environment "UTF-8")
(when (file-exists-p custom-file)
  (load-file custom-file))

(setq ring-bell-function 'ignore)
(setq inhibit-startup-message t)
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(repeat-mode 1)
(electric-pair-mode 1)
(setq-default abbrev-mode t)
;; (electric-pair-mode)
;; (setq display-line-numbers-type 't) ; 't 'relative
(setq show-trailing-whitespace t)
(windmove-default-keybindings)
(delete-selection-mode 1)
(setq auto-save-default nil)
(setq make-backup-files nil)
(setq c-basic-offset 4)
(setq use-short-answers t)
(setq-default truncate-lines t)

;; 仅让背景半透明，文字保持不透明
(set-frame-parameter nil 'alpha-background 85)
;; 同样加入默认列表，确保新 frame 生效
(add-to-list 'default-frame-alist '(alpha-background . 85))

(put 'upcase-region 'disabled nil)  ; C-x C-u
(put 'downcase-region 'disabled nil)  ; C-x C-l
(put 'narrow-to-region 'disabled nil) ; C-x n n

;; Meta key is CMD on macOS
(setq mac-option-modifier nil)
(setq mac-command-modifier 'meta)
(setq scroll-margin 2)
(setq compilation-scroll-output t)
(setq dired-listing-switches "-alh") ;; ls -lah
(setq ediff-window-setup-function #'ediff-setup-windows-plain)
(setq project-switch-commands 'project-dired)
(setq find-ls-option '("-exec ls -ldh {} +" . "-ldh")) ;; 解决 find-dired中文乱码问题
(setq-default fill-column 120)
(setq vc-handled-backends '(Git))



(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; (add-to-list 'default-frame-alist '(fullscreen . maximized))

(set-face-attribute 'default nil :height 160)

(defun my/set-font-victor()
  (interactive)
  (dolist (face '(default
		  fixed-pitch
                  fixed-pitch-serif
                  variable-pitch
                  tooltip
                  mode-line
                  mode-line-inactive
                  header-line
                  minibuffer-prompt))
    (set-face-attribute face nil
			:family "Victor Mono"))
  (set-fontset-font t 'han (font-spec :family "LXGW WenKai")))


(defun my/set-font-Iosveka()
  (interactive)
  (dolist (face '(default
		  fixed-pitch
                  fixed-pitch-serif
                  variable-pitch
                  tooltip
                  mode-line
                  mode-line-inactive
                  header-line
                  minibuffer-prompt))
    (set-face-attribute face nil
			:family "Iosevka Term"))
  (set-fontset-font t 'han (font-spec :family "LXGW WenKai")))

(defun my/set-font-monaspace-krypton()
  (interactive)
  (dolist (face '(default
		  fixed-pitch
                  fixed-pitch-serif
                  variable-pitch
                  tooltip
                  mode-line
                  mode-line-inactive
                  header-line
                  minibuffer-prompt))
    (set-face-attribute face nil
			:family "Monaspace Krypton Frozen"))
  (set-fontset-font t 'han (font-spec :family "LXGW WenKai")))

(defun my/set-font-maple()
  (interactive)
  (dolist (face '(default
		  fixed-pitch
                  fixed-pitch-serif
                  variable-pitch
                  tooltip
                  mode-line
                  mode-line-inactive
                  header-line
                  minibuffer-prompt))
    (set-face-attribute face nil
			:family "Maple Mono NL"))
  (set-fontset-font t 'han (font-spec :family "Maple Mono NL")))
(my/set-font-Iosveka)

;;;;;;;;;;;;;;;; whitespace-mode config ;;;;;;;;;;;;;;;;
(setq whitespace-line-column 120)
(setq whitespace-style
      '(face
	tabs
	;; spaces
	trailing
	;; lines
	lines-tail ;; highlight chars exceed whitespace-line-column
	;; space-before-tab
	;; indentation
	;; empty
	;; space-after-tab
	;; space-mark
	tab-mark
	;; missing-newline-at-eof
	))
(add-hook 'prog-mode-hook #'whitespace-mode)
;;;;;;;;;;;;;;;; whitespace-mode config end ;;;;;;;;;;;;;;;;

(global-set-key (kbd "M-/") #'hippie-expand)
(global-set-key (kbd "C-x C-b") 'ibuffer)
(global-set-key (kbd "C-x k") 'kill-current-buffer)
(global-set-key (kbd "C-x C-r") 'recentf)
(global-set-key (kbd "M-j") 'delete-indentation)
(global-set-key (kbd "C-c h") 'eldoc)
(global-set-key (kbd "M-s s") 'consult-line)
(global-set-key (kbd "M-s M-s") 'consult-ripgrep)
(global-set-key (kbd "M-g i") 'consult-imenu)
(global-set-key (kbd "S-C-<right>") 'enlarge-window-horizontally)
(global-set-key (kbd "S-C-<left>") 'shrink-window-horizontally)
(global-set-key (kbd "S-C-<down>") 'enlarge-window)
(global-set-key (kbd "S-C-<up>") 'shrink-window)
(global-set-key (kbd "C-c d") 'crux-duplicate-current-line-or-region)
(global-set-key (kbd "C-c c") 'compile)
(global-set-key (kbd "C-c a") 'org-agenda)
;; (global-set-key (kbd "C-<return>") 'execute-extended-command)

(with-eval-after-load 'prog-mode
  (keymap-set prog-mode-map "C-c C-r" #'eglot-rename)
  (keymap-set prog-mode-map "C-c C-a" #'eglot-code-actions)
  (keymap-set prog-mode-map "C-c C-f" #'eglot-format))

(global-eldoc-mode -1)

;; ================ org mode config ================
(setq org-directory "~/org")
(setq org-default-notes-file "~/org/inbox.org")

;; (setq org-todo-keywords
;;       '((sequence "TODO(t)" "DOING(d)" "|" "DONE(x)")))
(setq org-todo-keywords
      '((sequence "IDEA(i)" "TODO(t)" "NEXT(n)" "DOING(g)" "WAITING(w)" "REVIEW(r)" "|" "DONE(d)" "CANCELLED(c)")
        (sequence "SOMEDAY(s)" "|")))

(setq org-todo-keyword-faces
      '(("IDEA"   . (:foreground "#7f8c8d" :weight bold))
        ("TODO"   . (:foreground "#3498db" :weight bold))
        ("NEXT"   . (:foreground "#f39c12" :weight bold))
        ("DOING"    . (:foreground "#e74c3c" :weight bold))
        ("WAITING"   . (:foreground "#9b59b6" :weight bold))
        ("REVIEW" . (:foreground "#1abc9c" :weight bold))
        ("DONE"   . (:foreground "#2ecc71" :weight bold))
        ("CANCELLED"   . (:foreground "#95a5a6" :weight bold))))

(setq org-agenda-files
      '("~/org"))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c i") #'org-download-clipboard)
  (define-key org-mode-map (kbd "C-c r") #'org-download-rename-at-point)
  (setq org-fontify-whole-heading-line t)
  (dolist (face '((org-level-1 . 1.3)
		  (org-level-2 . 1.2)
		  (org-level-3 . 1.1)
		  (org-level-4 . 1.0)))
    (set-face-attribute (car face) nil :height (cdr face)))
  )

;; (add-hook 'org-mode-hook #'org-indent-mode)
(add-hook 'org-mode-hook #'visual-fill-column-mode)
(add-hook 'org-mode-hook (lambda () (org-bullets-mode 1)))

;; ================ org mode config end ================


(add-hook 'text-mode-hook #'visual-line-mode)
(add-hook 'org-mode-hook #'visual-line-mode)

;; packages

(setq package-archives
      '(("gnu"    . "https://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
        ("nongnu" . "https://mirrors.tuna.tsinghua.edu.cn/elpa/nongnu/")
        ("melpa"  . "https://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

(use-package sicp :ensure t)

(use-package crux
  :ensure t)

(use-package multiple-cursors
  :ensure t
  :config
  (global-set-key (kbd "C->") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this))

(use-package expand-region
  :ensure t
  :config
  (global-set-key (kbd "C-=") 'er/expand-region)
  (global-set-key (kbd "C--") 'er/contract-region))

(use-package magit
  :ensure t)

;; (use-package diff-hl :ensure t
;;   :hook ((prog-mode . diff-hl-mode)
;; 	 (dired-mode . diff-hl-dired-mode))
;;   :config (diff-hl-flydiff-mode 1))

(use-package vertico
  :ensure t
  :init
  (vertico-mode)
  (vertico-flat-mode 1))

(use-package orderless
  :ensure t
  :custom
  ;; (orderless-style-dispatchers '(+orderless-consult-dispatch orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil) ;; Disable defaults, use our settings
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

(use-package marginalia
  :ensure t
  :config
  (marginalia-mode))

(use-package embark
  :ensure t
  :config
  (global-set-key (kbd "C-.") 'embark-act))
(use-package embark-consult
  :ensure t)

(with-eval-after-load 'embark
  (define-key minibuffer-local-map (kbd "C-q") #'embark-export))

(use-package consult :ensure t)

(use-package eglot
  :ensure t
  :init
  (setq eglot-ignored-server-capabilities '(:inlayHintProvider))
  ;; (add-hook 'c-mode-hook 'eglot-ensure)
  (add-hook 'python-mode-hook 'eglot-ensure)
  (add-hook 'rust-mode-hook 'eglot-ensure)
  (add-hook 'zig-mode-hook 'eglot-ensure)
  :config
  (setq-default eglot-inlay-hints-mode 0)
  (setq eglot-autoshutdown t))

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(python-base-mode . ("pyright-langserver" "--stdio"))))
               ;; '(python-base-mode . ("ty" "server"))))

(add-hook 'eglot-managed-mode-hook
	  (lambda ()
	    (eldoc-mode -1)))

(use-package corfu
  :ensure t
  :init
  (global-corfu-mode)
  :config
  (setq corfu-auto t
	corfu-auto-delay 0.5
	)
  (corfu-popupinfo-mode)
  (setq corfu-popupinfo-delay 0.5))

(use-package yasnippet
  :ensure t
  :config
  (yas-global-mode 1))

(use-package yasnippet-snippets :ensure t)

(use-package markdown-mode
  :ensure t
  :custom
  (markdown-fontify-code-blocks-natively t)
  :config
  (set-face-attribute 'markdown-header-face-1 nil :height 1.8)
  (set-face-attribute 'markdown-header-face-2 nil :height 1.5)
  (set-face-attribute 'markdown-header-face-3 nil :height 1.2)
  (setq markdown-image-default-attributes '((width . "600") (height . "400")))
  (add-hook 'markdown-mode-hook #'markdown-display-inline-images))

(use-package org-download
  :ensure t
  ;; Drag-and-drop to `dired`
  :config
  (setq-default org-download-image-dir "./assets")
  (setq-default org-download-heading-lvl nil)
  (add-hook 'dired-mode-hook 'org-download-enable))

(use-package visual-fill-column :ensure t)
(use-package pyvenv :ensure t)
(use-package ggtags :ensure t)
(use-package rust-mode :ensure t)
(use-package zig-mode :ensure t)
(use-package cmake-mode :ensure t)
(use-package typescript-mode :ensure t)
(use-package yaml-mode :ensure t)
(use-package rg :ensure t)

;; (use-package vterm :ensure t
;;   :config
;;   (setq vterm-max-scrollback 40960))

(use-package ghostel :ensure t
  :config
  (setq ghostel-readonly-fast-exit nil))


;; emacs exec-path 和 PATH 统一读取shell环境的PATH
(use-package exec-path-from-shell :ensure t :config (exec-path-from-shell-initialize))

(use-package move-text
  :ensure t
  :config
  (move-text-default-bindings)

  ;; repeat-mode support
  (defvar-keymap move-text-repeat-map
    :repeat t
    "<up>" #'move-text-up
    "<down>" #'move-text-down)

  (put 'move-text-up 'repeat-map 'move-text-repeat-map)
  (put 'move-text-down 'repeat-map 'move-text-repeat-map))

(use-package ghostel :ensure t)
(use-package rg :ensure t)
(use-package fzf :ensure t)
(use-package fd-dired :ensure t)
(use-package ef-themes :ensure t)

(use-package elfeed
  :ensure t
  :bind ("C-x w" . elfeed)
  :config
  (setq elfeed-feeds
        '(("https://lwn.net/headlines/rss" linux)
	  ("https://blog.rust-lang.org/feed.xml" rust)
	  ("https://simonwillison.net/atom/everything/" simonwillison)
	  ("https://jvns.ca/atom.xml" Julia Evans)
	  ("https://www.ruanyifeng.com/blog/atom.xml" ruanyifeng))))


;; utils

(defun my/md-download-clipboard (image_name)
  "Capture the image from the clipboard and insert the resulting file."
  (interactive "Mimage_name: ")
  (let ((md-download-screenshot-method
         (cl-case system-type
           (gnu/linux
            (if (string= "wayland" (getenv "XDG_SESSION_TYPE"))
                (if (executable-find "wl-paste")
                    "wl-paste -t image/png > %s"
                  (user-error
                   "Please install the \"wl-paste\" program included in wl-clipboard"))
              (if (executable-find "xclip")
                  "xclip -selection clipboard -t image/png -o > %s"
                (user-error
                 "Please install the \"xclip\" program"))))
           ((windows-nt cygwin)
            (if (executable-find "convert")
                "convert clipboard: %s"
              (user-error
               "Please install the \"convert\" program included in ImageMagick")))
           ((darwin berkeley-unix)
            (if (executable-find "pngpaste")
                "pngpaste %s"
              (user-error
               "Please install the \"pngpaste\" program from Homebrew.")))))
	(md-download-dir (concat "./assets/" (file-name-base buffer-file-name)))
	(md-download-filename
	 (concat "./assets/" (file-name-base buffer-file-name) "/" image_name ".png")))
    (make-directory md-download-dir t)
    (shell-command-to-string
     (format md-download-screenshot-method md-download-filename))
    (insert (format "![](%s)" md-download-filename))
    (markdown-display-inline-images)))

(with-eval-after-load 'markdown-mode
  (define-key markdown-mode-map (kbd "C-c i") #'my/md-download-clipboard))

(setq-default visual-fill-column-center-text t)
(defun my/markdown-preview ()
  (interactive)
  (display-line-numbers-mode -1)
  (visual-fill-column-mode 1)
  (markdown-toggle-markup-hiding 1)
  (markdown-toggle-url-hiding 1))
(defun my/markdown-preview-off ()
  (interactive)
  (display-line-numbers-mode 1)
  (visual-fill-column-mode -1)
  (markdown-toggle-markup-hiding -1)
  (markdown-toggle-url-hiding -1))

(defun my/dired-copy-file-to-clipboard ()
  (interactive)
  (let* ((files (dired-get-marked-files))
         (uris (mapconcat
                (lambda (f)
                  (concat "file://" (expand-file-name f)))
                files
                "\n")))
    (with-temp-buffer
      (insert uris)
      (cond
       ((getenv "WAYLAND_DISPLAY")
        (call-process-region
         (point-min) (point-max)
         "wl-copy" nil nil nil
         "-t" "text/uri-list"))
       (t
        (call-process-region
         (point-min) (point-max)
         "xclip" nil nil nil
         "-selection" "clipboard"
         "-t" "text/uri-list"))))
    (message "Copied %d file(s)." (length files))))

(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "C-c C-w")
    #'my/dired-copy-file-to-clipboard))

(defun my-large-file-optimizations ()
  (when (> (buffer-size) (* 1024 100))
    (display-line-numbers-mode -1)
    (font-lock-mode -1)
    (flymake-mode -1)
    (whitespace-mode -1)))

(add-hook 'find-file-hook #'my-large-file-optimizations)


(defun my-readonly-directories()
  (when (or
	 (string-match-p "/usr/include/" (file-local-name buffer-file-name))
	 (string-match-p "/usr/local/include/" (file-local-name buffer-file-name))
	 (string-match-p "/site-packages" (file-local-name buffer-file-name))
	 (string-match-p "/etc" (file-local-name buffer-file-name))
	 )
    (read-only-mode 1)))

(add-hook 'find-file-hook #'my-readonly-directories)


(defun ssh-home()
  (interactive)
  (find-file "/ssh:shawn@local.shawnbreak.top#2222:"))

(load-file "~/.emacs.d/gruber-darker-theme.el")
(load-file "~/.emacs.d/custom-default-theme.el")
(load-theme 'gruber-darker t)

(load-file "~/.emacs.local.el")
