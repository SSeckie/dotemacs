(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
;; run M-x package-refresh-contents to fetch package lists


(server-start)

;; Write changes done in Easy Customization buffer to this file
(setq custom-file "~/.emacs.d/custom.el")
(load custom-file)

;; (use-package) This is only needed once, near the top of the file
(eval-when-compile
  (require 'use-package))

;; Add installed package/library directory to load path
(add-to-list 'load-path "~/.emacs.d/dldpackages")

(keymap-set (current-global-map) "<remap> <move-end-of-line>" nil)

;; ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ RICING ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■

(use-package doom-themes
  :ensure t
  :config
  ;;; Global settings (defaults)
  ;;(setq doom-themes-enable-bold t    ; if nil, bold is universally disabled
  ;;      doom-themes-enable-italic t) ; if nil, italics is universally disabled
  (load-theme 'doom-moonlight t)



  ;;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;;; Enable custom neotree theme (all-the-icons must be installed!)
  ;;(doom-themes-neotree-config)
  ;;; or for treemacs users
  ;;(setq doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  ;;(doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

;; Hide scroll, menu and tool bar.
(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)

;; Display line numbers
(global-display-line-numbers-mode)

;; Show matching parenthesis delay in seconds
(setq show-paren-delay 0)
(show-paren-mode 1)

;; hide emphasis markers (bold, italic...)
(setq org-hide-emphasis-markers t)


;; highlight line at cursor position
(global-hl-line-mode t)


;; Default font
;(set-frame-font "NanumGothicCoding" nil t)
;(set-frame-font "Sarasa Mono CL Semibold" nil t)
(set-frame-font "Sarasa Fixed Slab CL" nil t)
(set-face-attribute 'default nil :height 110)

;; Line Spacing
(setq-default line-spacing 4)


;; Word wrap
(global-visual-line-mode 1)


;; solaire-mode to darken some buffers
(use-package solaire-mode
  :ensure t
  :init
  (solaire-global-mode +1))
  

;; Transparent background/Transparency
 ;;(set-frame-parameter (selected-frame) 'alpha '(<active> . <inactive>))
 ;;(set-frame-parameter (selected-frame) 'alpha <both>)
 (set-frame-parameter (selected-frame) 'alpha '(97 . 97))
 (add-to-list 'default-frame-alist '(alpha . (97 . 97)))


; ■■■■■■■■■■■■■■■■■■■■■■■■ PACKAGE CONFIGURATIONS ■■■■■■■■■■■■■■■■■■■■■■


;; ■■■■■■■■ EVIL ■■■■■■■■■■

(use-package evil
  :ensure t
  :init
  ;; Disable C-i to jump forward to restore TAB functionality in Org mode.
  (setq evil-want-C-i-jump nil)
  ;; Enable evil in minibuffers.
  ;(setq evil-want-minibuffer t)

  ;; https://www.reddit.com/r/emacs/comments/1b8bsd4/problem_in_evilmode_using_in_visual_mode_goes_one/
  (setq evil-v$-excludes-newline t)

  (evil-mode 1)
  :config
  ;;(keymap-set visual-line-mode-map "<remap> <move-end-of-line>" nil)
  ;;(define-key global-map [remap move-end-of-line] nil)
  (evil-define-key '(normal visual) 'global "E" 'evil-end-of-line) ;; Was evil-forward-WORD-end
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-e") 'evil-end-of-line)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-a") 'evil-beginning-of-line)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "C-a") 'backward-sentence)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "C-e") 'forward-sentence)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "C-S-a") 'evil-paste-last-insertion)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "C-d") 'evil-scroll-line-down)
  ;; (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-a") 'evil-beginning-of-visual-line);; was backward-sentence
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-E") 'evil-forward-WORD-end)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-B") 'evil-backward-WORD-begin)
  ;; (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "M-A") 'backward-sentence)
  (evil-define-key '(normal visual insert replace operator motion) 'global (kbd "C-SPC") 'evil-force-normal-state) ;; Was set-mark-command
  ;;(evil-define-key '(normal visual) 'global (kbd "M-q") 'same-window-prefix) ;; was JUSTIFY-REGION 
  (global-set-key (kbd "M-q") 'same-window-prefix) ;; was JUSTIFY-REGION

;;(require 'evil)
;;(evil-mode 1)

)

;; ■■■■■■■■ ORG-MODE ■■■■■■■■■■

(use-package org
  :init
  (setq org-directory "~/org")
  (setq org-default-notes-file (concat org-directory "/notes.org"))
  (setq org-startup-indented t)
  
  :config
  ;; Org Keybindings
  (global-set-key (kbd "C-c l") 'org-store-link)
  (global-set-key (kbd "C-c a") 'org-agenda)
  (global-set-key (kbd "C-c C") 'org-capture)

  ;; Set priority values
  (setq org-highest-priority 0)
  (setq org-lowest-priority 9)
  (setq org-default-priority 5)

  ;; Org Image configurations
  (setq org-startup-with-inline-images t)
  (setq org-image-actual-width nil)

  ;; Day as agenda initial view.
  ;(setq org-agenda-span 'day)

  ;(add-to-list 'org-emphasis-alist
  ;'("*" (:foreground "red")))

  ;(require 'org-checklist)

  (setq org-startup-folded t)

  (setq org-todo-keywords
	'((sequence "TODO(t)" "DOING(D)" "DONE(d)")))
  )


;; ■■■■■■■■ ORG-ROAM ■■■■■■■■■■

(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory (file-truename "~/org"))
  (org-roam-completion-everywhere t)
  (org-roam-capture-templates
   '(("d" "default" plain "%?"
     :target (file+head "${slug}.org" "#+title: ${title}\n")
     :unnarrowed t)))
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n g" . org-roam-graph)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture)
         ;; Dailies
         ("C-c n j" . org-roam-dailies-capture-today)
	 :map org-mode-map
	 ("C-M-i" . completion-at-point))
  :config
  ;; If you're using a vertical completion framework, you might want a more informative completion interface
  (setq org-roam-node-display-template (concat "${title:*} " (propertize "${tags:10}" 'face 'org-tag)))
  (org-roam-db-autosync-mode)
  ;; If using org-roam-protocol
  ;; (require 'org-roam-protocol)
  )


;; ■■■■■■■■ VERTICO/ODERLESS ■■■■■■■■■■

;; Enable vertico
(use-package vertico
  :ensure t
  ;; :custom
  ;; (vertico-scroll-margin 0) ;; Different scroll margin
  ;; (vertico-count 20) ;; Show more candidates
  ;; (vertico-resize t) ;; Grow and shrink the Vertico minibuffer
  ;; (vertico-cycle t) ;; Enable cycling for `vertico-next/previous'
  :init
  (vertico-mode))

;; Persist history over Emacs restarts. Vertico sorts by history position.
(use-package savehist
  :init
  (savehist-mode))

;; A few more useful configurations...
(use-package emacs
  :custom
  ;; Support opening new minibuffers from inside existing minibuffers.
  ;;;(enable-recursive-minibuffers t)
  ;; Hide commands in M-x which do not work in the current mode.  Vertico
  ;; commands are hidden in normal buffers. This setting is useful beyond
  ;; Vertico.
  (read-extended-command-predicate #'command-completion-default-include-p)
  :init
  ;; Add prompt indicator to `completing-read-multiple'.
  ;; We display [CRM<separator>], e.g., [CRM,] if the separator is a comma.
  (defun crm-indicator (args)
    (cons (format "[CRM%s] %s"
                  (replace-regexp-in-string
                   "\\`\\[.*?]\\*\\|\\[.*?]\\*\\'" ""
                   crm-separator)
                  (car args))
          (cdr args)))
  (advice-add #'completing-read-multiple :filter-args #'crm-indicator)

  ;; Do not allow the cursor in the minibuffer prompt
  (setq minibuffer-prompt-properties
        '(read-only t cursor-intangible t face minibuffer-prompt))
  (add-hook 'minibuffer-setup-hook #'cursor-intangible-mode))


;; ;; Optionally use the `orderless' completion style.
 (use-package orderless
   :ensure t
   :custom
   ;; Configure a custom style dispatcher (see the Consult wiki)
   ;; (orderless-style-dispatchers '(+orderless-consult-dispatch orderless-affix-dispatch))
   ;; (orderless-component-separator #'orderless-escapable-split-on-space)
   (completion-styles '(orderless basic))
   (completion-category-defaults nil)
   (completion-category-overrides '((file (styles partial-completion)))))

;; ■■■■■■■■ MARGINALIA ■■■■■■■■■■
;; Enable rich annotations using the Marginalia package
(use-package marginalia
  :ensure t
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))

  ;; The :init section is always executed.
  :init

  ;; Marginalia must be activated in the :init section of use-package such that
  ;; the mode gets enabled right away. Note that this forces loading the
  ;; package.
  (marginalia-mode))

;; ■■■■■■■■ WHICH-KEY ■■■■■■■■■■

(use-package which-key
  :ensure t
  :init
  (which-key-mode))


;; ■■■■■■■■ ORG-DOWNLOAD ■■■■■■■■■■

(use-package org-download
  :ensure t
  :config
  ;; Drag-and-drop to `dired`
  (add-hook 'dired-mode-hook 'org-download-enable))

