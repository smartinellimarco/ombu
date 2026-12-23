; (head
;  argument
(list_lit
  .
  (_) @anchor) @align

; (head argument
;       argument
((list_lit
  .
  [
    (sym_lit)
    (kwd_lit)
  ] @_head
  .
  (_) @anchor) @align
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((list_lit
  .
  (sym_lit) @_head @anchor) @align
  (#match? @_head "^((clojure.core/)?(def[a-z-]*|with-[a-z-]*|(cond|if|when)(-[a-z]+|->>?)?|alt!!?|are|as->|binding|bound-fn|case|catch|comment|condp|delay|do|doseq|dosync|dotimes|doto|extend|extend-protocol|extend-type|finally|fn|for|future|go|go-loop|let|letfn|locking|loop|ns|proxy|reify|testing|thread|try|while))\\s*$"
)
  (#not-match? @_head "^(default|deflate|defer)\\s*$")
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(map_lit
  .
  (_) @anchor) @align

(set_lit
  .
  (_) @anchor) @align

(vec_lit
  .
  (_) @anchor) @align

(anon_fn_lit
  .
  (_) @anchor) @align

(ns_map_lit
  .
  (_) @anchor) @align

(read_cond_lit
  .
  (_) @anchor) @align

(splicing_read_cond_lit
  .
  (_) @anchor) @align
