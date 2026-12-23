; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
((identifier) @type
  (#match? @type "^[A-Z]([a-z]|$)"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((identifier) @type
  (#has-ancestor? @type "type_expression"))

(call
  function: (bracket_expression
    right: (argument_list
      (identifier) @type)))

(dot_generic_call
  generic_arguments: (_
    (identifier) @type))

(infix_expression
  operator: [
    "is"
    "isnot"
  ]
  right: (identifier) @type)

(except_branch
  values: (expression_list
    (identifier) @type))

(except_branch
  values: (expression_list
    (infix_expression
      left: (identifier) @type
      operator: "as")))

((identifier) @type.builtin
  (#any-of? @type.builtin "any"
    "array" "auto" "bool" "byte" "char" "cstring" "float" "float32" "float64" "int" "int16" "int32" "int64"
    "int8" "openArray" "openarray" "pointer" "range" "seq" "set" "string" "typed" "typedesc" "uint"
    "uint16" "uint32" "uint64" "uint8" "untyped" "varargs" "void")
  (#has-ancestor? @type.builtin "type_expression" "argument_list"))

(type_symbol_declaration
  name: [
    (identifier) @type
    (accent_quoted) @type
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @type)
  ])

(generic_parameter_list
  (parameter_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (_) @type.parameter))))

(enum_field_declaration
  (symbol_declaration
    name: (_) @type.enum.variant))

(of_branch
  values: (expression_list
    (identifier) @type.enum.variant))

; Names
(const_section
  (variable_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: [
          (identifier) @constant
          (accent_quoted) @constant
          (exported_symbol
            [
              (identifier)
              (accent_quoted)
            ] @constant)
        ]))))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "CompileDate"
    "CompileTime" "Inf" "NaN" "NegInf" "NimMajor" "NimMinor" "NimPatch" "NimVersion" "QuitFailure"
    "QuitSuccess" "appType" "cpuEndian" "hostCPU" "hostOS" "isMainModule" "nimvm" "stderr" "stdin" "stdout"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "off" "on" "true"))

((identifier) @variable.builtin
  (#eq? @variable.builtin "result"))

(blank_identifier) @variable.builtin

; Members and parameters
(dot_expression
  right: (_) @variable.other.member)

(field_declaration
  (symbol_declaration_list
    (symbol_declaration
      name: [
        (identifier) @variable.other.member
        (accent_quoted) @variable.other.member
        (exported_symbol
          [
            (identifier)
            (accent_quoted)
          ] @variable.other.member)
      ])))

(variant_discriminator_declaration
  (symbol_declaration_list
    (symbol_declaration
      name: [
        (identifier) @variable.other.member
        (accent_quoted) @variable.other.member
        (exported_symbol
          [
            (identifier)
            (accent_quoted)
          ] @variable.other.member)
      ])))

(argument_list
  (colon_expression
    left: (identifier) @variable.other.member))

(tuple_construction
  (colon_expression
    left: (identifier) @variable.other.member))

(argument_list
  (equal_expression
    left: (identifier) @variable.parameter))

(parameter_declaration_list
  (parameter_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (_) @variable.parameter))))

(parameter_list
  (identifier) @variable.parameter)

; Functions
(converter_declaration
  name: [
    (identifier) @function
    (accent_quoted) @function
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function)
  ])

(func_declaration
  name: [
    (identifier) @function
    (accent_quoted) @function
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function)
  ])

(iterator_declaration
  name: [
    (identifier) @function
    (accent_quoted) @function
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function)
  ])

(proc_declaration
  name: [
    (identifier) @function
    (accent_quoted) @function
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function)
  ])

(method_declaration
  name: [
    (identifier) @function.method
    (accent_quoted) @function.method
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function.method)
  ])

(macro_declaration
  name: [
    (identifier) @function.macro
    (accent_quoted) @function.macro
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function.macro)
  ])

(template_declaration
  name: [
    (identifier) @function.macro
    (accent_quoted) @function.macro
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @function.macro)
  ])

(call
  function: (identifier) @function)

(call
  function: (dot_expression
    right: (identifier) @function.method))

(call
  function: (bracket_expression
    left: (identifier) @function))

(call
  function: (bracket_expression
    left: (dot_expression
      right: (identifier) @function.method)))

(dot_generic_call
  function: (_) @function.method)

((call
  function: (identifier) @constructor
  (argument_list
    .
    (colon_expression)))
  (#match? @constructor "^[A-Z]"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "add"
    "addr" "assert" "card" "chr" "close" "contains" "dec" "defined" "del" "doAssert" "echo" "excl" "find"
    "high" "inc" "incl" "insert" "items" "len" "low" "max" "min" "new" "newException" "newSeq" "newString"
    "ord" "pairs" "pop" "pred" "quit" "readLine" "repr" "setLen" "sizeof" "succ" "swap" "typeof" "write"
    "writeLine"))

; Pragmas
(pragma_list
  (identifier) @attribute)

(pragma_list
  (colon_expression
    left: (identifier) @attribute))

(pragma_list
  (call
    function: (identifier) @attribute))

[
  "{."
  ".}"
  "}"
] @punctuation.bracket

; Modules
((identifier) @namespace
  (#has-ancestor? @namespace "export_statement" "import_statement" "include_statement"))

(import_from_statement
  module: (identifier) @namespace)

(import_from_statement
  module: (infix_expression
    (identifier) @namespace))

; Labels
(block
  label: (_) @label)

(break_statement
  (identifier) @label)

; Literals
(nil_literal) @constant.builtin

(integer_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(custom_numeric_literal) @constant.numeric

[
  (interpreted_string_literal)
  (long_string_literal)
  (raw_string_literal)
] @string

(char_literal) @constant.character

(generalized_string) @string

(generalized_string
  function: (identifier) @function.macro)

(generalized_string
  function: (dot_expression
    right: (identifier) @function.macro))

(escape_sequence) @constant.character.escape

(comment) @comment.line

(block_comment) @comment.block

(documentation_comment) @comment.line.documentation

(block_documentation_comment) @comment.block.documentation

; Keywords
[
  "asm"
  "bind"
  "block"
  "defer"
  "discard"
  "do"
  "mixin"
  "static"
  "using"
] @keyword

((discard_statement) @keyword
  (#eq? @keyword "discard"))

[
  "converter"
  "func"
  "iterator"
  "macro"
  "method"
  "proc"
  "template"
] @keyword.function

[
  "concept"
  "const"
  "enum"
  "let"
  "object"
  "tuple"
  "type"
  "var"
] @keyword.storage.type

[
  "and"
  "as"
  "cast"
  "div"
  "in"
  "is"
  "isnot"
  "mod"
  "not"
  "notin"
  "of"
  "or"
  "shl"
  "shr"
  "xor"
] @keyword.operator

(distinct_type
  "distinct" @keyword.storage.modifier)

(ref_type
  "ref" @keyword.storage.modifier)

(pointer_type
  "ptr" @keyword.storage.modifier)

(var_type
  "var" @keyword.storage.modifier)

(out_type
  "out" @keyword.storage.modifier)

(var_parameter
  "var" @keyword.storage.modifier)

(ref_parameter
  "ref" @keyword.storage.modifier)

(pointer_parameter
  "ptr" @keyword.storage.modifier)

(static_parameter
  "static" @keyword.storage.modifier)

(type_parameter
  "type" @keyword.storage.modifier)

(object_declaration
  "of" @keyword)

; What the module gives to others
(exported_symbol
  "*" @keyword.storage.modifier)

[
  "case"
  "elif"
  "else"
  "if"
  "when"
] @keyword.control.conditional

(of_branch
  "of" @keyword.control.conditional)

[
  "break"
  "continue"
  "for"
  "while"
] @keyword.control.repeat

(for
  "in" @keyword.control.repeat)

(break_statement) @keyword.control.repeat

(continue_statement) @keyword.control.repeat

[
  "return"
  "yield"
] @keyword.control.return

[
  "except"
  "finally"
  "raise"
  "try"
] @keyword.control.exception

[
  "export"
  "from"
  "import"
  "include"
] @keyword.control.import

(except_clause
  "except" @keyword.control.import)

(import_statement
  (expression_list
    (infix_expression
      operator: "as" @keyword.control.import)))

(break_statement
  (identifier) @label)

; Signs
(operator) @operator

[
  "="
  "->"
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
  "["
  "[:"
  "]"
  "{"
] @punctuation.bracket
