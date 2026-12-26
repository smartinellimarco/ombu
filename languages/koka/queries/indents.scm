; a( b,
;    c )
([
  (atom
    [
      "("
      "["
    ] @_open
    .
    (_
      .
      (_) @anchor) @align)
  (externtype
    "(" @_open
    .
    (parameters
      .
      (_) @anchor) @align)
  (funbody
    "(" @_open
    .
    (pparameters
      .
      (_) @anchor) @align)
  (opexpr
    [
      "("
      "["
    ] @_open
    .
    (arguments
      .
      (_) @anchor) @align)
]
  (#same-line? @_open @anchor))

[
  (atom)
  (block)
  (externdecl)
  (externimp)
  (funbody)
  (handlerexpr)
  (matchexpr)
] @indent

((opexpr
  [
    "("
    "["
    (block)
  ]) @indent)

; The braces the layout makes are where the line below them starts, so what opens is what is before them
[
  (eimport
    "extern" @anchor
    (externimpbody) @indent)
  (import
    (modulepath) @anchor
    (importbody) @indent)
  (typedecl
    (typeid) @anchor
    [
      (conparams)
      (typebody)
    ] @indent)
  (typedecl
    (varid) @anchor
    (opdecls) @indent)
  (_
    [
      "->"
      ":="
      "="
      "else"
      "in"
      "then"
    ] @anchor
    .
    (expr
      (block)) @indent @extend)
]

[
  (funbody
    (block))
  (funbody
    (bodyexpr
      (expr
        (block))))
  (handlerexpr)
  (matchexpr)
] @extend

; ( a
; , b )
[
  (atom
    [
      "("
      "["
    ] @anchor
    .
    (_
      "," @align))
  (opexpr
    [
      "("
      "["
    ] @anchor
    .
    (arguments
      "," @align))
]

; if a then b
; else c
(ifexpr) @align @anchor

; if a
;   then b
;   else c
((ifexpr
  "if" @_if
  "then" @_then) @align @anchor @indent.always
  (#not-same-line? @_if @_then))

[
  ")"
  "]"
] @outdent

; The ones the layout makes have no text
("}" @outdent
  (#not-eq? @outdent ""))

[
  (blockcomment)
  (string)
] @opaque

; What is left open
((_
  [
    "->"
    ":="
    "="
    "else"
    "in"
    "then"
  ] @indent @extend
  .
  (expr) @_nothing)
  (#eq? @_nothing ""))

(ERROR
  [
    "effect"
    "extern"
    "fun"
    "handle"
    "handler"
    "if"
    "match"
  ] @opener) @indent @extend

(typedecl
  [
    "struct"
    "type"
  ]
  [
    (typeid)
    (typeparams)
  ] .) @indent @extend

(ERROR
  [
    "->"
    ":="
    "="
    "else"
    "then"
  ] @indent @extend .)
