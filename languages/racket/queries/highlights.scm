; inherits: scheme
((symbol) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "true" "false"))

((symbol) @constant.builtin
  (#any-of? @constant.builtin "empty" "eof" "null" "void"))

((list
  .
  (symbol) @function.builtin)
  (#any-of? @function.builtin "add1"
    "andmap" "build-list" "curry" "displayln" "empty?" "eprintf" "error-message" "filter" "first" "foldl"
    "foldr" "format" "hash" "hash-ref" "hash-set" "hash-set!" "identity" "in-list" "in-range" "last" "map"
    "ormap" "printf" "range" "rest" "second" "string-join" "string-split" "string-trim" "sub1" "third"
    "void"))

((list
  .
  (symbol) @keyword)
  (#any-of? @keyword "let/cc" "let/ec" "match-let" "begin0" "parameterize*" "thunk" "with-handlers" "provide"))

((list
  .
  (symbol) @keyword.function)
  (#any-of? @keyword.function "define-values"
    "define/contract" "define/public" "define/private" "define/override"))

((list
  .
  (symbol) @keyword.storage.type)
  (#any-of? @keyword.storage.type "class"
    "class*" "define-struct" "module*" "module+" "struct" "interface" "mixin"))

((list
  .
  (symbol) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "match" "match*" "match-lambda"))

((list
  .
  (symbol) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "for"
    "for*" "for*/list" "for/and" "for/first" "for/fold" "for/hash" "for/last" "for/list" "for/or"
    "for/product" "for/sum" "for/vector" "in-list"))

((list
  .
  (symbol) @keyword.control.import)
  (#any-of? @keyword.control.import "provide" "require"))

((list
  .
  (symbol) @_struct
  .
  (symbol) @type
  .
  (list
    (symbol) @variable.other.member))
  (#eq? @_struct "struct"))

((list
  .
  (symbol) @_module
  .
  (symbol) @namespace)
  (#any-of? @_module "module" "module*" "module+"))
