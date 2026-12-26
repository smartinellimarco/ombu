[
  (datbind)
  (datdesc)
  (definition_dec)
  (dependencies_dec)
  (fctapp_strexp)
  (fctbind)
  (fvalbind)
  (let_exp)
  (let_strexp)
  (list_exp)
  (list_pat)
  (local_dec)
  (local_strdec)
  (notation_dec)
  (paren_exp)
  (quote_dec)
  (record_exp)
  (record_pat)
  (record_ty)
  (sequence_exp)
  (sig_sigexp)
  (sigbind)
  (strbind)
  (struct_strexp)
  (theorem_dec)
  (tuple_exp)
  (tuple_pat)
  (typbind)
  (valdesc)
] @indent

(fmrule
  "=" @anchor
  body: (_) @indent)

(valbind
  "=" @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent)

; case a of
;   B => c
; | D => e
(case_exp
  "case" @anchor) @align @indent.always

; datatype a =
;     B
;   | C
((_
  "=" @_is
  .
  [
    (conbind)
    (condesc)
  ] @_first) @indent.always
  (#not-same-line? @_is @_first))

((_
  [
    (conbind)
    (condesc)
  ] @_nothing) @indent.always
  (#eq? @_nothing ""))

; datatype a = B
;            | C
((_
  "=" @anchor
  .
  [
    (conbind)
    (condesc)
  ] @_first) @align
  (#same-line? @anchor @_first)
  (#not-eq? @_first ""))

; | A =>
;     b
((mrule
  .
  (_) @anchor
  "=>"
  .
  (_) @_body) @align @indent.always
  (#not-has-parent? @align fn_exp)
  (#not-same-line? @anchor @_body))

(fn_exp
  (mrule
    "=>" @anchor
    .
    [
      (block_comment)
      (line_comment)
    ]*
    .
    (_) @indent))

; if a
; then b
; else c
((cond_exp) @align @anchor
  (#not-has-parent? @align cond_exp))

(cond_exp
  "then"
  .
  (cond_exp) @align @anchor)

((cond_exp
  [
    "then"
    "else"
  ] @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent)
  (#not-kind-eq? @indent cond_exp))

; f (a,
;    b)
([
  (list_exp
    .
    "["
    .
    (_) @anchor)
  (list_pat
    .
    "["
    .
    (_) @anchor)
  (paren_exp
    .
    "("
    .
    (_) @anchor)
  (record_exp
    .
    "{"
    .
    (_) @anchor)
  (record_pat
    .
    "{"
    .
    (_) @anchor)
  (record_ty
    .
    "{"
    .
    (_) @anchor)
  (sequence_exp
    .
    "("
    .
    (_) @anchor)
  (tuple_exp
    .
    "("
    .
    (_) @anchor)
  (tuple_pat
    .
    "("
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

((fctapp_strexp
  "(" @_open
  .
  (_) @anchor) @align
  (#same-line? @_open @anchor))

; let val a = b
;     val c = d
; in
((let_exp
  "let" @anchor
  .
  (decs) @_first) @align @indent.always
  (#same-line? @anchor @_first))

[
  (abstype_dec)
  (conj_exp)
  (datatype_dec)
  (datatype_spec)
  (decs)
  (disj_exp)
  (exception_dec)
  (exception_spec)
  (fun_dec)
  (structure_spec)
  (type_dec)
  (type_spec)
  (val_dec)
  (val_spec)
] @align @anchor

[
  ")"
  "End"
  "Proof"
  "QED"
  "Termination"
  "]"
  "end"
  "in"
  "}"
] @outdent

; The names of what is after each `|` are in one column
((case_exp
  "of"
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (mrule) @anchor
  "|" @align)
  (#offset! @anchor 0 -2 0 -2))

((_
  "=" @_is
  .
  [
    (conbind)
    (condesc)
  ] @anchor
  "|" @align)
  (#not-same-line? @_is @anchor)
  (#offset! @anchor 0 -2 0 -2))

; What is left open
(ERROR
  [
    "let"
    "local"
    "sig"
    "struct"
  ] @opener) @indent @extend

(ERROR
  [
    "="
    "=>"
    "andalso"
    "do"
    "else"
    "orelse"
    "then"
  ] @indent @extend)

; a andalso
; b andalso
((ERROR
  [
    (app_exp)
    (paren_exp)
    (vid_exp)
  ] @anchor
  [
    "andalso"
    "orelse"
  ] @align @extend)
  (#first-on-line? @anchor)
  (#same-line? @anchor @align))

(ERROR
  [
    (conj_exp)
    (disj_exp)
  ] @anchor
  .
  [
    "andalso"
    "orelse"
  ] @align @extend)

; if a andalso
;    b
((ERROR
  [
    "("
    "if"
    "while"
  ] @_before
  .
  (_) @anchor
  [
    "andalso"
    "orelse"
  ] @align @extend)
  (#same-line? @anchor @align))

;   then a
;   else b
((_
  "then" @anchor
  (_) @align @extend .)
  (#first-on-line? @anchor)
  (#same-line? @anchor @align))

; val a : b ->
(ERROR
  ":" @opener
  "->" .) @indent @extend

; a +
((app_exp
  (vid_exp) @_sign .) @extend
  (#match? @_sign "^[-!%&$#+/:<=>?@\\\\~`^|*]+$"))

(ERROR
  [
    "of"
    "|"
  ] @_before
  .
  (_) @anchor
  .
  "=>" @align @indent.always @extend .)

; The body of an `=>` is still to come
((mrule
  .
  (_) @anchor
  "=>" @extend
  .
  (_) @_nothing) @align @indent.always
  (#eq? @_nothing "")
  (#not-has-parent? @align fn_exp))

(ERROR
  ":" @indent @extend .)

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

(ERROR
  "let" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

(ERROR
  "Theorem"
  ":" @indent @extend)

; case a of
;   B => c
(ERROR
  "case" @opener @anchor
  "of" .) @align @indent.always @extend

(dependencies_dec
  [
    "Ancestors"
    "Libs"
  ] @extend .)

((ERROR
  "datatype" @_before
  .
  (tycon)
  .
  "=" @indent.always @extend .))

; let
;   a
; in
;   b
(ERROR
  "let" @opener @anchor
  "in") @align @indent.always @extend

[
  (block_comment)
  (quotation_exp)
  (quoted_text)
  (string_scon)
] @opaque

; A clause that leaves something out has another one below
; fun f [] = a
;   | f b = c
((fvalbind
  .
  (fmrule
    (_) @_pattern
    "=") .) @extend
  (#match? @_pattern "\\[\\]|::|\\([A-Z][\\w.]*\\s|\"|\\b(NONE|SOME|false|nil|true)\\b|(^|[(, ])~?[0-9]"))

; val a = if b then c
;         else d
(cond_exp
  "then"
  .
  (_) .) @extend

; case a
;   of b => c
(ERROR
  "case" @anchor
  .
  (_) @align.always @indent.always @extend .)

; datatype a
;   = B
(ERROR
  [
    "datatype"
    "exception"
    "type"
  ] @opener
  .
  (_) .) @indent @extend
