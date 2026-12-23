; From Helix (MPL-2.0).

[
  (object_id)
  (identifier)
] @variable

(object) @type

(property_name) @variable.other.member

(signal_name
  (property_name) @label)

(function
  (identifier
    (object_id) @function))

(gettext_string
  "_" @function.builtin)

; [end], [titlebar]
(decorator
  (identifier) @attribute)

(decorator
  (identifier
    (object_id) @attribute))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

[
  (float)
  (version_number)
] @constant.numeric.float

(boolean) @constant.builtin.boolean

(constant) @constant.builtin

; Keywords
(using) @keyword.control.import

(import_statement
  (gobject_library
    (object) @namespace))

[
  (template)
  "menu"
] @keyword.storage.type

[
  "condition"
  "item"
  "layout"
  "section"
  "styles"
] @keyword

[
  "bidirectional"
  "bind"
  "inverted"
  "no-sync-create"
  "swapped"
] @keyword.operator

; Signs
"=>" @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

"$" @punctuation.special

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(decorator
  [
    "["
    "]"
  ] @attribute)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
