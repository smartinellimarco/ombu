; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(label) @variable

; let x = …, \(x : T) -> …
((let_binding
  label: (label) @type)
  (#match? @type "^[A-Z]"))

(lambda_expression
  label: (label) @variable.parameter)

[
  (record_literal_entry
    .
    (label) @variable.other.member)
  (record_type_entry
    .
    (label) @variable.other.member)
  (selector
    (label) @variable.other.member)
]

(union_type_entry
  .
  (label) @type.enum.variant)

((primitive_expression
  (identifier
    .
    (label) @type))
  (#match? @type "^[A-Z]"))

((selector
  (label) @type)
  (#match? @type "^[A-Z]"))

(de_bruijn_index) @operator

; What there always is
[
  (builtin)
  (builtin_function)
] @function.builtin

((builtin) @type.builtin
  (#any-of? @type.builtin "Bool"
    "Bytes" "Date" "Double" "Integer" "Kind" "List" "Natural" "Optional" "Sort" "Text" "Time" "TimeZone"
    "Type"))

((builtin) @constant.builtin
  (#any-of? @constant.builtin "None"))

; Literals
[
  (bytes_literal)
  (text_literal)
] @string

[
  (double_quote_escaped)
  (single_quote_escaped)
] @constant.character.escape

[
  (integer_literal)
  (natural_literal)
] @constant.numeric.integer

(double_literal) @constant.numeric.float

(temporal_literal) @constant.numeric

(boolean_literal) @constant.builtin.boolean

(empty_record_literal) @constant.builtin

; Imports: files, addresses and what the environment has
(local_import) @string.special.path

(http_import) @string.special.url

(import_hash) @string.special

(env_import) @keyword.control.import

(env_variable) @variable.builtin

[
  (missing_import)
  "using"
] @keyword.control.import

[
  (import_as_bytes)
  (import_as_location)
  (import_as_text)
] @type.builtin

; Keywords
"let" @keyword.storage.type

"in" @keyword

"assert" @keyword.control.exception

[
  "as"
  "with"
] @keyword.operator

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

; Signs
[
  (arrow_operator)
  (assert_operator)
  (assign_operator)
  (completion_operator)
  (forall_operator)
  (infix_operator)
  (lambda_operator)
  (question_mark)
] @operator

[
  ","
  "|"
  (selector_dot)
  (type_operator)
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

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

(line_comment) @comment.line

(block_comment) @comment.block
