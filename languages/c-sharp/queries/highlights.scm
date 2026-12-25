; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Namespaces

(qualified_name
  qualifier: (identifier) @namespace)

(namespace_declaration
  name: (identifier) @namespace)

(namespace_declaration
  name: (qualified_name
    name: (identifier) @namespace))

(file_scoped_namespace_declaration
  name: (identifier) @namespace)

(file_scoped_namespace_declaration
  name: (qualified_name
    name: (identifier) @namespace))

(using_directive
  (identifier) @namespace)

(using_directive
  (qualified_name
    name: (identifier) @namespace))

(using_directive
  "static"
  (qualified_name
    name: (identifier) @type))

(using_directive
  name: (identifier) @type)

(using_directive
  name: (_)
  (qualified_name
    name: (identifier) @type))

(alias_qualified_name
  alias: (identifier) @namespace)

(extern_alias_directive
  name: (identifier) @namespace)

; Types

(class_declaration
  name: (identifier) @type)

(delegate_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(record_declaration
  name: (identifier) @type)

(struct_declaration
  name: (identifier) @type)

(union_declaration
  name: (identifier) @type)

(_
  type: [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(_
  returns: [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(base_list
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(type_argument_list
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(typeof_expression
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(as_expression
  right: [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(is_expression
  right: [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(explicit_interface_specifier
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(union_case_list
  [
    (identifier) @type
    (generic_name
      (identifier) @type)
    (qualified_name
      name: [
        (identifier) @type
        (generic_name
          (identifier) @type)
      ])
  ])

(type_parameter
  name: (identifier) @type.parameter)

(type_parameter_constraints_clause
  .
  (identifier) @type.parameter)

(predefined_type) @type.builtin

(implicit_type) @type.builtin

(enum_member_declaration
  name: (identifier) @type.enum.variant)

(attribute
  name: (identifier) @attribute)

(attribute
  name: (qualified_name
    name: (identifier) @attribute))

(attribute_argument
  name: (identifier) @variable.other.member)

(attribute_target_specifier) @keyword

(global_attribute
  [
    "assembly"
    "module"
  ] @keyword)

; Members

(field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @variable.other.member)))

(event_field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @variable.other.member)))

(event_declaration
  name: (identifier) @variable.other.member)

(property_declaration
  name: (identifier) @variable.other.member)

(member_access_expression
  name: (identifier) @variable.other.member)

(member_binding_expression
  name: (identifier) @variable.other.member)

(initializer_expression
  (assignment_expression
    left: (identifier) @variable.other.member))

(with_initializer
  .
  (identifier) @variable.other.member)

(anonymous_object_creation_expression
  (identifier) @variable.other.member
  "=")

(subpattern
  (identifier) @variable.other.member
  ":")

(tuple_element
  name: (identifier) @variable.other.member)

; Parameters

(parameter
  name: (identifier) @variable.parameter)

(parameter_list
  name: (identifier) @variable.parameter)

(bracketed_parameter_list
  name: (identifier) @variable.parameter)

(receiver_parameter
  name: (identifier) @variable.parameter)

(implicit_parameter) @variable.parameter

(argument
  name: (identifier) @variable.parameter)

((identifier) @variable.builtin
  (#eq? @variable.builtin "value")
  (#has-ancestor? @variable.builtin "accessor_declaration"))

; Functions

(method_declaration
  name: (identifier) @function.method)

(local_function_statement
  name: (identifier) @function)

(constructor_declaration
  name: (identifier) @constructor)

(destructor_declaration
  name: (identifier) @constructor)

(object_creation_expression
  type: [
    (identifier) @constructor
    (generic_name
      (identifier) @constructor)
    (qualified_name
      name: [
        (identifier) @constructor
        (generic_name
          (identifier) @constructor)
      ])
  ])

(invocation_expression
  function: [
    (identifier) @function
    (generic_name
      (identifier) @function)
  ])

(invocation_expression
  function: (member_access_expression
    name: [
      (identifier) @function.method
      (generic_name
        (identifier) @function.method)
    ]))

(invocation_expression
  function: (conditional_access_expression
    (member_binding_expression
      name: [
        (identifier) @function.method
        (generic_name
          (identifier) @function.method)
      ])))

((invocation_expression
  function: (identifier) @keyword.operator)
  (#eq? @keyword.operator "nameof"))

(goto_statement
  (identifier) @label)

(labeled_statement
  .
  (identifier) @label)

; Literals

(integer_literal) @constant.numeric.integer

(real_literal) @constant.numeric.float

(character_literal) @constant.character

[
  (interpolated_string_expression)
  (raw_string_literal)
  (string_literal)
  (verbatim_string_literal)
] @string

(escape_sequence) @constant.character.escape

(boolean_literal) @constant.builtin.boolean

(null_literal) @constant.builtin

(discard) @variable.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

(documentation_comment) @comment.line.documentation

; Keywords

[
  "add"
  "alias"
  "ascending"
  "by"
  "checked"
  "default"
  "descending"
  "equals"
  "extern"
  "fixed"
  "from"
  "get"
  "global"
  "goto"
  "group"
  "init"
  "into"
  "join"
  "let"
  "lock"
  "notnull"
  "on"
  "orderby"
  "remove"
  "select"
  "set"
  "unchecked"
  "unmanaged"
  "unsafe"
  "where"
  "with"
] @keyword

[
  "class"
  "delegate"
  "enum"
  "event"
  "extension"
  "interface"
  "namespace"
  "record"
  "struct"
  "union"
] @keyword.storage.type

[
  "explicit"
  "implicit"
  "in"
  "out"
  "params"
  "readonly"
  "ref"
  "scoped"
  "static"
  (modifier)
] @keyword.storage.modifier

"operator" @keyword.function

"await" @keyword.control

[
  "__makeref"
  "__reftype"
  "__refvalue"
  "and"
  "as"
  "is"
  "new"
  "not"
  "or"
  "sizeof"
  "stackalloc"
  "typeof"
] @keyword.operator

[
  "base"
  "this"
] @variable.builtin

"using" @keyword.control.import

(using_statement
  "using" @keyword)

[
  "case"
  "else"
  "if"
  "switch"
  "when"
] @keyword.control.conditional

(switch_section
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "while"
] @keyword.control.repeat

(foreach_statement
  "in" @keyword.control.repeat)

(from_clause
  "in" @keyword)

(join_clause
  "in" @keyword)

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

[
  (preproc_define)
  (preproc_else)
  (preproc_endif)
  (preproc_endregion)
  (preproc_error)
  (preproc_if)
  (preproc_line)
  (preproc_nullable)
  (preproc_pragma)
  (preproc_region)
  (preproc_undef)
  (preproc_warning)
  (shebang_directive)
] @keyword.directive

(preproc_arg) @string

(preproc_define
  (preproc_arg) @constant)

(preproc_undef
  (preproc_arg) @constant)

(preproc_if
  condition: (identifier) @constant)

; Signs

[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

(conditional_expression
  ":" @operator)

[
  ","
  "."
  ":"
  "::"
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

(type_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(interpolation_brace) @punctuation.special
