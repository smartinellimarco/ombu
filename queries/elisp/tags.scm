; From Helix (MPL-2.0).

;; defun/defsubst
(function_definition name: (symbol) @name) @definition.function

;; Treat macros as function definitions for the sake of TAGS.
(macro_definition name: (symbol) @name) @definition.function

(special_form
  [
    "defconst"
    "defvar"
  ]
  .
  (symbol) @name) @definition.constant

((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.constant
  (#eq? @_define "defcustom"))

((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.function
  (#any-of? @_define "cl-defun"
    "cl-defmacro" "cl-defgeneric" "cl-defmethod" "define-minor-mode" "define-derived-mode"))
