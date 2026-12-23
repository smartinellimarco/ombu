; From Helix (MPL-2.0).

[
  (escaped_identifier)
  (identifier)
] @variable

(constructor_decl
  result_type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(function_decl
  result_type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(has_condition
  kind: [
    (escaped_identifier)
    (identifier)
  ] @type)

(parameter
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(shape_literal
  name: [
    (escaped_identifier)
    (identifier)
  ] @type)

(single_binding
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(style_typed_assignment
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(substance_type_decl
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(subtype_decl
  subtype: [
    (escaped_identifier)
    (identifier)
  ] @type)

(subtype_decl
  supertype: [
    (escaped_identifier)
    (identifier)
  ] @type)

(type_decl
  names: (identifier_list
    [
      (escaped_identifier)
      (identifier)
    ] @type))

(typed_assignment_stmt
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(typed_binding
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(value_decl
  type: [
    (escaped_identifier)
    (identifier)
  ] @type)

(call_expression
  function: [
    (escaped_identifier)
    (identifier)
  ] @function)

(call_expression
  function: (path
    [
      (escaped_identifier)
      (identifier)
    ] @function
    .))

(constructor_decl
  name: [
    (escaped_identifier)
    (identifier)
  ] @function)

(function_decl
  name: [
    (escaped_identifier)
    (identifier)
  ] @function)

(predicate_decl
  name: [
    (escaped_identifier)
    (identifier)
  ] @function)

(predicate_stmt
  name: [
    (escaped_identifier)
    (identifier)
  ] @function)

(parameter
  name: [
    (escaped_identifier)
    (identifier)
  ] @variable.parameter)

; What a style says of a shape
(property
  [
    (escaped_identifier)
    (identifier)
  ] @variable.other.member)

(path
  [
    (escaped_identifier)
    (identifier)
  ] @variable.other.member)

(path
  .
  [
    (escaped_identifier)
    (identifier)
  ] @variable)

(named_block
  name: [
    (escaped_identifier)
    (identifier)
  ] @label)

[
  "AutoLabel"
  "Label"
  "Let"
  "NoLabel"
  "collect"
  "delete"
  "encourage"
  "ensure"
  "into"
  "layer"
  "override"
  "with"
  "as"
  "All"
] @keyword

[
  "constraint"
  "constructor"
  "function"
  "notation"
  "predicate"
  "type"
  "value"
] @keyword.storage.type

(autolabel_stmt) @keyword

(has_condition
  "label" @keyword)

(listof_expression
  "from" @keyword.operator)

(autolabel_stmt
  (identifier_list
    [
      (escaped_identifier)
      (identifier)
    ] @variable))

[
  "for"
  "forall"
  "foreach"
] @keyword.control.repeat

(indexing_clause
  "in" @keyword.control.repeat)

[
  "ensure"
  "encourage"
] @keyword

(ensure_stmt
  "in" @keyword)

(encourage_stmt
  "in" @keyword)

"where" @keyword.control.conditional

[
  (binding_modifier)
  (predicate_modifier)
] @keyword.storage.modifier

[
  "above"
  "below"
  "has"
  "listof"
  "mod"
  "nameof"
  "not"
  "numberof"
  "then"
] @keyword.operator

; Literals
(string) @string

(latex) @markup.raw.inline

(number) @constant.numeric

(color_hex) @constant.numeric.integer

(boolean) @constant.builtin.boolean

(wildcard
  "?" @constant.builtin)

[
  "!"
  "!="
  "%"
  "&&"
  "'"
  "*"
  "+"
  "-"
  "./"
  ".*"
  "/"
  ":="
  "<"
  "<:"
  "<="
  "="
  "=="
  ">"
  ">="
  "^"
  "||"
  (arrow)
  (tilde)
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
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
