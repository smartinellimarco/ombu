; From nvim-treesitter (Apache-2.0).

(loname) @variable

; Types and modules
(caname) @type.enum.variant

((caname) @type.builtin
  (#any-of? @type.builtin "Bits16"
    "Bits32" "Bits64" "Bits8" "Bool" "Char" "Double" "IO" "Int" "Integer" "List" "Maybe" "Nat" "String"
    "Type" "Vect" "Void"))

((caname) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True"))

(module
  name: (caname) @namespace)

(module
  name: (qualified_caname
    (caname) @namespace))

(import
  module: (caname) @namespace)

(import
  module: (qualified_caname
    (caname) @namespace))

(import
  import_rename: (caname) @namespace)

(namespace
  name: (caname) @namespace)

(qualified_caname
  module_name: (caname) @namespace)

(qualified_loname
  module_name: (caname) @namespace)

(qualified_operator
  module_name: (caname) @namespace)


(data_name) @type

(record_name
  (caname) @type)

(interface_name
  (caname) @type)

(signature
  name: (caname) @type.enum.variant)

; What is in a signature is a type
(signature
  (exp_name
    (caname) @type))

(signature
  (exp_name
    (loname) @type.parameter))

(type_signature
  (exp_name
    (caname) @type))

(record_field
  (exp_name
    (caname) @type))

(implicit_record_field
  (caname) @type)

(type_var
  (exp_name
    (caname) @type))

(type_braces
  (exp_name
    (caname) @type))

(interface_head
  (exp_name
    (loname) @type.parameter))

(implementation_head
  (exp_name
    (caname) @type))

(constraints
  (exp_name
    (caname) @type))

; Members and parameters
(record_field
  (loname) @variable.other.member)

(exp_record_access
  field: (_) @variable.other.member)

(field_name) @variable.other.member

(patterns
  (pat_name
    (loname) @variable.parameter))

(lambda_args
  (pat_name
    (loname) @variable.parameter))

(type_var
  (loname) @variable.parameter)

(type_braces
  .
  (exp_name
    (loname) @variable.parameter))

(wildcard) @variable.builtin

(hole) @label

; Functions
(function
  (lhs
    (funvar
      subject: (loname) @function)))

(signature
  name: (loname) @function)

(rhs
  .
  (exp_name
    (loname) @function)
  .
  [
    (exp_name)
    (literal)
    (string)
    (exp_parens)
    (exp_list)
    (unit)
    (operator)
  ])

(exp_then
  .
  (exp_name
    (loname) @function)
  .
  (_))

(exp_else
  .
  (exp_name
    (loname) @function)
  .
  [
    (exp_name)
    (literal)
    (string)
    (exp_parens)
    (exp_list)
    (unit)
  ])

(statement
  .
  (exp_name
    (loname) @function)
  .
  (_))

(bind_exp
  .
  (exp_name
    (loname) @function)
  .
  (_))

(exp_parens
  .
  (exp_name
    (loname) @function)
  .
  [
    (exp_name)
    (literal)
    (string)
    (exp_parens)
    (exp_list)
    (unit)
  ])

(exp_ticked
  (exp_name
    (loname) @function))

; Literals
[
  (string)
  (pat_string)
  (raw_string)
  (triple_quote_string)
] @string

(char) @constant.character

(integer) @constant.numeric.integer

(number) @constant.numeric.float

(quantity) @keyword.storage.modifier

(unit) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^[{]-"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^[|][|][|]"))

(cpp) @keyword.directive

; Keywords
[
  "as"
  "constructor"
  "do"
  "in"
  "let"
  "mutual"
  "parameters"
  "rewrite"
  "using"
  (auto)
  (default)
  (external)
  (fixity)
  (forall)
  (impossible)
  (proof)
  (where)
  (with)
] @keyword

[
  "data"
  "implementation"
  "interface"
  "module"
  "namespace"
  "record"
] @keyword.storage.type

[
  (totality)
  (visibility)
] @keyword.storage.modifier

[
  "case"
  "else"
  "if"
  "of"
  "then"
] @keyword.control.conditional

"import" @keyword.control.import

[
  (pragma_MkWorld)
  (pragma_TTImpLit)
  (pragma_World)
  (pragma_allow_overloads)
  (pragma_ambiguity_depth)
  (pragma_auto_implicit_depth)
  (pragma_auto_lazy)
  (pragma_builtin)
  (pragma_cg)
  (pragma_charLit)
  (pragma_declsLit)
  (pragma_default)
  (pragma_defaulthint)
  (pragma_deprecate)
  (pragma_doubleLit)
  (pragma_export)
  (pragma_extern)
  (pragma_foreign)
  (pragma_foreign_impl)
  (pragma_globalhint)
  (pragma_hide)
  (pragma_hint)
  (pragma_inline)
  (pragma_integerLit)
  (pragma_language)
  (pragma_logging)
  (pragma_macro)
  (pragma_name)
  (pragma_nameLit)
  (pragma_nf_metavar_threshold)
  (pragma_noinline)
  (pragma_nomangle)
  (pragma_pair)
  (pragma_prefix_record_projections)
  (pragma_rewrite)
  (pragma_runElab)
  (pragma_search)
  (pragma_search_timeout)
  (pragma_spec)
  (pragma_start)
  (pragma_stringLit)
  (pragma_syntactic)
  (pragma_tcinline)
  (pragma_transform)
  (pragma_unbound_implicits)
  (pragma_unhide)
  (pragma_unsafe)
] @keyword.directive

; Signs
[
  "<-"
  "="
  "=>"
  "\\"
  "`"
  "|"
  (arrow_separator)
  (dot_operator)
  (double_star)
  (equal)
  (operator)
  (pat_at)
  (pat_op)
  (ticked_operator)
  (tuple_operator)
] @operator

[
  (colon)
  (comma)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "[<"
  "]"
  "{"
  "}"
] @punctuation.bracket
