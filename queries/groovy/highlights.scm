; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

((identifier) @type
  (#match? @type "^[A-Z].*[a-z]"))

; Types
(builtintype) @type.builtin

[
  (array_type
    (identifier) @type)
  (class_definition
    name: (identifier) @type)
  (class_definition
    superclass: (identifier) @type)
  (declaration
    type: (identifier) @type)
  (function_declaration
    type: (identifier) @type)
  (function_definition
    type: (identifier) @type)
  (parameter
    type: (identifier) @type)
  (type_with_generics
    (identifier) @type)
  (generics
    (identifier) @type)
]

[
  (generic_param
    name: (identifier) @type.parameter)
  (generic_param
    superclass: (identifier) @type)
]

; Members and parameters
(dotted_identifier
  (_)
  (identifier) @variable.other.member)

[
  (map_item
    key: (identifier) @variable.other.member)
  (map_item
    key: (string) @variable.other.member)
]

[
  (argument_list
    (map_item
      key: (identifier) @variable.parameter))
  (parameter
    name: (identifier) @variable.parameter)
]

"this" @variable.builtin

((identifier) @variable.builtin
  (#any-of? @variable.builtin "it" "super"))

(label
  name: (identifier) @label)

; Functions
[
  (function_call
    function: (identifier) @function)
  (juxt_function_call
    function: (identifier) @function)
]

[
  (function_call
    function: (dotted_identifier
      (identifier) @function.method
      .))
  (juxt_function_call
    function: (dotted_identifier
      (identifier) @function.method
      .))
]

(unary_op
  "new"
  (function_call
    function: (identifier) @constructor))

[
  (function_declaration
    function: (identifier) @function)
  (function_definition
    function: (identifier) @function)
]

(annotation
  "@" @attribute
  (identifier) @attribute)

"@interface" @keyword.storage.type

; Packages
[
  (groovy_import
    (qualified_name
      (identifier) @namespace))
  (groovy_package
    (qualified_name
      (identifier) @namespace))
]

((groovy_import
  (qualified_name
    (identifier) @type
    .))
  (#match? @type "^[A-Z]"))

(wildcard_import) @operator

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(number_literal) @constant.numeric.integer

((number_literal) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9_]*[.]|^[0-9][0-9_]*([eE]|[fFdDgG]$)"))

(boolean_literal) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "class"
  "def"
  "interface"
  "pipeline"
] @keyword.storage.type

"extends" @keyword.storage.type

[
  (access_modifier)
  (modifier)
] @keyword.storage.modifier

[
  "import"
  "package"
] @keyword.control.import

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "do"
  "for"
  "while"
  (break)
  (continue)
] @keyword.control.repeat

(for_in_loop
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "assert"
  "catch"
  "finally"
  "try"
] @keyword.control.exception

[
  "!in"
  "!instanceof"
  "as"
  "instanceof"
  "new"
] @keyword.operator

(binary_op
  "in" @keyword.operator)

; These are only names for the grammar
((identifier) @keyword.storage.modifier
  (#any-of? @keyword.storage.modifier "abstract" "implements" "throws"))

((identifier) @keyword.storage.type
  (#any-of? @keyword.storage.type "enum" "trait"))

((identifier) @keyword.control.exception
  (#eq? @keyword.control.exception "throw"))

; Signs
[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "**"
  "**="
  "*."
  "*:"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".&"
  ".."
  "..<"
  ".@"
  "/"
  "/="
  "<"
  "<.."
  "<..<"
  "<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  "==="
  "==~"
  "=~"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "?."
  "?:"
  "?="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_op
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (generic_parameters
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (generics
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(string
  "/" @string)

(interpolation
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)

(shebang) @keyword.directive

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

(groovy_doc) @comment.block.documentation

[
  (groovy_doc_tag)
  "@param"
  "@throws"
] @attribute

(groovy_doc_param
  (identifier) @variable.parameter)

(groovy_doc_throws
  (identifier) @type)
