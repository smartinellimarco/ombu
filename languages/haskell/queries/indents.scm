; What a declaration or an expression has goes one level in from the line where it starts
[
  (alternative)
  (apply)
  (bind)
  (case)
  (class)
  (conditional)
  (control)
  (data_family)
  (data_instance)
  (data_type)
  (default_signature)
  (deriving_instance)
  (do)
  (equation)
  (foreign_export)
  (foreign_import)
  (function
    match: (_))
  (gadt_constructor)
  (generator)
  (header)
  (import)
  (instance)
  (kind_signature)
  (lambda)
  (lambda_case)
  (lambda_cases)
  (let)
  (let_in)
  (multi_way_if)
  (newtype)
  (parens)
  (pattern_guard)
  (pattern_synonym)
  (proc)
  (projection)
  (rec)
  (signature)
  (top_splice)
  (type_family)
  (type_instance)
  (type_synonym)
  (children)
  (exports)
  (fields)
  (import_list)
  (list)
  (list_comprehension)
  (record)
  (tuple)
] @indent

((infix) @indent
  (#not-has-parent? @indent infix))

; a =
;   b
;   where
;     c
([
  (bind
    "where" @anchor
    (local_binds) @indent @extend)
  (function
    "where" @anchor
    (local_binds) @indent @extend)
  (alternative
    "where" @anchor
    (local_binds) @indent @extend)
]
  (#not-same-line? @anchor @indent))

; then
;   a
([
  (conditional
    "then" @anchor
    .
    then: (_) @indent @extend)
  (conditional
    "else" @anchor
    .
    else: (_) @indent @extend)
]
  (#not-same-line? @anchor @indent))

; do a
;    b
((do
  "do" @_open
  .
  (_) @anchor) @align
  (#same-line? @_open @anchor))

(local_binds
  .
  (_) @anchor) @align.always

; if | a = b
;    | c = d
(multi_way_if
  .
  "if"
  .
  (_) @anchor) @align

; | a =
;     b
((match
  "|"
  .
  (guards) @anchor
  [
    "->"
    "="
  ] @_sign
  .
  (_) @align @indent.always)
  (#not-same-line? @_sign @align))

; = A
;     { b :: C }
((data_type
  "data" @_data
  (data_constructors
    (data_constructor
      (record
        (constructor) @anchor
        (fields) @align @indent.always))))
  (#not-same-line? @_data @anchor))

; = -- | what it is
;   A
(data_type
  "=" @anchor
  .
  (haddock)
  .
  (data_constructors
    .
    (data_constructor) @indent))

(data_constructors
  "|" @anchor
  .
  (haddock)
  .
  (data_constructor) @indent)

; ( a,
;   b
; )
([
  (children
    "(" @anchor
    .
    (_) @_first)
  (exports
    "(" @anchor
    .
    (_) @_first)
  (fields
    "{" @anchor
    .
    (_) @_first)
  (import_list
    "(" @anchor
    .
    (_) @_first)
  (list
    "[" @anchor
    .
    (_) @_first)
  (list_comprehension
    "[" @anchor
    .
    (_) @_first)
  (record
    "{" @anchor
    .
    (_) @_first)
  (tuple
    "(" @anchor
    .
    (_) @_first)
] @align @indent.always
  (#same-line? @anchor @_first))

; [a,
;  b]
([
  (children
    "(" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (exports
    "(" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (fields
    "{" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (import_list
    "(" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (list
    "[" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (record
    "{" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
  (tuple
    "(" @_open
    .
    (_) @anchor
    ","
    .
    (_) @align)
]
  (#same-line? @_open @anchor))

[
  (children
    "," @outdent)
  (exports
    "," @outdent)
  (fields
    "," @outdent)
  (import_list
    "," @outdent)
  (list
    "," @outdent)
  (record
    "," @outdent)
  (tuple
    "," @outdent)
]

; ( \a ->
;     b
; )
((parens
  "(" @anchor
  .
  (_) @_first) @align @indent.always
  (#same-line? @anchor @_first)
  (#not-kind-eq? @_first "lambda" "lambda_case"))

((apply
  function: (_) @_function
  argument: (parens
    "(" @anchor
    .
    (_) @_first) @align @indent.always)
  (#not-same-line? @_function @anchor)
  (#same-line? @anchor @_first))

((parens
  "("
  .
  (_) @align @anchor)
  (#kind-eq? @anchor "apply" "infix"))

; [ a
;     b
; , c $
;     d
; ]
((_
  [
    "("
    ","
    "["
    "in"
    "{"
  ] @_open
  .
  (_) @align.always @anchor @indent)
  (#first-on-line? @_open)
  (#same-line? @_open @anchor)
  (#kind-eq? @anchor "apply" "case" "conditional" "field" "field_update" "infix" "lambda" "lambda_case" "signature"))

; [ do
;     a
; ]
((_
  [
    "("
    ","
    "["
    "in"
    "{"
  ] @_open
  .
  (do
    "do" @_do
    .
    (_) @_first) @align.always @anchor @indent)
  (#first-on-line? @_open)
  (#same-line? @_open @anchor)
  (#not-same-line? @_do @_first))

; ( a
;     b
; )
((parens
  "("
  .
  (apply
    function: (_) @_function
    argument: (_) @_argument) @align.always @anchor @indent) @_parens
  (#match? @_parens "^\\(\\s")
  (#not-same-line? @_function @_argument))

((apply
  function: (_) @_function
  argument: (parens
    "("
    .
    [
      (lambda)
      (lambda_case)
    ] @align @anchor @indent.always))
  (#not-same-line? @_function @anchor))

(header
  "where" @outdent)

(let_in
  "in" @outdent)

[
  ")"
  "]"
  "}"
] @outdent

; A line in the first column starts a declaration, so what closes `a = [` stays one level in
((declarations
  (bind
    (variable) @anchor
    (match
      (list
        "[" @_open
        .
        (_) @_first
        "]" @indent.always))))
  (#not-same-line? @_open @_first))

(cpp) @margin

[
  (comment)
  (haddock)
  (pragma)
  (quasiquote_body)
  (string)
] @opaque

; One more, below the last one
[
  (case
    (alternatives))
  (class
    (class_declarations))
  (data_type
    (gadt_constructors))
  (do)
  (instance
    (instance_declarations))
  (lambda_case)
  (lambda_cases)
  (type_family
    (equations))
] @extend

; f
;   a
((apply
  argument: (_) @_last) @extend
  (#first-on-line? @_last)
  (#not-has-parent? @extend "apply"))

; a
;   <$> b
((infix
  operator: (_) @_sign) @extend
  (#first-on-line? @_sign))

; let a = 1
;     b = 2
((let
  (local_binds
    .
    (_) @anchor
    (_) @_last .)) @align @extend
  (#not-same-line? @anchor @_last))

; What is left open
(ERROR
  (_) @_before
  .
  "->" @indent @extend)

(ERROR
  "let" @opener
  .
  (local_binds
    .
    (_) @anchor)) @align @extend

; a +
;   b
(ERROR
  [
    (constructor_operator)
    (operator)
  ] @indent @extend .)

; [ a +
;     b
; , c +
;     d
((ERROR
  [
    "("
    ","
    "["
    "{"
  ] @_open
  .
  [
    "\\"
    "case"
    (_)
  ] @anchor
  [
    "->"
    "::"
    "="
    "do"
    "of"
    (constructor_operator)
    (operator)
  ] @align.always @indent @extend .)
  (#first-on-line? @_open)
  (#next-to? @_open @anchor)
  (#same-line? @_open @align.always))

((ERROR
  [
    "("
    ","
    "["
    "{"
  ] @_open
  .
  (_) @align.always @anchor @extend .)
  (#first-on-line? @_open)
  (#one-line? @anchor)
  (#match? @anchor "(\\bdo|\\bof|->)\\s*$"))

((ERROR
  [
    "("
    ","
    "["
    "{"
  ] @_open
  "do" @align.always @anchor @extend .)
  (#first-on-line? @_open)
  (#next-to? @_open @anchor))

((ERROR
  [
    "("
    ","
    "["
    "{"
  ] @_open
  .
  (do
    "do" @anchor .) @align.always @indent @extend .)
  (#first-on-line? @_open))

; let a = b $
;       c
((local_binds
  .
  [
    (ERROR
      .
      (_) @anchor)
    (_) @anchor
  ]) @align.always @extend
  (#match? @align.always "(\\bdo|\\bof|->|[=$])\\s*$"))

; a +
;   b +
;   c
(_
  (_
    (match
      expression: (infix) @anchor))
  .
  (ERROR
    .
    [
      (constructor_operator)
      (operator)
    ] @indent @extend .))

(_
  (exp
    (infix) @anchor)
  .
  (ERROR
    .
    [
      (constructor_operator)
      (operator)
    ] @indent @extend .))

; a :: b ->
(_
  (signature) @anchor
  .
  (ERROR
    .
    "->" @indent @extend .))

[
  (bind
    "where" @indent @extend .)
  (case
    "of" @indent @extend .)
  (class
    "where" @indent @extend .)
  (data_type
    "where" @indent @extend .)
  (type_family
    "where" @indent @extend .)
  (function
    "where" @indent @extend .)
  (instance
    "where" @indent @extend .)
]

((match
  [
    "->"
    "="
  ] @indent @extend
  .
  (variable) @_nothing .)
  (#eq? @_nothing ""))

((match
  "|"
  .
  (guards) @anchor
  [
    "->"
    "="
  ] @align @indent.always @extend
  .
  (variable) @_nothing .)
  (#eq? @_nothing ""))

(ERROR
  [
    "::"
    "<-"
    "="
    "=>"
    "do"
    "else"
    "if"
    "of"
    "then"
    "where"
    "|"
  ] @indent @extend)

; data A = B
;   deriving C
((declarations
  (data_type) @extend)
  (#not-match? @extend "\\bderiving\\b"))

((declarations
  (newtype) @extend)
  (#not-match? @extend "\\bderiving\\b"))

(let
  "let" @extend .)

(ERROR
  "let" @indent @extend .)

(ERROR
  "if" @opener
  .
  (_) .) @indent @extend
