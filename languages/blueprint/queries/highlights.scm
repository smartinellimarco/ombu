[
  (identifier)
  (object_id)
] @variable

(namespace) @namespace

(type) @type

; `string` and the like, in a cast
((object
  .
  (type) @type.builtin
  .)
  (#any-of? @type.builtin
    "bool" "boolean" "double" "float" "gchararray" "gdouble" "gfloat" "gint" "gint64" "guint"
    "guint64" "int" "int64" "string" "uint" "uint64"))

(property_name) @variable.other.member

[
  (signal_name)
  (signal_detail)
] @label

(function_name) @function

(gettext_string
  (function_name) @function.builtin)

; The value of an enum: center, horizontal | vertical
(property_definition
  (identifier) @constant.builtin)

(flags
  (identifier) @constant.builtin)

(pair
  value: (identifier) @constant.builtin)

(call
  (arguments
    (identifier) @constant.builtin))

; The ones that name an object
((property_definition
  (property_name) @_name
  (identifier) @variable)
  (#any-of? @_name
    "adjustment" "described-by" "error-message" "extra-menu" "flow-to" "group" "key-capture-widget"
    "labelled-by" "menu-model" "mnemonic-widget" "model" "popover" "stack" "view"))

; [end], [titlebar], [action response=ok]
(decorator
  [
    "["
    "]"
    (identifier)
  ] @attribute)

; The object the file defines, and the one of a row
((identifier) @variable.builtin
  (#any-of? @variable.builtin "item" "self" "template"))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

[
  (float)
  (version_number)
] @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "translation-domain"
  "using"
] @keyword.control.import

[
  "menu"
  "template"
] @keyword.storage.type

[
  "accessibility"
  "condition"
  "item"
  "items"
  "layout"
  "marks"
  "mime-types"
  "patterns"
  "responses"
  "section"
  "setters"
  "strings"
  "styles"
  "submenu"
  "suffixes"
  "widgets"
] @keyword

(menu_item
  "item" @keyword)

[
  "after"
  "as"
  "bidirectional"
  "bind"
  "bind-property"
  "expr"
  "inverted"
  "no-sync-create"
  "not-swapped"
  "swapped"
  "sync-create"
  "typeof"
] @keyword.operator

"try" @keyword.control.exception

[
  "destructive"
  "disabled"
  "suggested"
] @keyword.storage.modifier

; Signs
[
  "="
  "=>"
  "|"
] @operator

[
  ","
  "."
  ":"
  "::"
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
  "<"
  ">"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
