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
  (#match? @_head "^(cl-(defun|defmacro|defmethod|defgeneric|block|flet|labels|letf|case|dolist|dotimes)|def[a-z]+|define-[a-z-]+|with-[a-z-]+|when(-let\\*?)?|unless|dolist|dotimes|pcase(-let\\*?)?|(if|and)-let\\*?|save-[a-z-]+|eval-[a-z-]+|condition-case-unless-debug|use-package|declare|dlet|let-alist|ignore-errors)\\s*$"
)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
(vector
  .
  (_) @anchor) @align

; The forms the grammar knows
(special_form
  .
  (_) @anchor) @align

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
