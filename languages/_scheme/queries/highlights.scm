(symbol) @variable

((symbol) @variable.builtin
  (#any-of? @variable.builtin "..." "." "_"))

; Literals
(number) @constant.numeric

(character) @constant.character

(boolean) @constant.builtin.boolean

(string) @string

(escape_sequence) @constant.character.escape

(comment) @comment.line

[
  (block_comment)
  (sexp_comment)
] @comment.block

(keyword) @string.special.symbol

(quote
  (symbol) @string.special.symbol)

; Functions
(list
  .
  (symbol) @function)

((list
  .
  (symbol) @function.builtin)
  (#any-of? @function.builtin "abs"
    "acos" "angle" "append" "apply" "asin" "assoc" "assq" "assv" "atan" "binary-port?" "boolean=?"
    "boolean?" "bytevector" "bytevector-append" "bytevector-copy" "bytevector-copy!" "bytevector-length"
    "bytevector-u8-ref" "bytevector-u8-set!" "bytevector?" "caar" "cadr" "call-with-current-continuation"
    "call-with-port" "call-with-values" "call/cc" "car" "cdar" "cddr" "cdr" "ceiling" "char->integer"
    "char-ready?" "char<=?" "char<?" "char=?" "char>=?" "char>?" "char?" "close-input-port"
    "close-output-port" "close-port" "complex?" "cons" "cos" "current-error-port" "current-input-port"
    "current-output-port" "denominator" "display" "dynamic-wind" "eof-object" "eof-object?" "eq?" "equal?"
    "eqv?" "even?" "exact" "exact->inexact" "exact?" "exp" "expt" "filter" "floor" "fold-left" "fold-right"
    "for-each" "gcd" "hashtable-ref" "hashtable-set!" "inexact" "inexact->exact" "inexact?" "integer->char"
    "integer?" "lcm" "length" "list" "list->string" "list->vector" "list-copy" "list-ref" "list-set!"
    "list-tail" "list?" "load" "log" "magnitude" "make-bytevector" "make-list" "make-parameter"
    "make-string" "make-vector" "map" "max" "member" "memq" "memv" "min" "modulo" "negative?" "newline"
    "not" "null?" "number->string" "number?" "numerator" "odd?" "open-input-file" "open-output-file"
    "pair?" "peek-char" "port?" "positive?" "procedure?" "quotient" "rational?" "read" "read-char"
    "read-line" "real?" "remainder" "reverse" "round" "set-car!" "set-cdr!" "sin" "sqrt" "string"
    "string->list" "string->number" "string->symbol" "string->vector" "string-append" "string-copy"
    "string-fill!" "string-for-each" "string-length" "string-map" "string-ref" "string-set!" "string<=?"
    "string<?" "string=?" "string>=?" "string>?" "string?" "substring" "symbol->string" "symbol=?"
    "symbol?" "tan" "truncate" "values" "vector" "vector->list" "vector-append" "vector-copy"
    "vector-fill!" "vector-for-each" "vector-length" "vector-map" "vector-ref" "vector-set!" "vector?"
    "write" "write-char" "write-string" "zero?"))

; Keywords
((list
  .
  (symbol) @operator)
  (#any-of? @operator "*" "+" "-" "/" "<" "<=" "=" ">" ">="))

((list
  .
  (symbol) @keyword.operator)
  (#any-of? @keyword.operator "and" "or"))

((list
  .
  (symbol) @keyword)
  (#any-of? @keyword "begin"
    "delay" "delay-force" "do" "else" "fluid-let" "let" "let*" "let*-values" "let-syntax" "let-values"
    "letrec" "letrec*" "letrec-syntax" "parameterize" "quasiquote" "quote" "set!" "syntax" "unquote"
    "unquote-splicing"))

((symbol) @keyword
  (#any-of? @keyword "=>" "else"))

((list
  .
  (symbol) @keyword.function)
  (#any-of? @keyword.function "case-lambda" "define" "lambda" "named-lambda" "λ"))

((list
  .
  (symbol) @keyword.storage.type)
  (#any-of? @keyword.storage.type "define-library"
    "define-module" "define-record-type" "define-structure" "define-syntax" "define-values" "library"
    "module" "syntax-case" "syntax-rules"))

((list
  .
  (symbol) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "case" "cond" "cond-expand" "if" "unless" "when"))

((list
  .
  (symbol) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "do" "while"))

((list
  .
  (symbol) @keyword.control.exception)
  (#any-of? @keyword.control.exception "assert"
    "error" "guard" "raise" "raise-continuable" "with-exception-handler"))

((list
  .
  (symbol) @keyword.control.import)
  (#any-of? @keyword.control.import "export" "import" "include" "include-ci" "use-modules"))

; What is defined
((list
  .
  (symbol) @_define
  .
  (symbol) @variable)
  (#eq? @_define "define"))

((list
  .
  (symbol) @_define
  .
  (list
    .
    (symbol) @function
    (symbol)* @variable.parameter))
  (#eq? @_define "define"))

((list
  .
  (symbol) @_define
  .
  (symbol) @function
  .
  (list
    .
    (symbol) @_lambda))
  (#eq? @_define "define")
  (#any-of? @_lambda "case-lambda" "lambda" "λ"))

((list
  .
  (symbol) @_define
  .
  (symbol) @function.macro)
  (#eq? @_define "define-syntax"))

((list
  .
  (symbol) @_define
  .
  (symbol) @type)
  (#eq? @_define "define-record-type"))

((list
  .
  (symbol) @_lambda
  .
  (list
    (symbol) @variable.parameter))
  (#any-of? @_lambda "lambda" "λ"))

((list
  .
  (symbol) @_library
  .
  (list
    (symbol) @namespace))
  (#any-of? @_library "define-library" "import" "library"))

((list
  .
  (symbol) @_let
  .
  (list
    (list
      .
      (symbol) @variable)))
  (#any-of? @_let "let" "let*" "let-syntax" "letrec" "letrec*" "letrec-syntax" "do"))

((list
  .
  (symbol) @_let
  .
  (symbol) @function
  .
  (list
    (list
      .
      (symbol) @variable)))
  (#eq? @_let "let"))

; Signs
[
  "#'"
  "#,"
  "#,@"
  "#`"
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
] @punctuation.bracket

(sexp_comment
  "#;" @comment.block)

; What is quoted or commented out isn't called

(quote
  (list
    (symbol) @string.special.symbol))

(sexp_comment
  (_) @comment.block)

(sexp_comment
  (list
    (_) @comment.block))
