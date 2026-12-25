; (handler-case
;     a
;   (b))
((list_lit
  .
  [
    (package_lit)
    (sym_lit)
  ] @anchor
  .
  (_) @align)
  (#match? @anchor "^(cl:)?(destructuring-bind|handler-(bind|case)|multiple-value-bind|restart-(bind|case)|unwind-protect)\\s*$")
  (#offset! @anchor 0 3 0 3))

; (multiple-value-bind (a)
;     b
;   c)
((list_lit
  .
  [
    (package_lit)
    (sym_lit)
  ] @anchor
  .
  (_)
  .
  (_) @align)
  (#match? @anchor "^(cl:)?(destructuring-bind|multiple-value-bind|if-let\\*?)\\s*$")
  (#offset! @anchor 0 3 0 3))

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
    (package_lit)
    (sym_lit)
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
  [
    (package_lit)
    (sym_lit)
  ] @_head @anchor) @align
  (#match? @_head "^([a-z0-9./-]+::?)?(def[a-z-]+|([a-z0-9-]*-)?(with|without)-[a-z-]+|once-only|(if|when)-let\\*?|do[a-z-]*\\*?|let\\*?|macrolet|symbol-macrolet|flet|labels|lambda|progn|prog[12v]?\\*?|block|when|unless|[ec]?case|[ec]?typecase|catch|eval-when|handler-(case|bind)|restart-(case|bind)|unwind-protect|destructuring-bind|multiple-value-(bind|prog1)|tagbody|return-from|locally|ignore-errors|loop)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; (handler-case a
;   (error (b)
;     c))
((list_lit
  .
  [
    (package_lit)
    (sym_lit)
  ] @_head
  .
  (_)
  (list_lit
    .
    (_) @anchor) @align)
  (#match? @_head "^(cl:)?(handler|restart)-case\\s*$")
  (#offset! @anchor 0 1 0 1))

((list_lit
  .
  (kwd_lit) @anchor) @align
  (#eq? @anchor ":method")
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(vec_lit
  .
  (_) @anchor) @align

; (defun a (b)
;   body
((defun
  .
  (defun_header
    .
    (defun_keyword) @anchor)) @align
  (#offset! @anchor 0 1 0 1))

; (loop for a in b
;       do c)
((loop_macro
  "loop" @anchor
  .
  (_) @_first) @align
  (#same-line? @anchor @_first)
  (#offset! @anchor 0 5 0 5))

; (loop
;   (a))
((loop_macro
  "loop" @anchor
  .
  (_) @_first) @align
  (#not-same-line? @anchor @_first)
  (#offset! @anchor 0 1 0 1))

; What goes below a comment after what opens
((_
  "(" @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

(str_lit) @opaque

; What is left open
(ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "(" @opener
  .
  [
    (package_lit)
    (sym_lit)
  ] @_head
  .
  (_) @anchor) @align @extend
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  [
    (package_lit)
    (sym_lit)
  ] @_head @anchor) @align @extend
  (#match? @_head "^([a-z0-9./-]+::?)?(def[a-z-]+|([a-z0-9-]*-)?(with|without)-[a-z-]+|once-only|(if|when)-let\\*?|do[a-z-]*\\*?|let\\*?|macrolet|symbol-macrolet|flet|labels|lambda|progn|prog[12v]?\\*?|block|when|unless|[ec]?case|[ec]?typecase|catch|eval-when|handler-(case|bind)|restart-(case|bind)|unwind-protect|destructuring-bind|multiple-value-(bind|prog1)|tagbody|return-from|locally|ignore-errors|loop)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener @anchor
  .
  (defun_header)) @align @extend
  (#offset! @anchor 0 2 0 2))

((ERROR
  "(" @opener
  .
  [
    (package_lit)
    (sym_lit)
  ] @anchor .) @align @extend
  (#match? @anchor "^(cl:)?(destructuring-bind|handler-(bind|case)|multiple-value-bind|restart-(bind|case)|unwind-protect)\\s*$")
  (#offset! @anchor 0 3 0 3))

((ERROR
  "(" @opener
  .
  [
    (package_lit)
    (sym_lit)
  ] @anchor
  .
  (_) .) @align @extend
  (#match? @anchor "^(cl:)?(destructuring-bind|multiple-value-bind|if-let\\*?)\\s*$")
  (#offset! @anchor 0 3 0 3))

((ERROR
  "(" @opener
  .
  (kwd_lit) @anchor) @align @extend
  (#eq? @anchor ":method")
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener
  .
  "loop" @anchor
  .
  (_) @_first) @align @extend
  (#same-line? @anchor @_first)
  (#offset! @anchor 0 5 0 5))

((ERROR
  "(" @opener
  .
  "loop" @anchor
  .
  "for") @align @extend
  (#offset! @anchor 0 5 0 5))
