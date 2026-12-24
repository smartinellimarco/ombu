; inherits: java

; What a fact has. The names that a rule gives are in `locals`
((identifier) @variable.other.member
  (#has-ancestor? @variable.other.member "constraints" "path_step")
  (#not-has-parent? @variable.other.member "method_invocation")
  (#not-match? @variable.other.member "^([$]|[A-Z])")
  (#is-not? local))

((method_invocation
  object: (identifier) @variable.other.member)
  (#has-ancestor? @variable.other.member "constraints" "path_step")
  (#not-match? @variable.other.member "^([$]|[A-Z])")
  (#is-not? local))

; There 'a' is a string too
((character_literal) @string
  (#has-ancestor? @string "constraints" "path_step"))

(modify_statement
  (assignment_expression
    left: (identifier) @variable.other.member))

(path_step
  name: (identifier) @variable.other.member)

(type_field
  name: (identifier) @variable.other.member)

(parameter
  name: (identifier) @variable.parameter)

(template_parameter
  name: (identifier) @variable.parameter)

(placeholder
  name: (identifier) @variable.parameter)

(placeholder
  [
    "@{"
    "}"
  ] @punctuation.special)

(type_declaration
  name: (identifier) @type)

(type_declaration
  name: (scoped_identifier
    name: (identifier) @type))

(type_declaration
  "entry-point"
  name: (identifier) @label)

(type_declaration
  "window"
  name: (identifier) @label)

(source
  "entry-point"
  .
  [
    (identifier) @label
    (string_literal) @label
  ])

(source
  window: (identifier) @label)

(window
  name: (identifier) @function.builtin)

(unit_declaration
  (identifier) @type)

; Rules, queries and functions
(rule_declaration
  [
    name: (_) @function
    parent: (_) @function
  ])

(query_declaration
  name: (_) @function)

(template
  name: (_) @function)

(function_declaration
  name: (identifier) @function)

(import_declaration
  "function"
  (scoped_identifier
    name: (identifier) @function))

(import_declaration
  alias: (identifier) @function)

(method_invocation
  !object
  name: (identifier) @function)

(modify_statement
  (method_invocation
    !object
    name: (identifier) @function.method))

((method_invocation
  !object
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "average" "collectList" "collectSet" "count" "delete" "eval" "insert" "insertLogical" "max" "min"
    "retract" "sum" "update"))

(named_branch
  name: (identifier) @label)

(consequence
  name: (identifier) @label)

((identifier) @variable.builtin
  (#any-of? @variable.builtin "drools" "kcontext"))

; Words
[
  "declare"
  "global"
  "trait"
  "type"
  "unit"
] @keyword.storage.type

(type_declaration
  "enum" @keyword.storage.type)

[
  "function"
  "query"
  "rule"
] @keyword.function

(import_declaration
  [
    "acc"
    "accumulate"
    "function"
    "static"
  ] @keyword.control.import)

[
  "attributes"
  "end"
  "header"
  "template"
  "then"
  "when"
] @keyword

(type_declaration
  "end" @keyword.storage.type)

(query_declaration
  "end" @keyword.function)

(rule_declaration
  "end" @keyword.function)

(attribute
  name: _ @attribute)

[
  (accumulate_block
    name: _ @keyword)
  "acc"
  "accumulate"
  "collect"
  "entry-point"
  "from"
  "groupby"
  "modify"
  "over"
  "window"
] @keyword

(import_declaration
  [
    "acc"
    "accumulate"
  ] @keyword.control.import)

(eval_condition
  "eval" @function.builtin)

(named_branch
  [
    "break"
    "do"
  ] @keyword.control)

[
  "after"
  "and"
  "before"
  "coincides"
  "contains"
  "during"
  "excludes"
  "exists"
  "finishedby"
  "finishes"
  "forall"
  "in"
  "includes"
  "isA"
  "matches"
  "meets"
  "memberOf"
  "metby"
  "not"
  "or"
  "overlappedby"
  "overlaps"
  "soundslike"
  "startedby"
  "starts"
  "str"
  (custom_operator)
  (negated_operator)
] @keyword.operator




(timer) @string.special

(timer
  [
    "("
    ")"
  ] @punctuation.bracket)

; Literals
[
  (big_number_literal)
  (duration_literal)
] @constant.numeric

(template_condition) @string.special

; Signs
[
  "!."
  "#"
  "-*"
  "/"
  ":="
  "?/"
] @operator

(fact_pattern
  "?" @operator)

(conditional_branch
  "else" @keyword.control.conditional)
