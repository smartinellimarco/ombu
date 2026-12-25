; (if a
;     b
;   c)
((special_form
  "if" @anchor
  .
  (_)
  .
  (comment)*
  .
  (_) @_then
  [
    (_)
    ")"
  ] @align)
  (#not-kind-eq? @_then "comment")
  (#offset! @anchor 0 1 0 1))

((list
  .
  (symbol) @anchor
  .
  (_)
  .
  (_) @align)
  (#any-of? @anchor "cl-destructuring-bind" "cl-multiple-value-bind" "if-let" "if-let*")
  (#offset! @anchor 0 3 0 3))

; (unwind-protect
;     a
;   b)
((special_form
  [
    "catch"
    "condition-case"
    "unwind-protect"
    "while"
  ] @anchor
  .
  (_) @align)
  (#offset! @anchor 0 3 0 3))

((special_form
  "condition-case" @anchor
  .
  (_)
  .
  (_) @align)
  (#offset! @anchor 0 3 0 3))

; (head
;  argument
(list
  .
  (_) @anchor) @align

; (head argument
;       argument
((list
  .
  (symbol) @_head
  .
  (_) @anchor) @align
  (#same-line? @_head @anchor))

; (let (...)
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((list
  .
  (symbol) @_head @anchor) @align
  (#match? @_head "^(cl-(defun|defmacro|defmethod|defgeneric|block|flet|labels|letf|case|dolist|dotimes)|def[a-z-]+|([a-z0-9-]*-)?(define|with|without)-[a-z-]+|([a-z-]+-)?lambda|when(-let\\*?)?|unless|(pcase-)?(dolist|dotimes)|pcase(-let\\*?)?|(if|and)-let\\*?|save-[a-z-]+|eval-[a-z-]+|condition-case-unless-debug|use-package|declare|dlet|let-alist|ignore-errors)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(vector
  .
  (_) @anchor) @align

; The forms the grammar knows
(special_form
  [
    "and"
    "cond"
    "function"
    "if"
    "or"
    "quote"
    "setq"
    "setq-default"
  ] @anchor) @align

((special_form
  .
  [
    "and"
    "cond"
    "if"
    "or"
    "setq"
    "setq-default"
    "quote"
    "function"
  ] @_head
  .
  (_) @anchor) @align
  (#same-line? @_head @anchor))

((special_form
  .
  [
    "catch"
    "condition-case"
    "defconst"
    "defvar"
    "interactive"
    "lambda"
    "let"
    "let*"
    "prog1"
    "prog2"
    "progn"
    "save-current-buffer"
    "save-excursion"
    "save-restriction"
    "unwind-protect"
    "while"
  ] @anchor) @align
  (#offset! @anchor 0 1 0 1))

((function_definition
  [
    "defsubst"
    "defun"
  ] @anchor) @align
  (#offset! @anchor 0 1 0 1))

((macro_definition
  "defmacro" @anchor) @align
  (#offset! @anchor 0 1 0 1))

; What goes below a comment after what opens
((_
  [
    "("
    "["
  ] @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

(string) @opaque

; What is left open
((special_form
  "if" @anchor
  .
  (_)
  .
  (comment)*
  .
  (_) @_then
  ")" @_nothing) @align
  (#not-kind-eq? @_then "comment")
  (#eq? @_nothing "")
  (#offset! @anchor 0 1 0 1))

((list
  .
  (symbol) @anchor
  .
  (_)
  .
  ")" @_nothing) @align
  (#any-of? @anchor "cl-destructuring-bind" "cl-multiple-value-bind" "if-let" "if-let*")
  (#eq? @_nothing "")
  (#offset! @anchor 0 3 0 3))

((special_form
  "unwind-protect" @anchor
  .
  ")" @_nothing) @align
  (#eq? @_nothing "")
  (#offset! @anchor 0 3 0 3))

((special_form
  "condition-case" @anchor
  .
  (_)
  .
  ")" @_nothing) @align
  (#eq? @_nothing "")
  (#offset! @anchor 0 3 0 3))

(ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor) @align @extend
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(cl-(defun|defmacro|defmethod|defgeneric|block|flet|labels|letf|case|dolist|dotimes)|def[a-z-]+|([a-z0-9-]*-)?(define|with|without)-[a-z-]+|([a-z-]+-)?lambda|when(-let\\*?)?|unless|(pcase-)?(dolist|dotimes)|pcase(-let\\*?)?|(if|and)-let\\*?|save-[a-z-]+|eval-[a-z-]+|condition-case-unless-debug|use-package|declare|dlet|let-alist|ignore-errors)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

(ERROR
  "[" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((ERROR
  "(" @opener
  .
  [
    (symbol)
    "catch"
    "condition-case"
    "defconst"
    "defmacro"
    "defsubst"
    "defun"
    "defvar"
    "lambda"
    "let"
    "let*"
    "prog1"
    "prog2"
    "progn"
    "save-current-buffer"
    "save-excursion"
    "save-restriction"
    "unwind-protect"
    "while"
  ] @_head @anchor) @align @extend
  (#match? @_head "^(catch|condition-case|def.*|lambda|let[*]?|prog[12n]|save-.*|unwind-protect|while)\\s*$")
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener
  .
  (symbol) @anchor
  .
  (_) .) @align @extend
  (#any-of? @anchor "cl-destructuring-bind" "cl-multiple-value-bind" "if-let" "if-let*")
  (#offset! @anchor 0 3 0 3))

((ERROR
  "(" @opener
  .
  "unwind-protect" @anchor .) @align @extend
  (#offset! @anchor 0 3 0 3))

((ERROR
  "(" @opener
  .
  "condition-case" @anchor
  .
  (_) .) @align @extend
  (#offset! @anchor 0 3 0 3))
