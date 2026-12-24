; (head
;  argument
(list_lit
  .
  (_) @anchor) @align

; (head argument
;       argument
((list_lit
  .
  (sym_lit) @_head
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
  (#match? @_head "^(def[a-z-]+|with-[a-z-]+|do[a-z-]*\\*?|let\\*?|macrolet|symbol-macrolet|flet|labels|lambda|progn|prog[12v]?\\*?|block|when|unless|[ec]?case|[ec]?typecase|catch|eval-when|handler-(case|bind)|restart-(case|bind)|unwind-protect|destructuring-bind|multiple-value-(bind|prog1)|tagbody|return-from|locally|ignore-errors|loop)\\s*$"
)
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
  .
  "loop" @anchor) @align
  (#offset! @anchor 0 5 0 5))

; What goes below a comment after what opens
((_
  "(" @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

; What is left open
(ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "(" @opener
  .
  (sym_lit) @_head
  .
  (_) @anchor) @align @extend
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (sym_lit) @_head @anchor) @align @extend
  (#match? @_head "^(def[a-z-]+|with-[a-z-]+|do[a-z-]*\\*?|let\\*?|macrolet|symbol-macrolet|flet|labels|lambda|progn|prog[12v]?\\*?|block|when|unless|[ec]?case|[ec]?typecase|catch|eval-when|handler-(case|bind)|restart-(case|bind)|unwind-protect|destructuring-bind|multiple-value-(bind|prog1)|tagbody|return-from|locally|ignore-errors|loop)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener @anchor
  .
  (defun_header)) @align @extend
  (#offset! @anchor 0 2 0 2))
