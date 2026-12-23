; inherits: scheme
((symbol) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "True" "False"))

((symbol) @constant.builtin
  (#eq? @constant.builtin "None"))

((symbol) @variable.builtin
  (#eq? @variable.builtin "self"))

((symbol) @string.special.symbol
  (#match? @string.special.symbol "^:"))

((list
  .
  (symbol) @keyword)
  (#any-of? @keyword "do"
    "let" "setv" "setx" "del" "global" "nonlocal" "with" "async" "yield" "await" "quote"))

((list
  .
  (symbol) @keyword.function)
  (#any-of? @keyword.function "defn" "fn" "defmacro" "defn/a"))

((list
  .
  (symbol) @keyword.storage.type)
  (#any-of? @keyword.storage.type "defclass"))

((list
  .
  (symbol) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "cond" "if" "match" "when" "unless"))

((list
  .
  (symbol) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "for" "lfor" "gfor" "sfor" "dfor" "while" "break" "continue"))

((list
  .
  (symbol) @keyword.control.return)
  (#any-of? @keyword.control.return "return" "yield"))

((list
  .
  (symbol) @keyword.control.exception)
  (#any-of? @keyword.control.exception "try" "except" "finally" "raise" "assert"))

((list
  .
  (symbol) @keyword.control.import)
  (#any-of? @keyword.control.import "import" "require"))

((list
  .
  (symbol) @keyword.operator)
  (#any-of? @keyword.operator "and" "or" "not" "in" "is"))

((list
  .
  (symbol) @_define
  .
  (symbol) @function)
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define
  .
  (symbol)
  .
  (list
    (symbol) @variable.parameter))
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define
  .
  (symbol) @type)
  (#eq? @_define "defclass"))
