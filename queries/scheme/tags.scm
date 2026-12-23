; From Helix (MPL-2.0).

; function definitions
(list
  .
  (symbol) @_define
  .
  (list
    .
    [
      (symbol) @name
      ; for curried functions
      (list . (symbol) @name)
      (list . (list . [(symbol) (list)] @name))
    ])
  (#eq? @_define "define")) @definition.function

(list
  .
  (symbol) @_define
  .
  (symbol) @name
  (#eq? @_define "define")) @definition.constant

((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.macro
  (#eq? @_define "define-syntax"))

((list
  .
  (symbol) @_define
  .
  [
    (symbol) @name
    (list
      .
      (symbol) @name)
  ]) @definition.struct
  (#eq? @_define "define-record-type"))

((list
  .
  (symbol) @_define
  .
  (list) @name) @definition.module
  (#any-of? @_define "define-library" "library"))
