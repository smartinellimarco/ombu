; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(expression
  (simple_identifier) @variable)

; Types
(builtin_type_identifier) @type.builtin

(user_type_identifier) @type

(enum_block
  (user_type_identifier) @type.enum.variant)

; Members and parameters
(property
  name: (simple_identifier) @variable.other.member)

(property_assignment
  property: (simple_identifier) @variable.other.member)

(binding_alias
  name: (simple_identifier) @variable.other.member)

(changed_event
  property: (simple_identifier) @variable.other.member)

(struct_field_definition
  name: (simple_identifier) @variable.other.member)

(anon_struct_assignment
  member: (simple_identifier) @variable.other.member)

(member_access
  member: (expression
    (simple_identifier) @variable.other.member))

(typed_identifier
  name: (simple_identifier) @variable.parameter)

(simple_indexed_identifier
  (simple_identifier) @variable)

(let_statement
  name: (simple_identifier) @variable)

(component
  id: (simple_identifier) @variable)

(state_definition
  name: (simple_identifier) @label)

; Functions
(function_definition
  name: (simple_identifier) @function)

(function_declaration
  name: (simple_identifier) @function)

(callback
  name: (simple_identifier) @function)

(callback_alias
  name: (simple_identifier) @function)

(callback_event
  name: (simple_identifier) @function)

(function_call
  name: (simple_identifier) @function)

(member_access
  member: (expression
    (function_call
      name: (simple_identifier) @function.method)))

((function_call
  name: (simple_identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "acos" "animation-tick" "asin" "atan" "atan2" "ceil" "clamp" "cos" "debug" "exp" "floor" "hsv" "ln"
    "log" "max" "min" "mod" "oklch" "pow" "rgb" "rgba" "round" "sign" "sin" "sqrt" "tan"))

; What the compiler gives
(reference_identifier) @variable.builtin

[
  (conic_gradient_identifier)
  (linear_gradient_identifier)
  (radial_gradient_identifier)
] @function.macro

[
  "@image-url"
  "@keys"
  "@markdown"
  "@tr"
] @function.macro

(children_identifier) @function.macro

"@rust-attr" @attribute

(radial_gradient_kind) @constant.builtin

(easing_kind_identifier) @constant.builtin

(keys
  (simple_identifier) @constant)

; Literals
(string_value) @string

(escape_sequence) @constant.character.escape

(escape_sequence
  (expression
    (simple_identifier) @variable))

(escape_sequence
  [
    "\\{"
    "}"
  ] @punctuation.special)

(color_value) @constant.numeric

(int_value) @constant.numeric.integer

[
  (angle_value)
  (duration_value)
  (float_value)
  (length_value)
  (percent_value)
  (physical_length_value)
  (relative_font_size_value)
] @constant.numeric.float

(bool_value) @constant.builtin.boolean

(line_comment) @comment.line

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))

(block_comment) @comment.block

; Keywords
(animate_option_identifier) @variable.other.member

[
  "animate"
  "states"
  "transitions"
] @keyword

[
  "callback"
  "changed"
  "function"
] @keyword.function

[
  "component"
  "enum"
  "slot"
  "global"
  "interface"
  "let"
  "property"
  "struct"
] @keyword.storage.type

[
  "implement"
  "inherits"
  (function_visibility)
  (property_visibility)
  (purity)
] @keyword.storage.modifier

[
  (shadowable)
  (testable)
  "@deprecated"
] @attribute

(slot_declaration
  name: (_) @variable.other.member)

(slot_assignment
  name: (_) @variable.other.member)

(slot_forwarding
  name: (_) @variable.other.member)

(closure_expression
  argument: (_) @variable.parameter)

(wildcard_match_case
  "*" @operator)

[
  "else"
  "match"
  "if"
  "when"
] @keyword.control.conditional

"for" @keyword.control.repeat

(for_loop
  "in" @keyword.control.repeat)

(in_out_transition
  [
    "in"
    "in-out"
    "out"
  ] @keyword)

(gradient_call
  [
    "at"
    "from"
  ] @keyword)

"return" @keyword.control.return

[
  "export"
  "from"
  "import"
] @keyword.control.import

(import_type
  "as" @keyword.control.import)

(export_type
  "as" @keyword.control.import)

(gradient_call
  "from" @keyword)

; Signs
[
  "->"
  ":="
  "<=>"
  "=>"
  (add_prec_operator)
  (assignment_prec_operator)
  (comparison_operator)
  (logical_and)
  (logical_or)
  (mult_prec_operator)
  (unary_prec_operator)
] @operator

(keys
  "+" @operator)

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

":" @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(property
  [
    "<"
    ">"
  ] @punctuation.bracket)

(escape_sequence
  [
    "\\{"
    "}"
  ] @punctuation.special)
