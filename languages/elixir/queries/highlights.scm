; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "__CALLER__" "__DIR__" "__ENV__" "__MODULE__" "__STACKTRACE__"))

; Modules and atoms
(alias) @namespace

(call
  target: (dot
    left: (atom) @namespace))

(struct
  (alias) @type)

[
  (atom)
  (keyword)
  (quoted_atom)
  (quoted_keyword)
] @string.special.symbol

; Functions
(call
  target: (identifier) @function)

(call
  target: (dot
    right: (identifier) @variable.other.member)
  .)

(call
  target: (dot
    right: (identifier) @function.method)
  (arguments))

(call
  target: (dot
    left: [
      (alias)
      (atom)
    ]
    right: (identifier) @function))

(binary_operator
  operator: "|>"
  right: (identifier) @function)

(unary_operator
  operator: "&"
  operand: (binary_operator
    left: (identifier) @function
    operator: "/"))

(unary_operator
  operator: "&"
  operand: (binary_operator
    left: (call
      target: (dot
        right: (identifier) @function))
    operator: "/"))

(unary_operator
  operator: "&" @operator
  operand: (integer) @variable.parameter)

; Literals
[
  (charlist)
  (string)
] @string

(char) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(nil) @constant.builtin

(sigil
  "~" @string.special
  (sigil_name) @string.special
  quoted_start: _ @string.special
  quoted_end: _ @string.special) @string.special

(sigil
  "~" @string
  (sigil_name) @string
  quoted_start: _ @string
  quoted_end: _ @string
  (#any-of? @string "s" "S" "~")) @string

(sigil
  (sigil_name) @_name
  (#any-of? @_name "r" "R")) @string.regexp

(comment) @comment.line

; Signs
(binary_operator
  operator: _ @operator)

(unary_operator
  operator: _ @operator)

(stab_clause
  operator: _ @operator)

(operator_identifier) @operator

[
  "|"
  "/"
  "//"
  "..."
] @operator

; Keywords
[
  "do"
  "end"
  "after"
] @keyword

"fn" @keyword.function

[
  "and"
  "in"
  "not"
  "not in"
  "or"
  "when"
] @keyword.operator

"else" @keyword.control.conditional

[
  "catch"
  "rescue"
] @keyword.control.exception

((call
  target: (identifier) @keyword)
  (#any-of? @keyword "quote" "super" "unquote" "unquote_splicing"))

((call
  target: (identifier) @keyword.control)
  (#eq? @keyword.control "receive"))

((call
  target: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "case" "cond" "if" "unless" "with"))

((call
  target: (identifier) @keyword.control.repeat)
  (#eq? @keyword.control.repeat "for"))

((call
  target: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "raise" "reraise" "throw" "try"))

((call
  target: (identifier) @keyword.control.import)
  (#any-of? @keyword.control.import "alias" "import" "require" "use"))

((call
  target: (identifier) @keyword.storage.type)
  (#any-of? @keyword.storage.type "defexception"
    "defimpl" "defmodule" "defoverridable" "defprotocol" "defstruct"))

((call
  target: (identifier) @keyword.function)
  (#any-of? @keyword.function "def"
    "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

; What `def` defines
((call
  target: (identifier) @_def
  (arguments
    (identifier) @function))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (call
      target: (identifier) @function)))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (binary_operator
      left: [
        (identifier) @function
        (call
          target: (identifier) @function)
      ]
      operator: "when")))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (call
      (arguments
        (identifier) @variable.parameter))))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (binary_operator
      left: (call
        (arguments
          (identifier) @variable.parameter))
      operator: "when")))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (call
      (arguments
        (binary_operator
          left: (identifier) @variable.parameter
          operator: "\\\\")))))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (binary_operator
      left: (call
        (arguments
          (binary_operator
            left: (identifier) @variable.parameter
            operator: "\\\\")))
      operator: "when")))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

(stab_clause
  left: (arguments
    (identifier) @variable.parameter))

; Attributes
(unary_operator
  operator: "@" @attribute
  operand: [
    (identifier) @attribute
    (call
      target: (identifier) @attribute)
    (boolean) @attribute
    (nil) @attribute
  ])

(unary_operator
  operator: "@" @comment.block.documentation
  operand: (call
    target: (identifier) @comment.block.documentation @_doc
    (arguments
      [
        (boolean)
        (charlist)
        (sigil)
        (string)
      ] @comment.block.documentation))
  (#any-of? @_doc "doc" "moduledoc" "shortdoc" "typedoc"))

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"%" @punctuation.special

(interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)
