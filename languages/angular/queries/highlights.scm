; inherits: _html
; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "$count"
    "$event" "$even" "$first" "$implicit" "$index" "$last" "$odd" "this"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "null" "undefined"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

; Attributes: #name, let-name, [name], (name), [(name)]
"let-" @keyword.storage.type

(template_reference
  "#" @punctuation.special)

(binding_name
  "@" @attribute)

(binding_name
  (identifier) @attribute)

(class_binding
  [
    (class_name)
    (identifier)
  ] @attribute)

(style_unit) @type.builtin

; Structural directives: *ngFor="let a of b; index as i"
(structural_directive
  "*" @keyword)

(structural_directive
  name: (identifier) @keyword)

((structural_directive
  "*" @keyword.control.conditional
  name: (identifier) @keyword.control.conditional)
  (#match? @keyword.control.conditional "^([*]|ng(If|Switch))"))

((structural_directive
  "*" @keyword.control.repeat
  name: (identifier) @keyword.control.repeat)
  (#match? @keyword.control.repeat "^([*]|ngFor|cdkVirtualFor)"))

(structural_key
  name: (identifier) @keyword)

((structural_key
  name: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "else" "then"))

((structural_key
  name: (identifier) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "of" "trackBy"))

; Members, parameters and functions
(member_expression
  property: (identifier) @variable.other.member)

(pair
  key: (identifier) @variable.other.member)

(arrow_function
  parameters: (identifier) @variable.parameter)

(arrow_function_parameters
  (identifier) @variable.parameter)

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#eq? @function.builtin "$any"))

(call_expression
  function: (member_expression
    property: (identifier) @function.method))

(pipe_call
  name: (identifier) @function)

; Literals
(string) @string

[
  "`"
  (template_chars)
] @string

(regular_expression) @string.regexp

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(duration) @constant.numeric.integer

; Blocks
[
  "@else"
  "@if"
  "@switch"
  "@case"
  "@default"
  "if"
] @keyword.control.conditional

[
  "@empty"
  "@for"
  "of"
  "track"
] @keyword.control.repeat

[
  "@defer"
  "@error"
  "@loading"
  "@placeholder"
] @keyword.control

[
  "after"
  "as"
  "hydrate"
  "minimum"
  "never"
  "on"
  "prefetch"
  "when"
] @keyword

(defer_trigger
  "on"
  (identifier) @constant.builtin)

(defer_trigger
  "on"
  (call_expression
    function: (identifier) @function.builtin))

[
  "@let"
  "let"
] @keyword.storage.type

(for_declaration
  "let" @keyword.control.repeat)

; Plurals: {count, plural, =0 {none} other {some}}
(icu_clause) @keyword.control.conditional

(icu_category) @constant

; Signs
[
  "in"
  "instanceof"
  "typeof"
  "void"
] @keyword.operator

[
  "!"
  "!="
  "!=="
  "%="
  "&&"
  "&&="
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "..."
  "/="
  "<="
  "=="
  "==="
  "=>"
  ">="
  "?"
  "??"
  "??="
  "|"
  "||"
  "||="
] @operator

(binary_expression
  operator: [
    "%"
    "*"
    "/"
    "<"
    ">"
  ] @operator)

[
  (assignment_expression
    "=" @operator)
  (for_variable
    "=" @operator)
  (let_statement
    "=" @operator)
  (structural_let
    "=" @operator)
]

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "[("
  ")]"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (event_binding
    [
      "'"
      "\""
      "''"
      "\"\""
    ] @punctuation.delimiter)
  (property_binding
    [
      "'"
      "\""
      "''"
      "\"\""
    ] @punctuation.delimiter)
  (structural_directive
    [
      "'"
      "\""
      "''"
      "\"\""
    ] @punctuation.delimiter)
  (two_way_binding
    [
      "'"
      "\""
      "''"
      "\"\""
    ] @punctuation.delimiter)
]

(template_substitution) @none

[
  "{{"
  "}}"
] @punctuation.special

(template_substitution
  [
    "${"
    "}"
  ] @punctuation.special)

(interpolation) @none
