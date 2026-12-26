; (head
;  argument
((list_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; (head argument
;       argument
((list_lit
  open: _
  .
  [
    (sym_lit)
    (kwd_lit)
  ] @_head
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((list_lit
  open: _
  .
  (sym_lit) @_head @anchor) @align
  (#match? @_head "^(([a-zA-Z0-9.-]+/)?(def[a-z-]*|with-[^\\s/]*|(cond|if|when)(-[a-z]+|->>?)?|[a-z-]+-case|alt!!?|are|as->|async|binding|bound-fn|case|catch|comment|condp|delay|do|doseq|dosync|dotimes|doto|extend|extend-protocol|extend-type|fdef|finally|fn|for|future|go|go-loop|let|letfn|locking|loop|ns|proxy|reify|testing|thread|try|while))\\s*$"
)
  (#not-match? @_head "^([a-zA-Z0-9.-]+/)?(default|deflate|defer)\\s*$")
  (#offset! @anchor 0 1 0 1))

; (reify A
;   (b [c]
;     d))
((list_lit
  .
  (sym_lit) @_outer
  (list_lit
    open: _
    .
    (_) @anchor
    .
    (vec_lit)) @align)
  (#match? @_outer "^([a-zA-Z0-9.-]+/)?(defrecord|deftype|extend|extend-protocol|extend-type|proxy|reify|specify!?)$")
  (#offset! @anchor 0 1 0 1))

((list_lit
  .
  (sym_lit) @_outer
  .
  (vec_lit
    (list_lit
      open: _
      .
      (sym_lit) @anchor
      .
      (vec_lit)) @align))
  (#match? @_outer "^([a-zA-Z0-9.-]+/)?letfn$")
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
((map_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((set_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((vec_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((anon_fn_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((ns_map_lit
  open: _
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((read_cond_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

((splicing_read_cond_lit
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment"))

; What goes below a comment after what opens
((_
  [
    "("
    "["
    "{"
  ] @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

[
  (regex_lit)
  (str_lit)
] @opaque

; What is left open
((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment"))

((ERROR
  "(" @opener
  .
  [
    (sym_lit)
    (kwd_lit)
  ] @_head
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (sym_lit) @_head @anchor) @align @extend
  (#match? @_head "^(([a-zA-Z0-9.-]+/)?(def[a-z-]*|with-[^\\s/]*|(cond|if|when)(-[a-z]+|->>?)?|[a-z-]+-case|alt!!?|are|as->|async|binding|bound-fn|case|catch|comment|condp|delay|do|doseq|dosync|dotimes|doto|extend|extend-protocol|extend-type|fdef|finally|fn|for|future|go|go-loop|let|letfn|locking|loop|ns|proxy|reify|testing|thread|try|while))\\s*$"
)
  (#not-match? @_head "^([a-zA-Z0-9.-]+/)?(default|deflate|defer)\\s*$")
  (#offset! @anchor 0 1 0 1))

(ERROR
  [
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((ERROR
  "(" @_first
  .
  (sym_lit) @_outer
  .
  (_)* @_before
  .
  "(" @opener
  .
  (_) @anchor
  .
  (vec_lit)) @align @extend
  (#match? @_outer "^([a-zA-Z0-9.-]+/)?(defrecord|deftype|extend|extend-protocol|extend-type|proxy|reify|specify!?)$")
  (#offset! @anchor 0 1 0 1))

((ERROR
  (sym_lit) @_outer
  .
  "[" @_first
  .
  (_)* @_before
  .
  "(" @opener
  .
  (sym_lit) @anchor
  .
  (vec_lit)) @align @extend
  (#match? @_outer "^([a-zA-Z0-9.-]+/)?letfn$")
  (#offset! @anchor 0 1 0 1))
