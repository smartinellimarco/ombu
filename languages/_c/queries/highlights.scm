; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]*$"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin
    "__ASSEMBLER__" "__BASE_FILE__" "__cplusplus" "__DATE__" "__FILE__" "__FILE_NAME__" "__func__" "__FUNCTION__"
    "__INCLUDE_LEVEL__" "__LINE__" "__OBJC__" "__PRETTY_FUNCTION__" "__STDC__" "__STDC_HOSTED__" "__STDC_VERSION__"
    "__TIME__" "__TIMESTAMP__" "__VA_ARGS__" "__VA_OPT__" "stderr" "stdin" "stdout"))

; Types

(type_identifier) @type

[
  (primitive_type)
  (sized_type_specifier)
] @type.builtin

(sized_type_specifier
  type: (type_identifier) @type)

(enumerator
  name: (identifier) @type.enum.variant)

; Members

[
  (field_identifier)
  (field_designator)
] @variable.other.member

; Parameters

(parameter_declaration
  declarator: (identifier) @variable.parameter)

(parameter_declaration
  declarator: (_
    declarator: (identifier) @variable.parameter))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (identifier) @variable.parameter)))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (_
    declarator: (identifier) @variable.parameter))))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (_
    declarator: (_
    declarator: (identifier) @variable.parameter)))))

(parameter_declaration
  declarator: (function_declarator
    declarator: (parenthesized_declarator
      (_
        declarator: (identifier) @variable.parameter))))

((identifier) @variable.parameter
  (#has-parent? @variable.parameter "parameter_list"))

(preproc_params
  (identifier) @variable.parameter)

; Functions

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_expression
    field: (field_identifier) @function.method))

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin "^__builtin_"))

(function_declarator
  declarator: [
    (field_identifier)
    (identifier)
  ] @function)

(preproc_function_def
  name: (identifier) @function.macro)

[
  (enum_specifier
    macro: (identifier) @function.macro)
  (macro_type_specifier
    name: (identifier) @function.macro)
]

(macro_type_specifier
  name: (identifier) @keyword.operator
  (#any-of? @keyword.operator "__typeof" "__typeof__" "typeof" "typeof_unqual"))

; The preprocessor

[
  "#define"
  "#elif"
  "#elifdef"
  "#elifndef"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "defined"
  (preproc_directive)
] @keyword.directive

"#include" @keyword.control.import

(preproc_def
  name: (identifier) @constant)

(preproc_ifdef
  name: (identifier) @constant)

(preproc_elifdef
  name: (identifier) @constant)

(preproc_defined
  (identifier) @constant)

((preproc_call
  directive: (preproc_directive) @_directive
  argument: (preproc_arg) @constant)
  (#match? @_directive "undef$"))

; Attributes

[
  "__attribute__"
  "__based"
  "__cdecl"
  "__clrcall"
  "__declspec"
  "__fastcall"
  "__stdcall"
  "__thiscall"
  "__vectorcall"
  (ms_pointer_modifier)
] @attribute

(attribute
  prefix: (identifier) @namespace)

(attribute
  name: (identifier) @attribute)

(attribute_specifier
  (argument_list
    (identifier) @attribute))

(attribute_specifier
  (argument_list
    (call_expression
      function: (identifier) @attribute)))

(ms_declspec_modifier
  (identifier) @attribute)

; Literals

(number_literal) @constant.numeric.integer

((number_literal) @constant.numeric.float
  (#match? @constant.numeric.float "^(0[xX].*[.pP]|[^xX]*[.eE])"))

(char_literal) @constant.character

(string_literal) @string

(escape_sequence) @constant.character.escape

(system_lib_string) @string.special.path

(preproc_include
  path: (string_literal) @string.special.path)

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

(statement_identifier) @label

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

; What an `#if 0` leaves out
(skipped_group) @comment.block

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*[*!][^*/]"))

; Keywords

[
  "asm"
  "__asm"
  "__asm__"
  "_Generic"
  (gnu_asm_qualifier)
] @keyword

[
  "_Alignof"
  "__alignof"
  "__alignof__"
  "_alignof"
  "alignof"
  "offsetof"
  "sizeof"
] @keyword.operator

[
  "enum"
  "struct"
  "typedef"
  "union"
] @keyword.storage.type

[
  "__extension__"
  (storage_class_specifier)
  (type_qualifier)
] @keyword.storage.modifier

(linkage_specification
  "extern" @keyword.storage.modifier)

(array_declarator
  "static" @keyword.storage.modifier)

[
  "_Alignas"
  "alignas"
] @keyword.storage.modifier

"goto" @keyword.control

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

(generic_expression
  (type_descriptor
    type: (type_identifier) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "default"))

"return" @keyword.control.return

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
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "->"
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; `EXPORT int a NOINLINE`, `int WINAPI a()`
(ms_call_modifier) @attribute

(macro_modifier
  name: (identifier) @attribute)

; `foreach (a, b) { }` and `TEST(a) { }`
(macro_statement
  macro: [
    (identifier) @function.macro
    (call_expression
      function: (identifier) @function.macro)
  ])

(macro_definition
  macro: (call_expression
    function: (identifier) @function.macro))
