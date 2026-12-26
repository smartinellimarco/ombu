; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types and the namespaces they are in
(symbol
  (symbol
    (identifier) @namespace))

(type
  (symbol
    (identifier) @type))

((type
  (symbol
    (identifier) @type.builtin))
  (#any-of? @type.builtin "bool"
    "char" "double" "float" "int" "int16" "int32" "int64" "int8" "long" "short" "size_t" "ssize_t" "string"
    "uchar" "uint" "uint16" "uint32" "uint64" "uint8" "ulong" "unichar" "ushort"))

(type
  "void" @type.builtin)

(unqualified_type
  (symbol
    (identifier) @type))

[
  (enum_declaration
    (symbol
      (identifier) @type))
  (errordomain_declaration
    (symbol
      (identifier) @type))
  (delegate_declaration
    (symbol
      (identifier) @type))
]

(object_creation_expression
  (type
    (symbol
      (identifier) @constructor)))

; new A.b (): what is before a name in lower case is the class
((object_creation_expression
  (type
    (symbol
      (symbol
        (identifier) @type)
      .
      (identifier) @constructor)))
  (#match? @constructor "^([a-z]|[A-Z0-9_]+$)"))

[
  (using_directive
    (symbol
      (identifier) @namespace))
  (namespace_declaration
    (symbol
      (identifier) @namespace))
]

(symbol
  "global::" @namespace)

(member_access_expression
  "global::" @namespace)

((member_access_expression
  .
  (identifier) @type)
  (#match? @type "^[A-Z][a-z]"))

; Members
(member_access_expression
  (_)
  (identifier) @variable.other.member)

[
  (field_declaration
    (identifier) @variable.other.member)
  (property_declaration
    (symbol
      (identifier) @variable.other.member))
  (signal_declaration
    (symbol
      (identifier) @variable.other.member))
]

(member_initializer
  .
  (identifier) @variable.other.member)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(constant_declaration
  (identifier) @constant)

[
  (enum_value
    .
    (identifier) @type.enum.variant)
  (errorcode
    .
    (identifier) @type.enum.variant)
]

; Functions
[
  (method_declaration
    (symbol
      (identifier) @function))
  (local_function_declaration
    (identifier) @function)
]

(method_declaration
  (symbol
    (symbol
      (identifier) @type)))

[
  (creation_method_declaration
    (symbol
      (identifier) @constructor))
  (destructor_declaration
    (identifier) @constructor)
]

(creation_method_declaration
  (symbol
    (symbol
      (identifier) @type)))

(method_call_expression
  .
  (member_access_expression
    .
    (identifier) @function))

(method_call_expression
  .
  (member_access_expression
    (_)
    (identifier) @function.method))

((method_call_expression
  .
  (member_access_expression
    .
    (identifier) @function.builtin))
  (#any-of? @function.builtin "assert"
    "assert_cmpint" "assert_cmpstr" "assert_not_reached" "critical" "debug" "error" "info" "message"
    "print" "printerr" "return_if_fail" "return_if_reached" "return_val_if_fail" "return_val_if_reached"
    "warn_if_fail" "warning"))

[
  (lambda_expression
    (identifier) @variable.parameter)
  (parameter
    (identifier) @variable.parameter)
]

[
  (base_access)
  (this_access)
  (value_access)
] @variable.builtin

; [CCode (cname = "x")]
(attribute
  (identifier) @attribute)

(attribute_argument
  (identifier) @variable.parameter)

; Literals
[
  (string)
  (template_string)
  (verbatim_string)
] @string

(regex) @string.regexp

[
  (escape_sequence)
  (string_formatter)
] @constant.character.escape

(template_string_expression
  [
    "$"
    "$("
  ] @punctuation.special)

(character) @constant.character

(integer) @constant.numeric.integer

(real) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "class"
  "const"
  "delegate"
  "enum"
  "errordomain"
  "interface"
  "namespace"
  "signal"
  "struct"
] @keyword.storage.type

"var" @keyword.storage.type

[
  (access_modifier)
  (constructor_declaration_modifier)
  (delegate_declaration_modifier)
  (member_declaration_modifier)
  (signal_declaration_modifier)
  (type_declaration_modifier)
  "abstract"
  "async"
  "dynamic"
  "extern"
  "inline"
  "internal"
  "out"
  "override"
  "owned"
  "params"
  "partial"
  "private"
  "protected"
  "public"
  "ref"
  "sealed"
  "static"
  "unowned"
  "virtual"
  "weak"
] @keyword.storage.modifier

[
  "construct"
  "default"
  "delete"
  "ensures"
  "get"
  "lock"
  "requires"
  "unlock"
  "set"
  "with"
] @keyword

[
  "case"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

(switch_section
  "default" @keyword.control.conditional)

[
  "do"
  "for"
  "foreach"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

[
  "break"
  "continue"
] @keyword.control.repeat

(foreach_statement
  "in" @keyword.control.repeat)

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "throws"
  "try"
] @keyword.control.exception

[
  "and"
  "as"
  "is"
  "new"
  "not"
  "or"
  "sizeof"
  "typeof"
] @keyword.operator

(in_expression
  "in" @keyword.operator)

"using" @keyword.control.import

[
  (elif_directive)
  (else_directive)
  (endif_directive)
  (if_directive)
] @keyword.directive

(if_directive
  "if" @keyword.directive)

(directive
  "#" @keyword.directive)

(shebang) @keyword.directive

(lambda_parameter
  (identifier) @variable.parameter)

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
  "?"
  "??"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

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
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(template_string_expression
  ")" @punctuation.special)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
