; inherits: _semicolon
; From nvim-treesitter (Apache-2.0).

[
  (assignment)
  (block)
  (decl_variable)
  (formal_parameters)
  (return)
  (statement_expression)
  (switch_case)
  (switch_default)
] @indent

(decl_field
  .
  [
    (field_modifier)
    type: (_)
  ]) @indent

; What comes after a case is still in it, until something leaves it
[
  (switch_case)
  (switch_default)
] @extend

(switch_body
  (_
    [
      (block)
      (break)
      (continue)
      (return)
    ] @extend.prevent-once .))

; Bodies without braces
((if
  consequence: (_) @_body
  !alternative) @indent
  (#not-kind-eq? @_body "block"))

((if
  consequence: (_) @indent
  alternative: (_)) @anchor
  (#not-kind-eq? @indent "block"))

((if
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "block" "if"))

((for
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((foreach
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

[
  (comment_block)
  (doc_block)
] @opaque

; Some are written in the first column and some with the code
[
  (preproc_define)
  (preproc_else)
  (preproc_endif)
  (preproc_ifdef)
  (preproc_ifndef)
  (preproc_include)
] @aside

; An #endif goes where its #ifdef is
[
  (preproc_ifdef)
  (preproc_ifndef)
  (preproc_else)
] @opener

[
  (preproc_else)
  (preproc_endif)
] @closer

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "if"
    "switch"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "else"
  ] @indent @extend)
