; From Helix (MPL-2.0).

(sym_lit) @variable

((sym_lit) @constant.builtin
  (#any-of? @constant.builtin "t" "T"))

((sym_lit) @keyword
  (#match? @keyword "^&[a-z-]+$"))

(kwd_lit) @string.special.symbol

(nil_lit) @constant.builtin

(str_lit) @string

(char_lit) @constant.character

(num_lit) @constant.numeric

(array_dimension) @constant.numeric

(path_lit) @string.special.path

[
  (fancy_literal)
  (self_referential_reader_macro)
] @string.special

(comment) @comment.line

[
  (block_comment)
  (dis_expr)
] @comment.block

(include_reader_macro) @keyword.directive

; Functions
(list_lit
  .
  (sym_lit) @function)

(list_lit
  .
  (package_lit
    symbol: (sym_lit) @function))

(package_lit
  package: (_) @namespace)

(defun_header
  function_name: (_) @function)

(defun_header
  lambda_list: (list_lit
    (sym_lit) @variable.parameter))

(defun_header
  lambda_list: (list_lit
    (list_lit
      .
      (sym_lit) @variable.parameter)
    .
    (_)))

((defun_header
  lambda_list: (list_lit
    (sym_lit) @keyword))
  (#match? @keyword "^&"))

(var_quoting_lit
  value: (sym_lit) @function)

((list_lit
  .
  (sym_lit) @function.builtin)
  (#any-of? @function.builtin "append"
    "apply" "aref" "assoc" "car" "cdr" "char" "coerce" "concatenate" "cons" "copy-list" "eq" "eql" "equal"
    "equalp" "evenp" "every" "find" "first" "format" "funcall" "gethash" "getf" "identity" "intern" "last"
    "length" "list" "listp" "make-array" "make-hash-table" "make-instance" "mapcar" "mapcan" "maphash"
    "max" "member" "min" "mod" "not" "nreverse" "nth" "null" "numberp" "oddp" "parse-integer" "pop"
    "position" "princ" "print" "push" "read" "remove" "remove-if" "remove-if-not" "rest" "reverse" "second"
    "slot-value" "some" "sort" "string" "string-downcase" "string-upcase" "stringp" "subseq" "symbol-name"
    "terpri" "type-of" "typep" "values" "vector" "write" "zerop" "1+" "1-"))

((list_lit
  .
  (sym_lit) @operator)
  (#any-of? @operator "*" "+" "-" "/" "/=" "<" "<=" "=" ">" ">="))

((list_lit
  .
  (sym_lit) @keyword.operator)
  (#any-of? @keyword.operator "and" "or"))

((list_lit
  .
  (sym_lit) @keyword)
  (#any-of? @keyword "block"
    "declare" "destructuring-bind" "eval-when" "flet" "function" "labels" "let" "let*" "load-time-value"
    "locally" "macrolet" "multiple-value-bind" "multiple-value-call" "multiple-value-prog1"
    "multiple-value-setq" "prog" "prog*" "prog1" "prog2" "progn" "progv" "psetf" "psetq" "quote" "rotatef"
    "setf" "setq" "shiftf" "symbol-macrolet" "tagbody" "the" "with-accessors" "with-open-file"
    "with-output-to-string" "with-slots"))

((list_lit
  .
  (sym_lit) @keyword.function)
  (#any-of? @keyword.function "lambda"))

((list_lit
  .
  (sym_lit) @keyword.storage.type)
  (#any-of? @keyword.storage.type "defclass"
    "defconstant" "define-condition" "define-modify-macro" "define-setf-expander" "defpackage"
    "defparameter" "defsetf" "defstruct" "deftype" "defvar"))

((list_lit
  .
  (sym_lit) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "case"
    "ccase" "cond" "ctypecase" "ecase" "etypecase" "if" "typecase" "unless" "when"))

((list_lit
  .
  (sym_lit) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "do"
    "do*" "do-all-symbols" "do-external-symbols" "do-symbols" "dolist" "dotimes" "loop"))

((list_lit
  .
  (sym_lit) @keyword.control.exception)
  (#any-of? @keyword.control.exception "assert"
    "catch" "cerror" "check-type" "error" "handler-bind" "handler-case" "ignore-errors" "restart-bind"
    "restart-case" "signal" "throw" "unwind-protect" "warn"))

((list_lit
  .
  (sym_lit) @keyword.control.import)
  (#any-of? @keyword.control.import "import" "in-package" "require" "use-package"))

((list_lit
  .
  (sym_lit) @keyword.control.return)
  (#any-of? @keyword.control.return "return" "return-from"))

(defun_keyword) @keyword.function

; What is defined
((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @type)
  (#any-of? @_define "defclass" "define-condition" "defstruct" "deftype"))

((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @variable)
  (#any-of? @_define "defparameter" "defvar"))

((list_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @constant)
  (#eq? @_define "defconstant"))

((list_lit
  .
  (sym_lit) @_define
  .
  (kwd_lit) @namespace)
  (#any-of? @_define "defpackage" "in-package"))

((list_lit
  .
  (sym_lit) @_lambda
  .
  (list_lit
    (sym_lit) @variable.parameter))
  (#eq? @_lambda "lambda"))

; `loop`
[
  "above"
  "across"
  "always"
  "as"
  "being"
  "below"
  "by"
  "do"
  "downfrom"
  "downto"
  "finally"
  "for"
  "in"
  "initially"
  "into"
  "loop"
  "never"
  "on"
  "repeat"
  "then"
  "thereis"
  "to"
  "until"
  "upfrom"
  "upto"
  "while"
  "with"
  (accumulation_verb)
  (for_clause_word)
] @keyword.control.repeat

[
  "else"
  "if"
  "unless"
  "when"
] @keyword.control.conditional

"return" @keyword.control.return

; `*var*`, `+constant+`
((sym_lit) @variable.builtin
  (#match? @variable.builtin "^\\*.+\\*$"))

((sym_lit) @constant
  (#match? @constant "^\\+.+\\+$"))

; Signs
(quoting_lit
  "'" @operator)

(syn_quoting_lit
  "`" @operator)

(unquoting_lit
  "," @operator)

(unquote_splicing_lit
  ",@" @operator)

(var_quoting_lit
  marker: "#'" @operator)

(format_specifier) @string.special

[
  ":"
  "::"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(kwd_lit
  ":" @string.special.symbol)

(vec_lit
  "#" @punctuation.bracket)
