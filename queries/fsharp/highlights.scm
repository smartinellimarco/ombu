; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Modules and types
(import_decl
  (long_identifier
    (identifier) @namespace))

(namespace
  name: (long_identifier
    (identifier) @namespace))

(named_module
  name: (long_identifier
    (identifier) @namespace))

(module_defn
  (identifier) @namespace)

(module_abbrev
  (identifier) @namespace)

(module_abbrev
  (long_identifier
    (identifier) @namespace))

(type_name
  type_name: (identifier) @type)

(type_name
  type_name: (long_identifier
    (identifier) @type
    .))

(simple_type
  (long_identifier
    (identifier) @namespace))

(simple_type
  (long_identifier
    (identifier) @type
    .))

(generic_type
  (long_identifier
    (identifier) @type
    .))

(postfix_type
  (long_identifier
    (identifier) @type
    .))

(atomic_type
  (long_identifier
    (identifier) @type
    .))

((simple_type
  (long_identifier
    .
    (identifier) @type.builtin
    .))
  (#any-of? @type.builtin "bool"
    "byte" "char" "decimal" "double" "exn" "float" "float32" "int" "int16" "int32" "int64" "list"
    "nativeint" "obj" "option" "sbyte" "seq" "single" "string" "uint" "uint16" "uint32" "uint64" "uint8"
    "unativeint" "unit" "voption"))

((postfix_type
  (long_identifier
    .
    (identifier) @type.builtin
    .))
  (#any-of? @type.builtin "array" "list" "option" "ref" "seq" "voption"))

(type_argument) @type.parameter

(type_argument
  (identifier) @type.parameter)

(exception_definition
  exception_name: (long_identifier
    (identifier) @type))

(union_type_case
  (identifier) @type.enum.variant)

(enum_type_case
  (identifier) @type.enum.variant)

(attribute
  (simple_type
    (long_identifier
      (identifier) @attribute)))

(attribute
  target: (identifier) @attribute)

(attributes
  [
    "[<"
    ">]"
  ] @attribute)

; Members
((long_identifier
  .
  (identifier) @namespace
  (identifier))
  (#match? @namespace "^[A-Z]"))

(long_identifier_or_op
  (long_identifier
    (identifier)
    (identifier) @variable.other.member
    .))

(dot_expression
  field: (long_identifier_or_op
    (identifier) @variable.other.member))

(dot_expression
  field: (long_identifier_or_op
    (long_identifier
      (identifier) @variable.other.member)))

(record_field
  (identifier) @variable.other.member)

(union_type_field
  (identifier) @variable.other.member)

(field_initializer
  field: (long_identifier
    (identifier) @variable.other.member))

(field_pattern
  (long_identifier
    (identifier) @variable.other.member))

(named_field
  (identifier) @variable.other.member)

; Patterns: a name in capitals is a case of a union
((identifier_pattern
  (long_identifier_or_op
    (identifier) @type.enum.variant))
  (#match? @type.enum.variant "^[A-Z]"))

((identifier_pattern
  (long_identifier_or_op
    (long_identifier
      (identifier) @type.enum.variant
      .)))
  (#match? @type.enum.variant "^[A-Z]"))

((long_identifier_or_op
  (identifier) @type.enum.variant)
  (#any-of? @type.enum.variant "Error" "None" "Ok" "Some" "ValueNone" "ValueSome"))

; Parameters
(argument_patterns
  (long_identifier
    (identifier) @variable.parameter))

(argument_patterns
  (typed_pattern
    (identifier_pattern
      (long_identifier_or_op
        (identifier) @variable.parameter))))

(primary_constr_args
  (typed_pattern
    (identifier_pattern
      (long_identifier_or_op
        (identifier) @variable.parameter))))

(method_or_prop_defn
  args: (identifier_pattern
    (long_identifier_or_op
      (identifier) @variable.parameter)))

(method_or_prop_defn
  args: (paren_pattern
    (typed_pattern
      (identifier_pattern
        (long_identifier_or_op
          (identifier) @variable.parameter)))))

(argument_name_spec
  name: (identifier) @variable.parameter)

; Functions
(function_declaration_left
  .
  (identifier) @function)

(function_declaration_left
  (op_identifier) @function)

(active_pattern_op_name) @type.enum.variant

(member_signature
  .
  (identifier) @function.method)

(method_or_prop_defn
  name: (property_or_ident
    .
    (identifier) @function.method
    .))

(property_or_ident
  instance: (identifier) @variable.builtin
  method: (identifier) @function.method)

(application_expression
  .
  (long_identifier_or_op
    (identifier) @function))

(application_expression
  .
  (long_identifier_or_op
    (long_identifier
      (identifier) @function
      .)))

(application_expression
  .
  (dot_expression
    field: (long_identifier_or_op
      (identifier) @function)))

(application_expression
  .
  (dot_expression
    field: (long_identifier_or_op
      (long_identifier
        (identifier) @function
        .))))

(application_expression
  .
  (typed_expression
    .
    (long_identifier_or_op
      (identifier) @function)))

(application_expression
  .
  (typed_expression
    .
    (long_identifier_or_op
      (long_identifier
        (identifier) @function
        .))))

((application_expression
  .
  (long_identifier_or_op
    (identifier) @constructor))
  (#match? @constructor "^[A-Z]"))

((application_expression
  .
  (long_identifier_or_op
    (identifier) @type.enum.variant))
  (#any-of? @type.enum.variant "Error" "Ok" "Some" "ValueSome"))

; a |> f
((infix_expression
  (_)
  (infix_op) @_operator
  (long_identifier_or_op
    (identifier) @function))
  (#any-of? @_operator "|>" ">>" "||>"))

((infix_expression
  (_)
  (infix_op) @_operator
  (long_identifier_or_op
    (long_identifier
      (identifier) @function
      .)))
  (#any-of? @_operator "|>" ">>" "||>"))

(ce_expression
  .
  (long_identifier_or_op
    (identifier) @function.macro))

; Literals
[
  (string)
  (triple_quoted_string)
  (verbatim_string)
  (bytearray)
  (verbatim_bytearray)
] @string

(char) @constant.character

[
  (xint)
  (int)
  (byte)
  (sbyte)
  (int16)
  (uint16)
  (int32)
  (uint32)
  (int64)
  (uint64)
  (nativeint)
  (unativeint)
  (bignum)
] @constant.numeric.integer

[
  (ieee32)
  (ieee64)
  (float)
  (decimal)
] @constant.numeric.float

(bool) @constant.builtin.boolean

[
  (unit)
  "null"
] @constant.builtin

(wildcard_pattern) @variable.builtin

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "base"))

(line_comment) @comment.line

(block_comment) @comment.block

(xml_doc) @comment.line.documentation

[
  (compiler_directive_decl)
  (preproc_line)
] @keyword.directive

(fsi_directive_decl
  [
    "#I"
    "#load"
    "#r"
  ] @keyword.directive)

; Keywords
[
  "and"
  "as"
  "begin"
  "default"
  "do!"
  "do"
  "done"
  "end"
  "get"
  "in"
  "lazy"
  "new"
  "of"
  "set"
  "val"
  "with"
] @keyword

[
  "class"
  "delegate"
  "enum"
  "exception"
  "inherit"
  "interface"
  "let!"
  "let"
  "module"
  "namespace"
  "struct"
  "type"
  "use!"
  "use"
] @keyword.storage.type

[
  "abstract"
  "extern"
  "global"
  "inline"
  "mutable"
  "override"
  "rec"
  "static"
  (access_modifier)
] @keyword.storage.modifier

[
  "fun"
  "function"
  "member"
] @keyword.function

[
  "downcast"
  "not"
  "or"
  "upcast"
] @keyword.operator

[
  "elif"
  "else"
  "if"
  "match!"
  "match"
  "then"
  "when"
] @keyword.control.conditional

(match_expression
  "with" @keyword.control.conditional)

[
  "downto"
  "for"
  "to"
  "while!"
  "while"
] @keyword.control.repeat

(for_expression
  [
    "do"
    "done"
    "in"
  ] @keyword.control.repeat)

(while_expression
  [
    "do"
    "done"
  ] @keyword.control.repeat)

[
  "return!"
  "return"
  "yield!"
  "yield"
] @keyword.control.return

"open" @keyword.control.import

[
  "assert"
  "finally"
  "try"
] @keyword.control.exception

(try_expression
  "with" @keyword.control.exception)

((long_identifier_or_op
  (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "failwith"
    "failwithf" "invalidArg" "invalidOp" "nullArg" "raise" "reraise"))

[
  "#else"
  "#endif"
  "#if"
] @keyword.directive

; Signs
[
  "!"
  "*"
  "->"
  ".."
  "/"
  ":>"
  ":?"
  ":?>"
  "<-"
  "="
  "?"
  "^"
  "|"
  (infix_op)
  (op_identifier)
  (prefix_op)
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
  ".["
  "<"
  ">"
  "["
  "[|"
  "]"
  "{"
  "{|"
  "|]"
  "|}"
  "}"
] @punctuation.bracket

(format_string_eval
  [
    "{"
    "}"
  ] @punctuation.special)
