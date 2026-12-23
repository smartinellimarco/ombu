; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constant
  (#any-of? @constant "END" "START" "X" "XY" "XZ" "Y" "YZ" "Z"))

; Types
(type_name
  (identifier) @type)

((type_name
  (identifier) @type.builtin)
  (#any-of? @type.builtin "Edge"
    "Face" "Helix" "Plane" "Point2d" "Point3d" "Segment" "Sketch" "Solid" "TagDeclarator" "TagIdentifier"
    "any" "bool" "number" "string" "tag"))

(type_name
  units: (identifier) @type)

; Functions
(fn_definition
  .
  (identifier) @function)

(fn_call
  callee: (identifier) @function)

(param
  (identifier) @variable.parameter)

(labeledArg
  label: (identifier) @variable.parameter)

(member_expr
  property: (identifier) @variable.other.member)

(annotation
  (identifier) @attribute)

(annotation_kv
  .
  (identifier) @variable.other.member)

; Keywords
"fn" @keyword.function

"sketch" @keyword

"var" @keyword.storage.type

"return" @keyword.control.return

[
  "as"
  "from"
  "import"
] @keyword.control.import

"export" @keyword.storage.modifier

[
  "else"
  "else if"
  "if"
] @keyword.control.conditional

(shebang) @keyword.directive

; Literals
(string) @string

(import_stmt
  (string) @string.special.path)

(escape_sequence) @constant.character.escape

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(pipe_sub) @variable.builtin

; Signs
[
  (binary_operator)
  (prefix_operator)
  "="
  "?"
  "@"
  "|"
] @operator

(annotation
  "@" @attribute)

[
  ","
  "."
  ":"
  ";"
  "?:"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
