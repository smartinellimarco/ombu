; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(var) @variable

; Classes
(class
  name: (identifier) @type)

(multiclass
  name: (identifier) @type)

(parent_class_list
  (identifier) @type)

(anonymous_record
  (identifier) @type)

(class_identifier) @type

((value
  (identifier) @constant)
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(def
  name: (value
    (identifier) @constant))

(defm
  name: (value
    (identifier) @constant))

(defset
  name: (identifier) @variable)

; Members and parameters
(template_arg
  (identifier) @variable.parameter)

(instruction
  (identifier) @variable.other.member)

(let_instruction
  (identifier) @variable.other.member)

(let_item
  (identifier) @variable.other.member)

(value_suffix
  (identifier) @variable.other.member)

(dag_initializer
  .
  (dag_arg
    (value
      (identifier) @function)))

[
  (primitive_type)
  "bits"
  "list"
  "code"
] @type.builtin

[
  (bang_operator)
  (cond_operator)
] @function.builtin

[
  "class"
  "def"
  "defm"
  "defset"
  "defvar"
  "multiclass"
] @keyword.storage.type

"let" @keyword

"in" @keyword

"field" @keyword.storage.modifier

"assert" @keyword.control.exception

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

(foreach
  [
    "foreach"
    "in"
  ] @keyword.control.repeat)

"include" @keyword.control.import

(preprocessor_directive) @keyword.directive

; Literals
(string) @string

(include_directive
  (string) @string.special.path)

(escape_sequence) @constant.character.escape

(code) @markup.raw.block

(integer) @constant.numeric.integer

(boolean) @constant.builtin.boolean

(uninitialized_value) @constant.builtin

[
  "#"
  "-"
  "..."
  "="
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

(multiline_comment) @comment.block
