;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets.
(setq user-full-name "Tasnim Alam"
      user-mail-address "tasnimalamcse@gmail.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom. Here
;; are the three important ones:
;;
;; + `doom-font'
;; + `doom-variable-pitch-font'
;; + `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;;
;; They all accept either a font-spec, font string ("Input Mono-12"), or xlfd
;; font string. You generally only need these two:
(setq doom-font (font-spec :family "Fira Code" :size 20))
;; (set-fontset-font "fontset-default" 'bengali (font-spec :family "Kalpurush" :size 18))

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)
;; (setq doom-theme 'doom-one-light)
;; (setq doom-theme 'doom-gruvbox)
;; (setq doom-theme 'catppuccin)

(setq doom-themes-treemacs-theme "doom-colors") ; use the colorful treemacs theme
(doom-themes-treemacs-config)


;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/Documents/org/")

;; Org capture templates: everything goes into ~/Documents/org/todo.org
(after! org
  (setq org-reverse-note-order nil)
  ;; org-babel python execution
  (org-babel-do-load-languages 'org-babel-load-languages '((python . t)))
  (setq org-babel-python-command "python3")
  (setq org-confirm-babel-evaluate nil) ; don't prompt before running src blocks
  (setq org-capture-templates
        '(("t" "Task" entry (file "~/Documents/org/todo.org")
           "* TODO %?\n  %U\n  %a"
           :prepend nil)
          ("n" "Note" entry (file "~/Documents/org/todo.org")
           "* %?\n  %U"
           :prepend nil))))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)
(add-to-list 'default-frame-alist '(inhibit-double-buffering . t))



;; Here are some additional functions/macros that could help you configure Doom:
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c g k').
;; This will open documentation for it, including demos of how they are used.
;;
;; You can also try 'gd' (or 'C-c g d') to jump to their definition and see how
;; they are implemented.

;; Open in home directory
(setq default-directory "~/")
;; (setq blink-cursor-mode 0)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(initial-frame-alist '((fullscreen . maximized)))
 '(package-selected-packages '(slack alert tide)))
(setq-default evil-escape-key-sequence "kj")
(setq avy-all-windows t)

;;Org mode keybindings
;; (after! org
;; (map! :map org-mode-map
;;       :n 'M-j' #'org-metadown
;;       :n 'M-k' #'org-metaup))

;; aligns annotation to the right hand side
;; (setq company-tooltip-align-annotations t)

;; tabnine config
;; (setq +lsp-company-backend '(company-lsp :with company-tabnine :separate))
;; (after! company
;;   (setq company-idle-delay 0
;;         company-show-numbers t))

;; Easymotion config
(map! :leader "a" #'evil-avy-goto-char-timer)

;;Company config
(after! company
  (setq company-minimum-prefix-length 2)
  (setq company-idle-delay 0)                         ; decrease delay before autocompletion popup shows
  (setq company-echo-delay 0)                          ; remove annoying blinking
  (setq company-begin-commands '(self-insert-command)) ; start autocompletion only after typing
  (setq company-tooltip-align-annotations t)
  (global-company-mode t))

;; Typescript config
;; (setq typescript-indent-level 2)

;; Config rust developement
(setq rustic-lsp-server 'rust-analyzer)

;; (setq-default flycheck-disabled-checkers '(css-stylelint))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(setq evil-ex-search-case 'sensitive)

;; Use fish as default shell
;; (setq-default vterm-shell (executable-find "fish"))
;; (setq-default explicit-shell-file-name (executable-find "fish"))
(setq shell-file-name (executable-find "bash"))
(setq-default vterm-shell "/usr/bin/fish")
(setq-default explicit-shell-file-name "/usr/bin/fish")


(after! markdown-mode
  (setq markdown-fontify-code-blocks-natively t)
  (add-to-list 'markdown-code-lang-modes '("mermaid" . mermaid-mode)))

;; Org mode table toggle
(defun +org-table-toggle-row ()
  (interactive)
  (save-excursion
    (org-table-goto-column 1)
    (let ((v (string-trim (org-table-get nil 1))))
      (org-table-blank-field)
      (insert (if (equal v "1") "0" "1"))))
  (org-table-align)
  (org-table-recalculate t))

(map! :after org :map org-mode-map
      :localleader "b t" #'+org-table-toggle-row)

(after! org
  (add-hook 'org-mode-hook
            (lambda ()
              (add-hook 'before-save-hook #'org-table-recalculate-buffer-tables nil t))))

(after! org
  (when (fboundp 'tsx-ts-mode)
    (add-to-list 'org-src-lang-modes '("typescript" . tsx-ts))
    (add-to-list 'org-src-lang-modes '("tsx" . tsx-ts))))

(after! org
  (setq ob-mermaid-cli-path (executable-find "mmdc")))

(setq org-roam-directory (file-truename "~/Documents/org/roam"))

(use-package! websocket
  :after org-roam)

(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start t))

;; fnm's per-shell PATH entries (/run/user/*/fnm_multishells/*) die with the
;; shell, so point Emacs at the stable default-version bin for prettier & co.
(let ((fnm-bin (expand-file-name "~/.local/share/fnm/aliases/default/bin")))
  (add-to-list 'exec-path fnm-bin)
  (setenv "PATH" (concat fnm-bin path-separator (getenv "PATH"))))

(after! org
  (setq org-startup-folded 'overview))

(after! undo-fu
  (setq undo-limit 400000           ; 400kb (Doom default)
        undo-strong-limit 3000000   ; 3mb
        undo-outer-limit 48000000)) ; 48mb; was 8mb, below Emacs' own 24mb default

;; evil-snipe's obsolete `evil-snipe-mode-map' alias makes the *global* modes
;; own its keymaps, bypassing `evil-snipe-disabled-modes' (e.g. `s' in magit).
(after! evil-snipe
  (dolist (mode '(evil-snipe-mode evil-snipe-override-mode))
    (setq minor-mode-map-alist (assq-delete-all mode minor-mode-map-alist))))
