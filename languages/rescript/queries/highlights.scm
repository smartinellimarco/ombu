; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(value_identifier) @variable

; Modules and types
(module_identifier) @namespace

(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "array"
    "bigint" "bool" "char" "dict" "exn" "float" "int" "list" "option" "promise" "result" "string" "unit"
    "unknown"))

((type_identifier) @type.parameter
  (#match? @type.parameter "^'"))

(unit_type) @type.builtin

[
  (variant_identifier)
  (polyvar_identifier)
] @type.enum.variant

(polyvar_type_pattern
  "#" @type.enum.variant)

; Members and parameters
(property_identifier) @variable.other.member

(record_pattern
  (value_identifier) @variable)

(record_rest
  (value_identifier) @variable)

(record_pattern
  (value_identifier_path
    (value_identifier) @variable.other.member))

(parameter
  (value_identifier) @variable.parameter)

(parameter
  (labeled_parameter
    (value_identifier) @variable.parameter))

(labeled_parameter
  (value_identifier) @variable.parameter)

(labeled_argument
  label: (value_identifier) @variable.parameter)

(function
  parameter: (value_identifier) @variable.parameter)

(parameter
  (tuple_pattern
    (tuple_item_pattern
      (value_identifier) @variable.parameter)))

(parameter
  (array_pattern
    (value_identifier) @variable.parameter))

(parameter
  (record_pattern
    (value_identifier) @variable.parameter))

((value_identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

; Functions
(let_binding
  pattern: (value_identifier) @function
  body: (function))

(external_declaration
  (value_identifier) @function)

(call_expression
  function: (value_identifier) @function)

(call_expression
  function: (value_identifier_path
    (value_identifier) @function
    .))

(pipe_expression
  (value_identifier) @function
  .)

(pipe_expression
  (value_identifier_path
    (value_identifier) @function
    .)
  .)

(tagged_template_expression
  function: (value_identifier) @function)

; Literals
[
  (string)
  (template_string)
] @string

(character) @constant.character

(escape_sequence) @constant.character.escape

(regex) @string.regexp

(regex_flags) @string.special

(number) @constant.numeric

[
  (true)
  (false)
] @constant.builtin.boolean

(unit
  [
    "("
    ")"
  ] @constant.builtin)

(line_comment) @comment.line

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*]"))

(decorator_identifier) @attribute

(extension_expression
  "%" @function.macro)

(extension_identifier) @function.macro

; JSX
(jsx_identifier) @tag

(jsx_attribute
  (property_identifier) @attribute)

[
  "and"
  "as"
  "constraint"
  "lazy"
  "with"
] @keyword

(dict
  "dict" @keyword)

(dict_pattern
  "dict" @keyword)

(module_unpack
  "unpack" @keyword)

[
  "exception"
  "external"
  "let"
  "let?"
  "module"
  "type"
] @keyword.storage.type

[
  "mutable"
  "private"
  "rec"
] @keyword.storage.modifier

[
  "await"
] @keyword.control

(function
  "async" @keyword.control)

[
  "else"
  "if"
  "switch"
  "when"
] @keyword.control.conditional

[
  "downto"
  "for"
  "in"
  "of"
  "to"
  "while"
  (break_expression)
  (continue_expression)
] @keyword.control.repeat

[
  "assert"
  "catch"
  "finally"
  "try"
] @keyword.control.exception

((call_expression
  function: (value_identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "raise" "throw"))

[
  "export"
  "include"
  "open"
] @keyword.control.import

; Signs
[
  "!"
  "!="
  "!=="
  "%"
  "&"
  "&&"
  "&&&"
  "*"
  "**"
  "*."
  "+"
  "++"
  "+."
  "+="
  "-"
  "-."
  "->"
  ".."
  "..."
  "/"
  "/."
  ":="
  ":>"
  "<"
  "<<"
  "<="
  "="
  "=="
  "==="
  "=>"
  ">"
  ">="
  ">>"
  ">>>"
  "?"
  "^^^"
  "|"
  "|>"
  "||"
  "|||"
  "~"
  "~~~"
  (uncurry)
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "[<"
  "[>"
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(jsx_opening_element
  [
    "<"
    ">"
  ] @punctuation.bracket)

(jsx_closing_element
  [
    "<"
    "/"
    ">"
  ] @punctuation.bracket)

(jsx_self_closing_element
  [
    "<"
    "/"
    ">"
  ] @punctuation.bracket)

(jsx_fragment
  [
    "<"
    "/"
    ">"
  ] @punctuation.bracket)

(template_substitution
  [
    "${"
    "}"
  ] @punctuation.special)
