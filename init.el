
;; set default font
(set-face-attribute 'default nil :font "Consolas" :height 120)
(set-face-attribute 'variable-pitch nil :font "Helvetica" :height 120)

;; org mode
(setq org-hide-emphasis-markers t)
(setq org-support-shift-select t)

;;;###autoload
(defun unannoy-fonts ()
  (interactive)
  (mapc (lambda (face)
          (set-face-attribute face nil :weight 'normal))
        (face-list)))

(defvar after-load-theme-hook nil)

(defadvice load-theme (after run-after-load-theme-hook activate)
  (run-hooks 'after-load-theme-hook))

;; turn off bold fonts
(add-hook 'emacs-startup-hook #'unannoy-fonts)
(add-hook 'after-load-theme-hook #'unannoy-fonts)

;; default theme
(load-theme 'modus-operandi t)

;; turn on delete selection mode
(delete-selection-mode 1)

;; make emacs use the correct programs for commands
(setq find-program "\"C:/Program Files/Git/usr/bin/find.exe\"")
(setq grep-program "\"C:/Program Files/Git/usr/bin/grep.exe\"")
(setq diff-program "\"C:/Program Files/Git/usr/bin/diff.exe\"")
(setq ls-program   "\"C:/Program Files/Git/usr/bin/ls.exe\"")

(setq ediff-diff-program diff-program)
(setq ediff-patch-program "\"C:/Program Files/Git/usr/bin/patch.exe\"")
(setq grep-use-null-device nil) ;; avoids "NUL" device issues on Windows
(setq insert-directory-program ls-program)
(setq ls-lisp-use-insert-directory-program t)

;; turn off annoying ass bell sound
(setq ring-bell-function 'ignore)
(setq visible-bell t)

;; line highlight
(global-hl-line-mode 1)

;; turn off line numbers
(global-display-line-numbers-mode -1)

;; turn on number highlighting
(add-hook 'prog-mode-hook 'highlight-numbers-mode)

;; use string colour as number colour
(with-eval-after-load 'highlight-numbers
  (set-face-attribute 'highlight-numbers-number nil
		      :inherit 'font-lock-string-face))

;; turn off menu bar, tool bar and scroll bar
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; information about me
(setq user-full-name "Krystof Przeczek"
      user-mail-address "kprzeczek4@gmail.com")

;; set tab size and enforce tab usage
(setq-default tab-width 8)
(setq c-basic-offset 8)
(setq-default indent-tabs-mode t)

;; using c mode
(require 'cc-mode)

;; use proper indentation
;(setq c-offsets-alist '((brace-list-open . 0) ; fix enum indent #0
;			(brace-list-intro . +) ; fix enum indent #1
;			(brace-list-close . 0) ; fix struct initializer indent
;			(case-label . -)))     ; fix switch-case and label indent

(defun my-c-mode-hook ()
  (c-set-offset 'case-label 0))

;(c-set-offset 'case-label 0)
;(c-set-offset 'statement-case-intro 0)
;(c-set-offset 'statement-case-open 0)))

(add-hook 'c-mode-hook 'my-c-mode-hook)

;; align labels correctly
(add-hook 'c-mode-hook
          (lambda ()
            (setq c-label-minimum-indentation 0)
            (c-set-offset 'label 0)))

;; make slang files use C++ formatting
(add-to-list 'auto-mode-alist '("\\.slang\\'" . c++-mode))

;; add some custom functions
(defun rename-current-buffer-file ()
  "Renames current buffer and file it is visiting."
  (interactive)
  (let* ((name (buffer-name))
         (filename (buffer-file-name))
         (basename (file-name-nondirectory filename)))
    (if (not (and filename (file-exists-p filename)))
        (error "Buffer '%s' is not visiting a file." name)
      (let ((new-name (read-file-name "New name: " (file-name-directory filename) basename nil basename)))
        (if (get-buffer new-name)
            (error "A buffer named '%s' already exists." new-name)
          (rename-file filename new-name 1)
          (rename-buffer new-name)
          (set-visited-file-name new-name)
          (set-buffer-modified-p nil)
          (message "File '%s' renamed to '%s'."
                   name (file-name-nondirectory new-name)))))))

;; force block cursor
(setq-default cursor-type 'box)
(setq cursor-type 'box)

;; packages
(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
	("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

(use-package highlight-numbers :ensure t)

(use-package haskell-mode :ensure t)

(use-package ligature
  :config
  (ligature-set-ligatures 't '("www"))
  (ligature-set-ligatures 'eww-mode '("ff" "fi" "ffi"))
  (ligature-set-ligatures 'prog-mode '("www" "**" "***" "**/" "*>" "*/" "\\\\" "\\\\\\" "{-" "::"
                                       ":::" ":=" "!!" "!=" "!==" "-}" "----" "-->" "->" "->>"
                                       "-<" "-<<" "-~" "#{" "#[" "##" "###" "####" "#(" "#?" "#_"
                                       "#_(" ".-" ".=" ".." "..<" "..." "?=" "??" ";;" "/*" "/**"
                                       "/=" "/==" "/>" "//" "///" "&&" "||" "||=" "|=" "|>" "^=" "$>"
                                       "++" "+++" "+>" "=:=" "==" "===" "==>" "=>" "=>>" "<="
                                       "=<<" "=/=" ">-" ">=" ">=>" ">>" ">>-" ">>=" ">>>" "<*"
                                       "<*>" "<|" "<|>" "<$" "<$>" "<!--" "<-" "<--" "<->" "<+"
                                       "<+>" "<=" "<==" "<=>" "<=<" "<>" "<<" "<<-" "<<=" "<<<"
                                       "<~" "<~~" "</" "</>" "~@" "~-" "~>" "~~" "~~>" "%%"))
  (global-ligature-mode t))

(use-package solarized-theme :ensure t)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("0250292c4ab731d115aee6f1c175e068fdd02affc6b8a6a42df440d01d866b85"
     "00445e6f15d31e9afaa23ed0d765850e9cd5e929be5e8e63b114a3346236c44c"
     "51ec7bfa54adf5fff5d466248ea6431097f5a18224788d0bd7eb1257a4f7b773"
     "830877f4aab227556548dc0a28bf395d0abe0e3a0ab95455731c9ea5ab5fe4e1"
     "2b0fcc7cc9be4c09ec5c75405260a85e41691abb1ee28d29fcd5521e4fca575b"
     "57a29645c35ae5ce1660d5987d3da5869b048477a7801ce7ab57bfb25ce12d3e"
     "833ddce3314a4e28411edf3c6efde468f6f2616fc31e17a62587d6a9255f4633"
     "7fea145741b3ca719ae45e6533ad1f49b2a43bf199d9afaee5b6135fd9e6f9b8"
     default))
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
