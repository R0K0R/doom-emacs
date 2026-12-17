;; -*- no-byte-compile: t; -*-
;;; app/noteworthy/packages.el

(package! websocket)
(package! dtrt-indent)
;; :pin required for nix-doom-emacs-unstraightened: neither package exists in
;; nixpkgs/emacs-overlay, so without a pin resolution fails outright (noteworthy
;; points at an unpublished private repo and can only ever resolve via :pin).
(package! typst-preview
  :recipe (:type git :host github :repo "havarddj/typst-preview.el")
  ;; havarddj's commit, NOT noteworthy.el's: a noteworthy bump edits the pin
  ;; below. Bumps that took the first :pin in this file twice broke evaluation
  ;; (a noteworthy.el hash here is a 404 at github.com/havarddj).
  :pin "f2903a1b98e13be7c927de835ae0d9159dd9fb9a")

(package! noteworthy
  ;; :files must be spelled out: straight's default directive copies only
  ;; Lisp and info files, which would leave the shipped snippets/ behind.
  :recipe (:type git :host github :repo "R0K0R/noteworthy.el"
           :files (:defaults "snippets"))
  :pin "b39301c15b7b2fcda930232fb9894d1c7f758ec2")

;; The emacs-collab stack (replaces the retired noteworthy-collab). Fetched
;; from GitHub and pinned, for the same reason as typst-preview and noteworthy
;; above: nix-doom-emacs-unstraightened refuses unpinned or local packages.
;; emacs-collab is the shared client (sync, layout, mirror); the three
;; *-workspace packages are its frontends. Each needs only its top-level .el
;; files, so test/ and the bridge-ref/conformance/docs trees stay out.
(package! emacs-collab
  :recipe (:host github :repo "R0K0R/emacs-collab.el" :files ("*.el"))
  :pin "5fbd0820c67dd66ae7e1c79947a1e798c714c836")

(package! syncworthy-workspace
  :recipe (:host github :repo "R0K0R/syncworthy-workspace" :files ("*.el"))
  :pin "bca257d5d89cc2c06014c9a86812143b4fe2eb95")

(package! noteworthy-workspace
  :recipe (:host github :repo "R0K0R/noteworthy-workspace" :files ("*.el"))
  :pin "b05cd90bc2c1b59b5825e0c776318a398fa9b6be")

(package! overleaf-workspace
  :recipe (:host github :repo "R0K0R/overleaf-workspace" :files ("*.el"))
  :pin "e199edd0627bf59a9f606de586b637a38b9d99b3")

(package! texlyre-workspace
  :recipe (:host github :repo "R0K0R/TeXlyre-workspace" :files ("*.el"))
  :pin "d9366ea3e64326079bc7cec58bdcda8307d307c4")

(package! treemacs-nerd-icons)

(package! pdf-view-restore)
