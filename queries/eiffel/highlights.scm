; From Helix (MPL-2.0).

; Names
(identifier) @variable

(extended_feature_name
  (identifier) @function.method)

(feature_declaration
  (new_feature
    (extended_feature_name
      (identifier) @variable.other.member))
  .
  [
    (class_type)
    (explicit_value)
  ])

(entity_declaration_group
  (identifier) @variable)

(formal_arguments
  (entity_declaration_group
    (identifier) @variable.parameter))

[
  (creation_clause
    (identifier) @function.method)
  (constraint_creators
    (identifier) @function.method)
]

[
  (redefine
    (identifier) @function.method)
  (rename_pair
    (identifier) @function.method)
  (select
    (identifier) @function.method)
  (undefine
    (identifier) @function.method)
  (assigner_mark
    (identifier) @function.method)
  (conversion_procedure
    (identifier) @function.method)
  (conversion_query
    (identifier) @function.method)
]

; Called
(unqualified_call
  (identifier) @function
  (actuals))

[
  (creation
    (unqualified_call
      (identifier) @function.method))
  (creation_expression
    (unqualified_call
      (identifier) @function.method))
]

(call
  "."
  (unqualified_call
    (identifier) @variable.other.member))

(call
  "."
  (unqualified_call
    (identifier) @function.method
    (actuals)))

[
  (current)
  (result)
] @variable.builtin

(precursor
  "Precursor" @function.builtin)

(call_agent
  (agent_unqualified
    (identifier) @function.method))

; Types
(class_name) @type

((class_name) @type.builtin
  (#match? @type.builtin "^(ANY|ARRAY|BOOLEAN|CHARACTER(_8|_32)?|INTEGER(_8|_16|_32|_64)?|NATURAL(_8|_16|_32|_64)?|NONE|POINTER|PROCEDURE|FUNCTION|PREDICATE|REAL(_32|_64)?|STRING(_8|_32)?|TUPLE)$"
))

(formal_generic
  (class_name) @type.parameter)

; Keywords
[
  (attachment_mark)
  "attached"
  "detachable"
  "frozen"
  "like"
] @keyword.storage.modifier

[
  "class"
  "local"
] @keyword.storage.type

(class_declaration
  "end" @keyword.storage.type)

[
  "alias"
  "assign"
  "convert"
  "create"
  "export"
  "inherit"
  "note"
  "obsolete"
  "redefine"
  "rename"
  "select"
  "undefine"
] @keyword

(rename_pair
  "as" @keyword)

(feature_adaptation
  "end" @keyword)

[
  "agent"
  "feature"
] @keyword.function

[
  (routine_mark)
  "attribute"
  "deferred"
  "external"
] @keyword.function

(attribute_or_routine
  "end" @keyword.function)

(header_mark) @keyword.storage.modifier

(header_mark
  _ @keyword.storage.modifier)

(check
  [
    "check"
    "end"
  ] @keyword.control)

[
  "ensure"
  "invariant"
  "require"
  "rescue"
] @keyword.control.exception

(retry) @keyword.control.exception

[
  "debug"
  "old"
] @keyword

(conditional
  [
    "elseif"
    "end"
    "if"
  ] @keyword.control.conditional)

[
  (else_part
    "else" @keyword.control.conditional)
  (then_part
    "then" @keyword.control.conditional)
]

(conditional_expression
  [
    "elseif"
    "end"
    "if"
  ] @keyword.control.conditional)

[
  (else_part_expression
    "else" @keyword.control.conditional)
  (then_part_expression
    "then" @keyword.control.conditional)
]

[
  (multi_branch
    [
      "end"
      "inspect"
    ] @keyword.control.conditional)
  (multi_branch_expression
    [
      "end"
      "inspect"
    ] @keyword.control.conditional)
  (when_part
    [
      "then"
      "when"
    ] @keyword.control.conditional)
  (when_part_expression
    [
      "then"
      "when"
    ] @keyword.control.conditional)
]

(loop
  [
    "end"
    "⟲"
    "⟳"
  ] @keyword.control.repeat)

[
  (exit_condition
    "until" @keyword.control.repeat)
  (initialization
    "from" @keyword.control.repeat)
  (iteration
    [
      "across"
      "as"
    ] @keyword.control.repeat)
  (loop_body
    "loop" @keyword.control.repeat)
  (variant
    "variant" @keyword.control.repeat)
]

[
  (quantifier_loop
    [
      "∀"
      "∃"
    ] @keyword.control.repeat)
  (quantifier_loop_body
    [
      "all"
      "some"
    ] @keyword.control.repeat)
]

; Signs
[
  (binary_caret)
  (binary_comparison)
  (binary_mul_div)
  (binary_plus_minus)
  (comparison)
  (free_operator)
  (sign)
  (unary_plus_minus)
  "->"
  ":="
  "?="
] @operator

[
  (binary_and)
  (binary_implies)
  (binary_or)
  (unary_not)
] @keyword.operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Literals
[
  (basic_manifest_string)
  (verbatim_string)
] @string

(character_constant) @constant.character

(special_text) @constant.character.escape

(integer_constant) @constant.numeric.integer

(real_constant) @constant.numeric.float

(boolean_constant) @constant.builtin.boolean

(void) @constant.builtin

[
  (tag)
  (note_entry
    (tag))
] @label

(comment) @comment.line

(header_comment) @comment.line.documentation
