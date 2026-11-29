;; lenkesamler
;;
;; SPDX-License-Identifier: MIT
;; Copyright © Josep Bigorra <jjbigorra@gmail.com>

(use-modules (guix packages)
             (gnu)
             (gnu packages)
             (guix utils)
             (guix git-download)
             (guix download)
             (gnu packages guile)
             (gnu packages nss)
             (gnu packages tls)
             (gnu packages admin)
             (gnu packages web)
             (gnu packages gnupg)
             (gnu packages guile-xyz)
             (gnu packages pkg-config)
             (guix build-system guile)
             (gnu packages linux)
             (gnu packages compression)
             (gnu packages texinfo)
             (gnu packages rust-apps)
             (gnu packages autotools)
             (gnu packages build-tools)
             ((guix licenses)
              #:prefix license:))

;; The framework the test suite is written in.  It is defined here rather than
;; taken from the pinned channel so that a run of the suite is judged by the
;; framework this project names, in one place, wherever it runs.
(define-public guile-veritas
  (package
    (name "guile-veritas")
    (version "1.6.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/jjba23/veritas.git")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1lb80y2dks68a2jlr5xix9m8pyqnzwiqiaynbl05p463xxhzs0v7"))))
    (build-system guile-build-system)
    (arguments
     (list
      #:source-directory "src"))
    (native-inputs (list guile-3.0))
    (propagated-inputs (list guile-fibers guile-json-4))
    (home-page "https://github.com/jjba23/veritas")
    (synopsis "Testing framework for Guile")
    (description
     "Veritas is a testing framework for Guile with an embedded domain-specific
language to define test suites.  Emphasis is placed on legible, maintainable
tests.  Veritas shuffles tests and runs them concurrently by default.")
    (license license:lgpl3+)))

(packages->manifest (list ;; `maak.scm' reaches for APIs the current release has,
                          ;; and the `maak' binding Guix carries is older, so the
                          ;; name is resolved against the pinned channels.
                          (specification->package "maak")
                          guile-3.0-latest
                          guile-json-4
                          guile-veritas
                          watchexec
                          (specification->package "texinfo")
                          ;; The API documentation generator.  It is defined
                          ;; by the jointhefreeworld channel `channels.scm'
                          ;; pins, so it is resolved by name against the
                          ;; channels rather than imported from a module.
                          (specification->package "guile-dokgen")
                          guile-ares-rs
                          ;; A check of a bookmarks file asks https addresses, and
                          ;; Guile's web client asks GnuTLS to do it: the bindings
                          ;; are loaded at run time, so the shell a check runs in
                          ;; has to hold them.
                          gnutls
                          guile-gnutls))
