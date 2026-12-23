; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((identifier) @constant.builtin
  (#eq? @constant.builtin "PI"))

(special_variable) @variable.builtin

(special_variable
  (identifier) @variable.builtin)

(dot_index_expression
  index: (_) @variable.other.member)

; Functions and modules
(function_item
  name: (identifier) @function)

(module_item
  name: (identifier) @function)

(function_call
  name: (identifier) @function)

(module_call
  name: (identifier) @function)

((function_call
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "acos" "asin" "atan" "atan2" "ceil" "chr" "concat" "cos" "cross" "exp" "floor" "fontmetrics" "is_bool"
    "is_function" "is_list" "is_num" "is_object" "is_string" "is_undef" "len" "ln" "log" "lookup" "max"
    "min" "norm" "object" "ord" "parent_module" "pow" "rands" "round" "search" "sign" "sin" "sqrt" "str"
    "tan" "textmetrics" "version" "version_num"))

((module_call
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "children"
    "circle" "color" "cube" "cylinder" "difference" "echo" "group" "hull" "import" "intersection"
    "linear_extrude" "minkowski" "mirror" "multmatrix" "offset" "parent_module" "polygon" "polyhedron"
    "projection" "render" "resize" "rotate" "rotate_extrude" "scale" "sphere" "square" "surface" "text"
    "translate" "union"))

[
  "assert"
  "echo"
] @function.builtin

[
  (parameter
    (identifier) @variable.parameter)
  (parameter
    (assignment
      name: (identifier) @variable.parameter))
  (arguments
    (assignment
      name: (identifier) @variable.parameter))
]

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(include_path) @string.special.path

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(undef) @constant.builtin

; Keywords
[
  "function"
  "module"
] @keyword.function

[
  "assign"
  "let"
] @keyword.storage.type

"each" @keyword.operator

[
  "include"
  "use"
] @keyword.control.import

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "intersection_for"
] @keyword.control.repeat

; Signs
[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "^"
  "||"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

(modifier) @keyword.storage.modifier

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(line_comment) @comment.line

(block_comment) @comment.block
