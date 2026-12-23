; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; A capital is a type by the style of the language
((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Types
(type
  (identifier) @type)

(type
  (identifier) @namespace
  .
  ".")

(type
  (template_instance
    (identifier) @type))

(base_class
  (identifier) @type)

(base_class
  (template_instance
    (identifier) @type))

(template_mixin
  (template_instance
    (identifier) @type))

(class_declaration
  (identifier) @type)

(interface_declaration
  (identifier) @type)

(struct_declaration
  (identifier) @type)

(union_declaration
  (identifier) @type)

(enum_declaration
  (identifier) @type)

(template_declaration
  (identifier) @type)

(mixin_template_declaration
  (template_declaration
    (identifier) @type))

(alias_declaration
  (alias_initializer
    .
    (identifier) @type))

(template_parameter
  .
  (identifier) @type.parameter)

(template_parameter
  (type)
  .
  (identifier) @variable.parameter)

(enum_member
  .
  (identifier) @type.enum.variant)

(anonymous_enum_member
  .
  (identifier) @constant)

(manifest_declarator
  .
  (identifier) @constant)

; Modules
(module_fqn
  (identifier) @namespace)

(imported
  alias: (identifier) @namespace)

; Members and parameters
(property_expression
  "."
  (identifier) @variable.other.member)

(aggregate_body
  (variable_declaration
    (declarator
      .
      (identifier) @variable.other.member)))

(member_initializer
  .
  (identifier) @variable.other.member
  .
  ":")

(parameter
  (type)
  .
  (identifier) @variable.parameter)

(function_literal
  (type)
  .
  (identifier) @variable.parameter)

(function_literal
  .
  (identifier) @variable.parameter
  .
  "=>")

(function_literal
  (type
    .
    (identifier) @variable.parameter
    .)
  .
  [
    ","
    ")"
  ])

(named_argument
  (identifier) @variable.parameter
  .
  ":")

(out_contract_expression
  (identifier) @variable.parameter)

; Functions
(function_declaration
  (identifier) @function)

(aggregate_body
  (function_declaration
    (identifier) @function.method))

(call_expression
  .
  (identifier) @function)

(call_expression
  (property_expression
    (identifier) @function.method
    .))

(call_expression
  (type
    (identifier) @variable
    .
    "."))

(call_expression
  (type
    (identifier) @function.method
    .))

(call_expression
  (type
    .
    (identifier) @function
    .))

(call_expression
  (type
    (template_instance
      (identifier) @function)
    .))

(property_expression
  "."
  (template_instance
    (identifier) @function.method))

((call_expression
  (type
    (identifier) @constructor
    .))
  (#match? @constructor "^[A-Z]"))

((call_expression
  .
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((call_expression
  (type
    (template_instance
      (identifier) @constructor)
    .))
  (#match? @constructor "^[A-Z]"))

(new_expression
  (type
    (identifier) @constructor
    .))

(new_expression
  (type
    (template_instance
      (identifier) @constructor)
    .))

(traits_expression
  (identifier) @function.builtin)

(pragma_expression
  (identifier) @function.builtin)

; What the language gives
[
  (super)
  (this)
  (dollar)
] @variable.builtin

(constructor
  (this) @constructor)

(destructor
  (this) @constructor)

(postblit
  .
  (this) @constructor)

[
  (null)
  (special_keyword)
] @constant.builtin

[
  (false)
  (true)
] @constant.builtin.boolean

[
  "exit"
  "failure"
  "success"
] @constant.builtin

(version_condition
  (identifier) @constant)

(version_specification
  (identifier) @constant)

(debug_condition
  (identifier) @constant)

(debug_specification
  (identifier) @constant)

(linkage_attribute
  [
    "C"
    "D"
    "++"
    "Objective"
    "System"
    "Windows"
  ] @constant)

; Literals
[
  (string_literal)
  (hex_string)
  (raw_string)
] @string

(char_literal) @constant.character

[
  (escape_sequence)
  (htmlentity)
  (interpolated_escape)
] @constant.character.escape

(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*+]"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/([*][*][^*/]|[+][+][^+/])"))

(end_file) @comment.block

(shebang) @keyword.directive

(directive) @keyword.directive

(at_attribute) @attribute

(at_attribute
  (identifier) @attribute)

[
  (auto)
  (bool)
  (byte)
  (cdouble)
  (cent)
  (cfloat)
  (char)
  (creal)
  (cstring)
  (dchar)
  (double)
  (dstring)
  (float)
  (idouble)
  (ifloat)
  (int)
  (ireal)
  (long)
  (noreturn)
  (ptrdiff_t)
  (real)
  (short)
  (size_t)
  (string)
  (ubyte)
  (ucent)
  (uint)
  (ulong)
  (ushort)
  (vector)
  (void)
  (wchar)
  (wstring)
] @type.builtin

; Keywords
[
  (asm)
  (assert)
  (debug)
  (invariant)
  (mixin)
  (parameters_)
  (pragma)
  (scope)
  (unittest)
  (version)
  (with)
] @keyword

[
  (delegate)
  (function)
] @keyword.function

[
  (alias)
  (class)
  (enum)
  (interface)
  (module)
  (struct)
  (template)
  (union)
] @keyword.storage.type

[
  (abstract)
  (align)
  (const)
  (deprecated)
  (export)
  (extern)
  (final)
  (gshared)
  (immutable)
  (inout)
  (lazy)
  (nothrow)
  (out)
  (override)
  (package)
  (private)
  (protected)
  (public)
  (pure)
  (ref)
  (shared)
  (static)
  (synchronized)
] @keyword.storage.modifier

(parameter_attribute
  [
    (in)
    (return)
    (scope)
  ] @keyword.storage.modifier)

(storage_class
  (scope) @keyword.storage.modifier)

(import_declaration
  [
    (public)
    (private)
    (static)
  ] @keyword.storage.modifier)

[
  (cast)
  (delete)
  (in)
  (is)
  (new)
  (not_in)
  (not_is)
  (traits)
  (typeid)
  (typeof)
] @keyword.operator

(in_contract_expression
  (in) @keyword)

(in_statement
  (in) @keyword)

(out_contract_expression
  (out) @keyword)

(out_statement
  (out) @keyword)

(goto) @keyword.control

[
  (case)
  (default)
  (else)
  (if)
  (switch)
] @keyword.control.conditional

[
  (break)
  (continue)
  (do)
  (for)
  (foreach)
  (foreach_reverse)
  (while)
] @keyword.control.repeat

(function_body
  (do) @keyword)

[
  (catch)
  (finally)
  (throw)
  (try)
] @keyword.control.exception

(import) @keyword.control.import

(return) @keyword.control.return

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
  "^"
  "^="
  "^^"
  "^^="
  "|"
  "|="
  "||"
  "~"
  "~="
] @operator

(ellipses) @operator

(destructor
  "~" @constructor)

(linkage_attribute
  "++" @constant)

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.control.conditional)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @keyword.control.conditional)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation_expression
  [
    "$("
    ")"
  ] @punctuation.special)

(token_string
  [
    "q{"
    "}"
  ] @punctuation.special)

; Labels
(label
  (identifier) @label)

(goto_statement
  (identifier) @label)

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)
