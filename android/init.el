;;; init.el -*- lexical-binding: t; -*-

;; A terminal-first subset of Diego's desktop Doom configuration.
;; Keep Org, Org-roam, Magit, and programming tools; omit GUI-only modules.
(doom! :completion
       vertico

       :ui
       doom
       hl-todo
       modeline
       (popup +defaults)

       :editor
       file-templates
       fold
       snippets
       (whitespace +guess +trim)

       :emacs
       dired
       electric
       undo
       vc

       :term
       eshell
       shell

       :checkers
       syntax

       :tools
       lookup
       (lsp +eglot)
       magit

       :os
       tty

       :lang
       data
       emacs-lisp
       markdown
       (org +roam +habit)
       python
       sh

       :app
       calendar

       :config
       (default +bindings +smartparens))
