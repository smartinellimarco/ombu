; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(symbol) @variable

((symbol) @constant
  (#match? @constant "^[*]?[A-Z][A-Z0-9_-]+[*]?$"))

((symbol) @variable.builtin
  (#match? @variable.builtin "^[*].+[*]$"))

; What a list starts with is called
(list
  .
  (symbol) @function)

([
  (cons
    .
    (symbol) @function.builtin)
  (list
    .
    (symbol) @function.builtin)
]
  (#any-of? @function.builtin "*"
    "+" "-" "/" "<" "<=" "=" ">" ">=" "addr" "and?" "arg?" "args" "assoc" "basename" "bind" "bool?"
    "boolean?" "combiner?" "conj" "cons" "curl" "dir?" "dump" "empty?" "entrypoint" "error" "eval" "first"
    "foldl" "foldr" "from" "fsync" "glob" "ignore?" "import" "json" "last?" "length" "list" "list?" "load"
    "log" "make-scope" "map" "mask" "meta" "mkarg" "mkfile" "mkfs" "next" "not" "now" "null?" "number?"
    "op-path" "pair?" "path-base" "path-name" "path-stem" "prefix-each" "read" "reduce-kv" "rest" "run"
    "scope->list" "scope?" "second" "start" "str" "string->cmd-path" "string->fs-path" "string->symbol"
    "string?" "strip" "strip-suffix" "subpath" "substring" "succeeds?" "symbol->string" "symbol?" "third"
    "trim" "unwrap" "with-args" "with-cmd-path" "with-default-args" "with-dir" "with-entrypoint" "with-env"
    "with-image" "with-insecure" "with-label" "with-meta" "with-mount" "with-port" "with-stdin" "with-tls"
    "wrap"))

([
  (cons
    .
    (symbol) @function.macro)
  (list
    .
    (symbol) @function.macro)
]
  (#any-of? @function.macro "$"
    "->" "->>" "assert" "current-scope" "curryfn" "linux" "merge" "module" "op" "provide" "quote" "refute"))

([
  (cons
    .
    (symbol) @keyword)
  (list
    .
    (symbol) @keyword)
]
  (#any-of? @keyword "binds?" "do" "doc" "let" "using"))

([
  (cons
    .
    (symbol) @keyword.control.conditional)
  (list
    .
    (symbol) @keyword.control.conditional)
]
  (#any-of? @keyword.control.conditional "case" "cond" "if" "when"))

([
  (cons
    .
    (symbol) @keyword.control.repeat)
  (list
    .
    (symbol) @keyword.control.repeat)
]
  (#any-of? @keyword.control.repeat "each" "for"))

([
  (cons
    .
    (symbol) @keyword.control.import)
  (list
    .
    (symbol) @keyword.control.import)
]
  (#any-of? @keyword.control.import "import" "load" "use"))

([
  (cons
    .
    (symbol) @keyword.operator)
  (list
    .
    (symbol) @keyword.operator)
]
  (#any-of? @keyword.operator "and" "or"))

([
  (cons
    .
    (symbol) @keyword.storage.type)
  (list
    .
    (symbol) @keyword.storage.type)
]
  (#any-of? @keyword.storage.type "def"))

([
  (cons
    .
    (symbol) @keyword.function)
  (list
    .
    (symbol) @keyword.function)
]
  (#any-of? @keyword.function "defn" "defop" "fn"))

([
  (cons
    .
    (symbol) @_define
    .
    (symbol) @function)
  (list
    .
    (symbol) @_define
    .
    (symbol) @function)
]
  (#any-of? @_define "defn" "defop"))

((list
  .
  (symbol) @_define
  .
  (symbol)?
  .
  (cons
    (symbol) @variable.parameter))
  (#any-of? @_define "defn" "defop" "fn" "op"))

((symbol) @operator
  (#eq? @operator "&"))

(keyword) @string.special.symbol

; a:b
(symbind
  (symbol) @variable.other.member
  .)

(symbind
  (keyword) @variable.other.member)

(symbind
  (keyword
    (symbol) @variable.other.member))

(symbind
  .
  (symbol) @variable)

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(boolean) @constant.builtin.boolean

[
  (ignore)
  (null)
] @constant.builtin

[
  (command)
  (path)
] @string.special.path

"^" @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
