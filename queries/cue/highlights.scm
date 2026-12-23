; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(string) @string

; #Definitions and their fields
((identifier) @type
  (#match? @type "^_?#"))

(field
  (label
    (identifier) @variable.other.member))

(field
  (label
    (optional
      (identifier) @variable.other.member)))

(field
  (label
    (required
      (identifier) @variable.other.member)))

((field
  (label
    (identifier) @type))
  (#match? @type "^_?#"))

((field
  (label
    (optional
      (identifier) @type)))
  (#match? @type "^_?#"))

(field
  (label
    (string) @variable.other.member))

(selector_expression
  (_)
  .
  "."
  .
  (identifier) @variable.other.member)

(selector_expression
  (_)
  .
  "."
  .
  (string) @variable.other.member)

((selector_expression
  (_)
  .
  "."
  .
  (identifier) @type)
  (#match? @type "^_?#"))

(parameter
  name: (identifier) @variable.parameter)

(labeled_argument
  label: (identifier) @variable.parameter)

; Types and functions
(primitive_type) @type.builtin

(slice_type) @type

(call_expression
  function: (identifier) @function)

(call_expression
  function: (selector_expression
    (_)
    .
    "."
    .
    (identifier) @function))

(builtin_function) @function.builtin

; Packages
(package_identifier) @namespace

(import_spec
  path: (string) @string.special.path)

(import_spec
  name: [
    "."
    "_"
  ] @namespace)

; Literals
[
  (escape_byte)
  (escape_char)
  (escape_unicode)
] @constant.character.escape

(number) @constant.numeric.integer

(float) @constant.numeric.float

(multiplier) @constant.numeric

(boolean) @constant.builtin.boolean

[
  (bottom)
  (null)
  (top)
] @constant.builtin

(attribute
  "@" @attribute)

(attribute
  name: (identifier) @attribute)

(attr_path) @string.special.path

(comment) @comment.line

; Keywords
"func" @keyword.function

[
  "let"
  "package"
] @keyword.storage.type

[
  "else"
  "fallback"
  "if"
  "otherwise"
] @keyword.control.conditional

[
  "for"
  "in"
] @keyword.control.repeat

"try" @keyword.control.exception

"import" @keyword.control.import

; Signs
[
  "!"
  "!="
  "!~"
  "&"
  "&&"
  "*"
  "+"
  "-"
  "->"
  "/"
  "<"
  "<="
  "="
  "=="
  "=~"
  ">"
  ">="
  "?"
  "|"
  "||"
  "~"
  (ellipsis)
] @operator

(spread_expression
  "..." @operator)

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  [
    "\\("
    ")"
  ] @punctuation.special)

(raw_interpolation
  [
    "\\#("
    ")"
  ] @punctuation.special)
