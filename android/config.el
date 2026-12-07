;;; config.el -*- lexical-binding: t; -*-

(setq user-full-name "diego"
      display-line-numbers-type 'relative
      doom-theme 'modus-vivendi)

;; Use ~/org on both desktop and phone. In Termux, ~/org can be a symlink to
;; the folder synchronized into Android shared storage. DOOM_ORG_DIR overrides it.
(setq org-directory
      (file-name-as-directory
       (expand-file-name (or (getenv "DOOM_ORG_DIR") "~/org"))))

(after! org
  (setq org-hide-emphasis-markers t
        org-attach-id-dir (expand-file-name ".attach/" org-directory))
  (add-to-list 'org-modules 'org-habit)
  (add-hook 'org-mode-hook #'org-appear-mode))
