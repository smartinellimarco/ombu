; From Helix (MPL-2.0).

(defun (defun_header
  function_name: (_) @name)) @definition.function

((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.class
  (#any-of? @_define "defclass" "define-condition"))

((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.struct
  (#eq? @_define "defstruct"))

((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.constant
  (#any-of? @_define "defconstant" "defparameter" "defvar"))

((list_lit
  .
  (sym_lit) @_define
  .
  (_) @name) @definition.module
  (#eq? @_define "defpackage"))
