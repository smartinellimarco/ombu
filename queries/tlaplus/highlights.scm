; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (identifier_ref)
] @variable

; Modules
(module
  name: (_) @namespace)

(extends
  (identifier_ref) @namespace)

(instance
  (identifier_ref) @namespace)

(module_definition
  name: (_) @namespace)

(prefixed_op
  prefix: (subexpr_prefix
    (subexpr_component
      (identifier_ref) @namespace)))

; State and constants
(constant_declaration
  (identifier) @constant)

(constant_declaration
  (operator_declaration
    name: (_) @constant))

(variable_declaration
  (identifier) @variable.other.member)

(pcal_var_decl
  (identifier) @variable.other.member)

(record_literal
  (identifier) @variable.other.member)

(set_of_records
  (identifier) @variable.other.member)

(record_value
  (_)
  (identifier_ref) @variable.other.member)

(except_update_record_field
  (identifier_ref) @variable.other.member)

; Operators and functions
(operator_definition
  name: (identifier) @function)

(operator_definition
  name: (_
    (_) @operator))

(function_definition
  name: (identifier) @function)

(recursive_declaration
  (identifier) @function)

(recursive_declaration
  (operator_declaration
    name: (identifier) @function))

(bound_op
  name: (identifier_ref) @function)

(function_evaluation
  .
  (identifier_ref) @function)

(theorem
  name: (identifier) @constant)

(assumption
  name: (identifier) @constant)

(substitution
  (identifier_ref) @constant
  (gets))

; Parameters
[
  (choose
    (identifier) @variable.parameter)
  (lambda
    (identifier) @variable.parameter)
  (module_definition
    parameter: (identifier) @variable.parameter)
  (new
    (identifier) @variable.parameter)
  (operator_definition
    parameter: (identifier) @variable.parameter)
  (pick_proof_step
    (identifier) @variable.parameter)
  (quantifier_bound
    (identifier) @variable.parameter)
  (quantifier_bound
    (tuple_of_identifiers
      (identifier) @variable.parameter))
  (take_proof_step
    (identifier) @variable.parameter)
  (unbounded_quantification
    (identifier) @variable.parameter)
]

[
  (module_definition
    parameter: (operator_declaration
      name: (_) @variable.parameter))
  (new
    (operator_declaration
      name: (_) @variable.parameter))
  (operator_definition
    parameter: (operator_declaration
      name: (_) @variable.parameter))
  (choose
    (tuple_of_identifiers
      (identifier) @variable.parameter))
]

(placeholder) @variable.builtin

(prev_func_val) @variable.builtin

; Keywords
[
  "MODULE"
  "EXTENDS"
  "INSTANCE"
  "WITH"
] @keyword.control.import

[
  "CONSTANT"
  "CONSTANTS"
  "VARIABLE"
  "VARIABLES"
  "RECURSIVE"
  "variable"
  "variables"
] @keyword.storage.type

[
  "LOCAL"
  "fair"
] @keyword.storage.modifier

(fair) @keyword.storage.modifier

[
  "ASSUME"
  "ASSUMPTION"
  "AXIOM"
  "COROLLARY"
  "LEMMA"
  "PROPOSITION"
  "THEOREM"
  "LET"
  "IN"
] @keyword

[
  "ACTION"
  "BY"
  "DEF"
  "DEFINE"
  "DEFS"
  "HAVE"
  "HIDE"
  "NEW"
  "ONLY"
  "PICK"
  "PROOF"
  "PROVE"
  "QED"
  "STATE"
  "SUFFICES"
  "TAKE"
  "TEMPORAL"
  "USE"
  "WITNESS"
] @keyword

[
  "OBVIOUS"
  "OMITTED"
] @keyword

[
  "CASE"
  "ELSE"
  "IF"
  "OTHER"
  "THEN"
] @keyword.control.conditional

[
  "CHOOSE"
  "EXCEPT"
  "SF_"
  "WF_"
] @keyword.operator

"LAMBDA" @keyword.function

; PlusCal
[
  (pcal_algorithm_start)
  "algorithm"
  "define"
  "macro"
  "procedure"
  "process"
] @keyword.function

(pcal_algorithm
  "end" @keyword.function)

(pcal_definitions
  "end" @keyword.function)

(pcal_macro
  "end" @keyword.function)

(pcal_procedure
  "end" @keyword.function)

(pcal_process
  "end" @keyword.function)

"begin" @keyword

[
  (pcal_while
    [
      "do"
      "while"
    ] @keyword.control.repeat)
  (pcal_while
    (pcal_end_while) @keyword.control.repeat)
]

[
  "else"
  "elsif"
  "if"
  "then"
  "either"
  "or"
  (pcal_end_either)
  (pcal_end_if)
] @keyword.control.conditional

(pcal_with
  [
    "do"
    "with"
  ] @keyword)

(pcal_end_with) @keyword

[
  "assert"
  "await"
  "call"
  "goto"
  "print"
  "when"
  (pcal_skip)
] @keyword.control

(pcal_return) @keyword.control.return

(pcal_algorithm
  name: (identifier) @namespace)

(pcal_macro_decl
  name: (identifier) @function.macro)

(pcal_macro_call
  name: (_) @function.macro)

(pcal_proc_decl
  name: (identifier) @function)

(pcal_proc_call
  (identifier) @function)

(pcal_process
  name: (identifier) @function)

(pcal_macro_decl
  parameter: (identifier) @variable.parameter)

(pcal_proc_decl
  (pcal_proc_var_decl
    (identifier) @variable.parameter))

(pcal_proc_var_decls
  (pcal_proc_var_decl
    (identifier) @variable))

(pcal_with
  (identifier) @variable.parameter)

(pcal_algorithm_body
  label: (identifier) @label)

(_
  label: (identifier) @label)

(label
  name: (_) @label)

(pcal_goto
  (identifier) @label)

; Proof steps
(proof_step_id
  [
    (level)
    (name)
  ] @label)

(proof_step_ref
  [
    (level)
    (name)
  ] @label)

(proof_step_id
  [
    "<"
    ">"
  ] @punctuation.bracket)

(proof_step_ref
  [
    "<"
    ">"
  ] @punctuation.bracket)

; Literals
(boolean) @constant.builtin.boolean

[
  (boolean_set)
  (int_number_set)
  (nat_number_set)
  (real_number_set)
  (string_set)
] @type.builtin

(nat_number) @constant.numeric.integer

(real_number) @constant.numeric.float

[
  (binary_number)
  (hex_number)
  (octal_number)
] @constant.numeric.integer

(string) @string

(escape_char) @constant.character.escape

; Signs
(bound_infix_op
  symbol: (_) @operator)

(bound_nonfix_op
  symbol: (_) @operator)

(bound_postfix_op
  symbol: (_) @operator)

(bound_prefix_op
  symbol: (_) @operator)

[
  (infix_op_symbol)
  (postfix_op_symbol)
  (prefix_op_symbol)
] @operator

[
  (domain)
  (enabled)
  (powerset)
  (unchanged)
  (union)
] @keyword.operator

[
  (all_map_to)
  (assign)
  (case_arrow)
  (case_box)
  (def_eq)
  (exists)
  (forall)
  (gets)
  (label_as)
  (maps_to)
  (set_in)
  (temporal_exists)
  (temporal_forall)
] @operator

[
  (bullet_conj)
  (bullet_disj)
] @operator

(except_update
  [
    "!"
    "="
  ] @operator)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(subexpr_prefix
  "!" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "]_"
  "{"
  "}"
  (langle_bracket)
  (rangle_bracket)
  (rangle_bracket_sub)
] @punctuation.bracket

[
  (double_line)
  (header_line)
  (single_line)
] @punctuation.special

; Comments
(comment) @comment.line

[
  (block_comment_text)
  (extramodular_text)
] @comment.block

(block_comment
  [
    "(*"
    "*)"
  ] @comment.block)
