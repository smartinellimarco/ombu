(symbol) @variable

((symbol) @string.special.symbol
  (#match? @string.special.symbol "^:"))

((symbol) @variable.builtin
  (#match? @variable.builtin "^&"))

(quote
  (symbol) @string.special.symbol)

; Literals
(string) @string

(char) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  "nil"
  "t"
] @constant.builtin

(comment) @comment.line

(byte_compiled_file_name) @constant.builtin

; Functions
(list
  .
  (symbol) @function)

((list
  .
  (symbol) @function.builtin)
  (#any-of? @function.builtin "add-hook"
    "add-to-list" "append" "apply" "assoc" "assq" "car" "cdr" "concat" "cons" "eq" "equal" "error" "format"
    "funcall" "gethash" "length" "list" "mapc" "mapcar" "mapconcat" "member" "memq" "message" "not" "nth"
    "nthcdr" "null" "number-to-string" "princ" "print" "provide" "push" "puthash" "remove-hook" "reverse"
    "set" "string-match" "string-to-number" "substring" "symbol-name" "symbol-value" "user-error" "vector"))

((list
  .
  (symbol) @operator)
  (#any-of? @operator "*" "+" "-" "/" "/=" "<" "<=" "=" ">" ">="))

((list
  .
  (symbol) @keyword)
  (#any-of? @keyword "cl-block"
    "cl-flet" "cl-labels" "cl-letf" "declare" "dlet" "eval-after-load" "eval-and-compile"
    "eval-when-compile" "let-alist" "pcase-let" "pcase-let*" "pop" "save-match-data"
    "save-window-excursion" "with-current-buffer" "with-eval-after-load" "with-temp-buffer"))

((list
  .
  (symbol) @keyword.function)
  (#any-of? @keyword.function "cl-defgeneric"
    "cl-defmethod" "cl-defun" "cl-defmacro" "define-derived-mode" "define-minor-mode"))

((list
  .
  (symbol) @keyword.storage.type)
  (#any-of? @keyword.storage.type "cl-defstruct" "defclass" "defcustom" "defface" "defgroup"))

((list
  .
  (symbol) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "cl-case"
    "if-let" "if-let*" "pcase" "unless" "when" "when-let" "when-let*" "and-let*"))

((list
  .
  (symbol) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "cl-dolist" "cl-dotimes" "cl-loop" "dolist" "dotimes"))

((list
  .
  (symbol) @keyword.control.exception)
  (#any-of? @keyword.control.exception "error"
    "ignore-errors" "signal" "user-error" "condition-case-unless-debug"))

((list
  .
  (symbol) @keyword.control.import)
  (#any-of? @keyword.control.import "autoload" "provide" "require" "use-package"))

[
  "function"
  "interactive"
  "let"
  "let*"
  "prog1"
  "prog2"
  "progn"
  "quote"
  "save-current-buffer"
  "save-excursion"
  "save-restriction"
  "setq"
  "setq-default"
] @keyword

[
  "and"
  "or"
] @keyword.operator

[
  "defmacro"
  "defsubst"
  "defun"
  "lambda"
] @keyword.function

[
  "defconst"
  "defvar"
] @keyword.storage.type

[
  "cond"
  "if"
] @keyword.control.conditional

"while" @keyword.control.repeat

[
  "catch"
  "condition-case"
  "unwind-protect"
] @keyword.control.exception

; What is defined
[
  (function_definition
    name: (symbol) @function)
  (macro_definition
    name: (symbol) @function)
]

(function_definition
  parameters: (list
    (symbol) @variable.parameter))

(macro_definition
  parameters: (list
    (symbol) @variable.parameter))

(special_form
  "lambda"
  .
  (list
    (symbol) @variable.parameter))

(special_form
  [
    "defconst"
    "defvar"
  ]
  .
  (symbol) @variable)

(special_form
  [
    "defconst"
    "defvar"
  ]
  .
  (symbol)
  (_)
  (string) @comment.block.documentation
  .)

((list
  .
  (symbol) @_define
  .
  (symbol) @variable)
  (#eq? @_define "defcustom"))

((list
  .
  (symbol) @_define
  .
  (symbol) @function
  .
  (list
    (symbol) @variable.parameter))
  (#any-of? @_define "cl-defun" "cl-defmacro" "cl-defgeneric" "cl-defmethod"))

(function_definition
  docstring: (string) @comment.block.documentation)

(macro_definition
  docstring: (string) @comment.block.documentation)

(function_definition
  parameters: (list
    ((symbol) @variable.builtin
      (#match? @variable.builtin "^&"))))

; Signs
[
  "#'"
  "'"
  ","
  ",@"
  "`"
] @operator

[
  "("
  ")"
  "["
  "]"
  "#["
  "#("
  "#s(hash-table"
] @punctuation.bracket
