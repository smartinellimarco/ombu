; From nvim-treesitter (Apache-2.0).

(variable) @variable

((variable) @variable.builtin
  (#any-of? @variable.builtin "$_" "$this"))

[
  (pipe_variable)
  (scope_identifier)
] @variable.builtin

; A name alone is a constant
(identifier) @constant

((identifier) @type
  (#match? @type "^[A-Z][A-Za-z0-9_]*[a-z]"))

((identifier) @constant.builtin
  (#match? @constant.builtin "^__[A-Z]+__$"))

; Namespaces

(qualified_identifier
  (identifier) @namespace
  .
  "\\")

(qualified_identifier
  "namespace" @namespace)

(namespace_declaration
  name: (qualified_identifier
    (identifier) @namespace))

(use_statement
  (qualified_identifier
    (identifier) @namespace))

(use_clause
  (qualified_identifier
    (identifier) @type
    .))

(use_clause
  alias: (identifier) @type)

((use_statement
  (use_type) @_type
  (use_clause
    (qualified_identifier
      (identifier) @namespace
      .)))
  (#eq? @_type "namespace"))

((use_statement
  (use_type) @_type
  (use_clause
    alias: (identifier) @namespace))
  (#eq? @_type "namespace"))

((use_statement
  (use_type) @_type
  (use_clause
    (qualified_identifier
      (identifier) @function
      .)))
  (#eq? @_type "function"))

((use_statement
  (use_type) @_type
  (use_clause
    alias: (identifier) @function))
  (#eq? @_type "function"))

((use_statement
  (use_type) @_type
  (use_clause
    (qualified_identifier
      (identifier) @constant
      .)))
  (#eq? @_type "const"))

((use_statement
  (use_type) @_type
  (use_clause
    alias: (identifier) @constant))
  (#eq? @_type "const"))

((use_clause
  (use_type) @_type
  (qualified_identifier
    (identifier) @namespace
    .))
  (#eq? @_type "namespace"))

((use_clause
  (use_type) @_type
  alias: (identifier) @namespace)
  (#eq? @_type "namespace"))

((use_clause
  (use_type) @_type
  (qualified_identifier
    (identifier) @function
    .))
  (#eq? @_type "function"))

((use_clause
  (use_type) @_type
  alias: (identifier) @function)
  (#eq? @_type "function"))

((use_clause
  (use_type) @_type
  (qualified_identifier
    (identifier) @constant
    .))
  (#eq? @_type "const"))

((use_clause
  (use_type) @_type
  alias: (identifier) @constant)
  (#eq? @_type "const"))

; Types

[
  "array"
  "arraykey"
  "bool"
  "darray"
  "dict"
  "dynamic"
  "float"
  "int"
  "keyset"
  "mixed"
  "nonnull"
  "noreturn"
  "nothing"
  "num"
  "resource"
  "shape"
  "string"
  "tuple"
  "varray"
  "vec"
  "void"
  (array_type)
] @type.builtin

(type_specifier
  (qualified_identifier
    (identifier) @type
    .))

((type_specifier
  (qualified_identifier
    .
    (identifier) @type.builtin
    .))
  (#any-of? @type.builtin "AsyncGenerator"
    "AsyncIterator" "AsyncKeyedIterator" "Awaitable" "Container" "ImmMap" "ImmSet" "ImmVector"
    "Iterable" "Iterator" "KeyedContainer" "KeyedIterable" "KeyedIterator" "KeyedTraversable" "Map"
    "Pair" "Set" "Traversable" "Vector" "classname" "enumname" "this" "typename"))

(type_constant
  (qualified_identifier
    (identifier) @type
    .))

(type_constant
  (identifier) @type)

[
  (abstract_enum_class_declaration
    name: (identifier) @type)
  (alias_declaration
    (identifier) @type)
  (class_declaration
    name: (identifier) @type)
  (context_const_declaration
    name: (identifier) @type)
  (enum_class_declaration
    name: (identifier) @type)
  (enum_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (trait_declaration
    name: (identifier) @type)
  (type_const_declaration
    name: (identifier) @type)
]

(type_parameter
  name: (identifier) @type.parameter)

(capability
  (identifier) @type)

(scoped_identifier
  .
  (qualified_identifier
    (identifier) @type
    .))

(trait_select_clause
  (qualified_identifier
    (identifier) @type
    .))

(collection
  (qualified_identifier
    (identifier) @constructor
    .))

(new_expression
  "new"
  .
  (qualified_identifier
    (identifier) @constructor
    .))

; Members and parameters

(scoped_identifier
  "::"
  (variable) @variable.other.member)

(scoped_identifier
  "::"
  (identifier) @type.enum.variant)

((scoped_identifier
  "::"
  (identifier) @constant)
  (#match? @constant "^_*[A-Z][A-Z0-9_]*$"))

((scoped_identifier
  "::"
  (identifier) @keyword)
  (#eq? @keyword "class"))

(selection_expression
  selection_operator: _
  .
  (qualified_identifier
    (identifier) @variable.other.member))

(selection_expression
  selection_operator: _
  .
  (identifier) @variable.other.member)

(property_declarator
  name: (variable) @variable.other.member)

(parameter
  name: (variable) @variable.parameter)

(const_declarator
  name: (identifier) @constant)

(enumerator
  (identifier) @type.enum.variant)

(abstract_enum_class_declaration
  (type_specifier)
  .
  (identifier) @type.enum.variant
  .
  ";")

(enum_class_label
  (identifier) @type.enum.variant)

; Functions

(function_declaration
  name: (identifier) @function)

(method_declaration
  name: (identifier) @function.method)

((method_declaration
  name: (identifier) @constructor)
  (#eq? @constructor "__construct"))

(call_expression
  function: [
    (qualified_identifier
      (identifier) @function
      .)
    (variable) @function
  ])

(call_expression
  function: (scoped_identifier
    "::"
    (identifier) @function.method))

(call_expression
  function: (selection_expression
    selection_operator: _
    .
    [
      (identifier) @function.method
      (qualified_identifier
        (identifier) @function.method)
    ]))

(function_pointer
  (qualified_identifier
    (identifier) @function
    .))

(function_pointer
  (scoped_identifier
    "::"
    (identifier) @function.method))

(trait_alias_clause
  (identifier) @function.method)

(trait_select_clause
  "::"
  (identifier) @function.method)

((call_expression
  function: (qualified_identifier
    .
    (identifier) @function.builtin
    .))
  (#any-of? @function.builtin "exit"
    "fun" "idx" "idx_readonly" "inst_meth" "invariant" "invariant_violation" "meth_caller"
    "class_meth"))

; XHP

[
  (xhp_class_identifier)
  (xhp_identifier)
] @tag

(xhp_attribute
  (xhp_identifier) @attribute)

(xhp_class_attribute
  name: (xhp_identifier) @attribute)

(xhp_category_identifier) @label

(xhp_comment) @comment.block

[
  "attribute"
  "category"
  "children"
] @keyword.storage.type

; Literals

[
  (heredoc)
  (string)
] @string

(escape_sequence) @constant.character.escape

(prefixed_string
  prefix: (identifier) @string.special)

((prefixed_string
  prefix: (identifier) @_prefix
  (string) @string.regexp)
  (#eq? @_prefix "re"))

(expression_tree
  visitor: (identifier) @type)

(expression_tree
  "`" @punctuation.special)

(splice
  [
    "${"
    "}"
  ] @punctuation.special)

(embedded_braced_expression) @none

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "?as"
  "as"
  "is"
  "nameof"
  "new"
] @keyword.operator

[
  "async"
  "clone"
  "concurrent"
  "echo"
  "extends"
  "implements"
  "insteadof"
  "list"
  "print"
  "super"
  "unset"
  "using"
  "where"
  (async_modifier)
] @keyword

"function" @keyword.function

[
  "class"
  "ctx"
  "enum"
  "interface"
  "namespace"
  "newtype"
  "trait"
  "type"
] @keyword.storage.type

[
  "const"
  (abstract_modifier)
  (final_modifier)
  (inout_modifier)
  (readonly_modifier)
  (reify_modifier)
  (static_modifier)
  (visibility_modifier)
  (xhp_modifier)
] @keyword.storage.modifier

(abstract_enum_class_declaration
  "abstract" @keyword.storage.modifier)

[
  "await"
  (await_modifier)
] @keyword.control

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "default"
  "else"
  "elseif"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "while"
] @keyword.control.repeat

(foreach_statement
  "as" @keyword.control.repeat)

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

[
  "include"
  "include_once"
  "require"
  "require_once"
] @keyword.control.import

(trait_use_clause
  "use" @keyword)

(require_extends_clause
  "require" @keyword)

(require_implements_clause
  "require" @keyword)

(use_clause
  "use" @keyword)

(use_statement
  "use" @keyword.control.import)

(use_type) @keyword.control.import

(use_clause
  "as" @keyword.control.import)

[
  (hh_tag)
  (shebang)
] @keyword.directive

; Signs

[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "."
  "..."
  ".="
  "/"
  "/="
  "<"
  "<<"
  "<<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  "==="
  "==>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "?:"
  "??"
  "??="
  "@"
  "^"
  "^="
  "|"
  "|="
  "|>"
  "||"
  "~"
  (contravariant_modifier)
  (covariant_modifier)
  (like_modifier)
  (nullable_modifier)
  (open_modifier)
  (optional_modifier)
  (soft_modifier)
  (variadic_modifier)
] @operator

[
  "#"
  ","
  "->"
  ":"
  "::"
  ";"
  "=>"
  "?->"
  "\\"
] @punctuation.delimiter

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

(embedded_braced_expression
  [
    "{"
    "}"
  ] @punctuation.special)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  "/>"
  "</"
] @punctuation.bracket

(xhp_close
  ">" @punctuation.bracket)

(xhp_open
  [
    "<"
    ">"
  ] @punctuation.bracket)

(xhp_open_close
  "<" @punctuation.bracket)

; Attributes: <<__Memoize>>
(attribute_modifier
  [
    "<<"
    ">>"
  ] @attribute)

(attribute_modifier
  (qualified_identifier
    (identifier) @attribute))

(module_attribute
  [
    "<<"
    ">>"
  ] @attribute)

(module_attribute
  [
    (identifier) @attribute
    (qualified_identifier
      (identifier) @attribute)
  ])

[
  "@lateinit"
  "@required"
] @attribute

; $a->type: a word of the language is a name after an arrow
([
  "array"
  "arraykey"
  "bool"
  "clone"
  "darray"
  "dict"
  "dynamic"
  "float"
  "include"
  "include_once"
  "int"
  "keyset"
  "mixed"
  "namespace"
  "new"
  "newtype"
  "nonnull"
  "noreturn"
  "nothing"
  "num"
  "print"
  "require"
  "require_once"
  "resource"
  "shape"
  "string"
  "tuple"
  "type"
  "varray"
  "vec"
  "void"
] @variable.other.member
  (#has-parent? @variable.other.member "identifier"))
