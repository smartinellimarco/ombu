; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

; Statements
(statement_keyword) @keyword

[
  (statement_keyword
    [
      "anydata"
      "anyxml"
      "augment"
      "bit"
      "case"
      "choice"
      "container"
      "extension"
      "feature"
      "grouping"
      "identity"
      "leaf"
      "leaf-list"
      "list"
      "typedef"
    ])
  "module"
  "submodule"
] @keyword.storage.type

; The grammar has the word of an enum apart
((statement_keyword) @keyword.storage.type
  (#eq? @keyword.storage.type "enum"))

(statement_keyword
  [
    "config"
    "mandatory"
    "max-elements"
    "min-elements"
    "ordered-by"
    "presence"
    "status"
  ]) @keyword.storage.modifier

(statement_keyword
  [
    "action"
    "notification"
    "rpc"
  ]) @keyword.function

(statement_keyword
  [
    "import"
    "include"
  ]) @keyword.control.import

(extension_keyword) @function.macro

; Names
(node_identifier) @variable

(identifier) @namespace

(statement
  (statement_keyword
    [
      "belongs-to"
      "import"
      "include"
      "prefix"
    ])
  (argument
    (node_identifier) @namespace))

(statement
  (statement_keyword
    [
      "anydata"
      "anyxml"
      "case"
      "choice"
      "container"
      "key"
      "leaf"
      "leaf-list"
      "list"
      "refine"
      "unique"
    ])
  (argument
    (node_identifier) @variable.other.member))

(statement
  (statement_keyword
    [
      "base"
      "grouping"
      "identity"
      "type"
      "typedef"
      "uses"
    ])
  (argument
    (node_identifier) @type))

(statement
  (statement_keyword
    [
      "feature"
      "if-feature"
    ])
  (argument
    (node_identifier) @constant))

(statement
  (statement_keyword
    [
      "action"
      "notification"
      "rpc"
    ])
  (argument
    (node_identifier) @function))

(statement
  (statement_keyword
    "extension")
  (argument
    (node_identifier) @function.macro))

(statement
  (statement_keyword
    "argument")
  (argument
    (node_identifier) @variable.parameter))

(statement
  (statement_keyword
    "bit")
  (argument
    (node_identifier) @type.enum.variant))

(enum_value) @type.enum.variant

(built_in_type) @type.builtin

; What a statement takes from a list of words
(statement
  (statement_keyword
    [
      "deviate"
      "max-elements"
      "modifier"
      "ordered-by"
      "status"
    ])
  (argument
    (node_identifier) @constant.builtin)
  (#any-of? @constant.builtin "add"
    "current" "delete" "deprecated" "invert-match" "not-supported" "obsolete" "replace" "system"
    "unbounded" "user"))

; Literals
(boolean) @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

((number) @constant.builtin
  (#any-of? @constant.builtin "max" "min"))

(date) @constant.numeric

(yang_version) @constant.numeric.float

[
  (quoted_range)
  (string)
  (unquoted_string)
] @string

(keypath) @string.special.path

(statement
  (statement_keyword
    [
      "default"
      "units"
    ])
  (argument
    (node_identifier) @string))

(statement
  (statement_keyword
    [
      "augment"
      "deviation"
      "path"
      "refine"
    ])
  (argument
    [
      (string) @string.special.path
      (string_concatenation
        (string) @string.special.path)
    ]))

(statement
  (statement_keyword
    "namespace")
  (argument
    [
      (string)
      (unquoted_string)
    ] @string.special.url))

; XPath
(statement
  (statement_keyword
    [
      "must"
      "when"
    ])
  (argument
    [
      (string) @string.special
      (string_concatenation
        (string) @string.special)
    ]))

(statement
  (statement_keyword
    "pattern")
  (argument
    [
      (string) @string.regexp
      (string_concatenation
        (string) @string.regexp)
    ]))

(statement
  (statement_keyword
    "description")
  (argument
    [
      (string) @comment.block.documentation
      (string_concatenation
        (string) @comment.block.documentation)
    ]))

(escape_sequence) @constant.character.escape

; Signs
[
  (plus_symbol)
  ".."
  "|"
] @operator

";" @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket
