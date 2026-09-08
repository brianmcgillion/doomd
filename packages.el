;; -*- no-byte-compile: t; -*-
;;; $DOOMDIR/packages.el

;; To install a package with Doom you must declare them here, run 'doom sync' on
;; the command line, then restart Emacs for the changes to take effect.
;; Alternatively, use M-x doom/reload.
;;
;; WARNING: Disabling core packages listed in ~/.emacs.d/core/packages.el may
;; have nasty side-effects and is not recommended.


;; All of Doom's packages are pinned to a specific commit, and updated from
;; release to release. To un-pin all packages and live on the edge, do:
;;(unpin! t)

;; ...but to unpin a single package:
;;(unpin! pinned-package)
;; Use it to unpin multiple packages
;;(unpin! pinned-package another-pinned-package)


;; To install SOME-PACKAGE from MELPA, ELPA or emacsmirror:
;;(package! some-package)

;; To install a package directly from a particular repo, you'll need to specify
;; a `:recipe'. You'll find documentation on what `:recipe' accepts here:
;; https://github.com/raxod502/straight.el#the-recipe-format
;;(package! another-package
;;  :recipe (:host github :repo "username/repo"))

;; If the package you are trying to install does not contain a PACKAGENAME.el
;; file, or is located in a subdirectory of the repo, you'll need to specify
;; `:files' in the `:recipe':
;;(package! this-package
;;  :recipe (:host github :repo "username/repo"
;;           :files ("some-file.el" "src/lisp/*.el")))

;; If you'd like to disable a package included with Doom, for whatever reason,
;; you can do so here with the `:disable' property:
;;(package! builtin-package :disable t)

;; You can override the recipe of a built in package without having to specify
;; all the properties for `:recipe'. These will inherit the rest of its recipe
;; from Doom or MELPA/ELPA/Emacsmirror:
;;(package! builtin-package :recipe (:nonrecursive t))
;;(package! builtin-package-2 :recipe (:repo "myfork/package"))

;; Specify a `:branch' to install a package from a particular branch or tag.
;; This is required for some packages whose default branch isn't 'master' (which
;; our package manager can't deal with; see raxod502/straight.el#279)
;;(package! builtin-package :recipe (:branch "develop"))

;; For RSS and Atom feeds
(package! elfeed-score)

;; a modern agenda and styled capture
(package! org-super-agenda)

(package! inheritenv)

;; Add style to org-capture-templattes. similar to org-custom-agenda
;; (package! doct
;;   :recipe (:host github :repo "progfolio/doct"))

;; roam and related packages
(unpin! org-roam)
;; (websocket comes in transitively as an org-roam-ui dependency)
(package! org-roam-ui :recipe (:host github :repo "org-roam/org-roam-ui" :files ("*.el" "out")))

(package! org-mem)

;; roam and org related packages for literature
(package! biblio)
(package! org-ref)

;; General helper packages
;; (package! super-save)  ; Commented out - not in use
(package! crux)
;; Download repos from git forges into local dirs under a main repo structure
(package! my-repo-pins)

(package! license-snippets)

;; Copilot - inline completions
(package! copilot
  :recipe (:host github :repo "copilot-emacs/copilot.el" :files ("*.el")))

;; Claude Agent via ACP. All three are on MELPA and pure elisp, so straight
;; builds them and Doom loads their autoloads. Previously supplied by Nix
;; (dotfiles emacs.nix), where the autoloads were never activated because Doom
;; sets `package-enable-at-startup' to nil -- the commands simply never existed.
;; The claude-agent-acp/claude binaries stay in Nix; only the elisp moved here.
;; agent-shell depends on both, but declare them so `doom sync' pins all three.
(package! shell-maker)
(package! acp)
(package! agent-shell)

;; yuck-mode: syntax for ElKowar's Wacky Widgets config (~/.config/eww/eww.yuck)
;; -- eww the widget system, not the Emacs browser
(package! yuck-mode)

;; just file mode
(package! justl :recipe (:host github :repo "psibi/justl.el"))
(package! just-mode)

(unpin! nix-ts-mode)
;; (package! nix-ts-mode
;;   :recipe (:type local
;;            :local-repo "/home/brian/projects/code/github.com/nix-community/nix-ts-mode"
;;            :files ("*.el" "lisp/*.el")))

;; Unified org-roam search with consult
(package! consult-org-roam)

;; Pixel-width table alignment for org: keeps tables visually aligned when
;; `org-hide-emphasis-markers' shortens cells on screen, without touching the
;; buffer text.
(package! valign)

;; Assembly language support
(package! nasm-mode)
(package! x86-lookup)
