; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(self) @variable.builtin

; Modules
[
  (import_module
    (identifier) @namespace)
  (import_item
    (identifier) @namespace)
]

(import_module
  (string) @string.special.path)

; Members and parameters
(lookup
  (identifier) @variable.other.member)

[
  (entry_block
    key: (identifier) @variable.other.member)
  (entry_inline
    key: (identifier) @variable.other.member)
]

[
  (arg
    (identifier) @variable.parameter)
  (arg
    (variable
      (identifier) @variable.parameter))
]

(ellipsis) @operator

; Functions
(assign
  lhs: (identifier) @function
  rhs: (function))

(entry_block
  key: (identifier) @function
  value: (function))

[
  (call
    function: (identifier) @function)
  (call_indented
    function: (identifier) @function)
]

(call
  function: (chain
    (lookup
      (identifier) @function.method)
    .))

(chain
  start: (identifier) @function
  .
  (call_args))

(chain
  (lookup
    (identifier) @function.method)
  .
  (call_args))

(type
  (identifier) @type)

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "self"))

; What a map says of itself
(meta) @attribute

(meta
  name: (identifier) @attribute)

; Literals
[
  (raw_string_content)
  (string)
  (string_quote)
] @string

(format) @constant.character.format

(escape) @constant.character.escape

(number) @constant.numeric

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; Keywords
"let" @keyword.storage.type

[
  "as"
  "export"
  "from"
  "import"
] @keyword.control.import

[
  "else"
  "else if"
  "if"
  "match"
  "switch"
  "then"
] @keyword.control.conditional

[
  (break)
  (continue)
  "for"
  "in"
  "loop"
  "until"
  "while"
] @keyword.control.repeat

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

[
  "and"
  "not"
  "or"
] @keyword.operator

"debug" @keyword.directive

; Signs
[
  "!="
  "%"
  "%="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  ".."
  "..="
  "/"
  "/="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "^"
  "^="
  (null_check)
  (range_full)
] @operator

(type
  "?" @operator)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(args
  "|" @punctuation.bracket)

(string_content
  (interpolation
    [
      "{"
      "}"
    ] @punctuation.special))

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^#-"))
