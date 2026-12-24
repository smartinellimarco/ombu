; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Types
(type_head
  (identifier) @type)

(type_head
  (binary_expression
    (identifier) @type))

(type_head
  (parametrized_type_expression
    .
    (identifier) @type))

(type_head
  (binary_expression
    (parametrized_type_expression
      .
      (identifier) @type)))

(parametrized_type_expression
  .
  (identifier) @type)

(parametrized_type_expression
  (field_expression
    (identifier) @type
    .))

(curly_expression
  (identifier) @type)

(typed_expression
  (identifier) @type
  .)

(unary_typed_expression
  (identifier) @type
  .)

(typed_expression
  (where_expression
    .
    (identifier) @type))

(where_expression
  (identifier) @type.parameter
  .)

(where_expression
  (curly_expression
    (identifier) @type.parameter)
  .)

(where_expression
  (curly_expression
    (binary_expression
      .
      (identifier) @type.parameter))
  .)

((binary_expression
  (identifier) @type
  (operator) @_operator
  (_))
  (#any-of? @_operator "<:" ">:"))

((binary_expression
  (_)
  (operator) @_operator
  (identifier) @type)
  (#any-of? @_operator "<:" ">:"))

((identifier) @type.builtin
  (#any-of? @type.builtin "AbstractArray"
    "AbstractChar" "AbstractFloat" "AbstractString" "Any" "ArgumentError" "Array" "AssertionError"
    "AtomicMemory" "AtomicMemoryRef" "Bool" "BoundsError" "Char" "ConcurrencyViolationError" "Cvoid"
    "DataType" "DenseArray" "DivideError" "DomainError" "ErrorException" "Exception" "Expr" "FieldError"
    "Float16" "Float32" "Float64" "Function" "GenericMemory" "GenericMemoryRef" "GlobalRef" "IO"
    "InexactError" "InitError" "Int" "Int128" "Int16" "Int32" "Int64" "Int8" "Integer" "InterruptException"
    "LineNumberNode" "LoadError" "Memory" "MemoryRef" "Method" "MethodError" "Module" "NTuple" "NamedTuple"
    "Nothing" "Number" "OutOfMemoryError" "OverflowError" "Pair" "Ptr" "QuoteNode" "ReadOnlyMemoryError"
    "Real" "Ref" "SegmentationFault" "Signed" "StackOverflowError" "String" "Symbol" "Task" "Tuple" "Type"
    "TypeError" "TypeVar" "UInt" "UInt128" "UInt16" "UInt32" "UInt64" "UInt8" "UndefInitializer"
    "UndefKeywordError" "UndefRefError" "UndefVarError" "Union" "UnionAll" "Unsigned" "VecElement"
    "WeakRef"))

; Modules
(module_definition
  name: (identifier) @namespace)

(import_path
  (identifier) @namespace)

(import_statement
  (identifier) @namespace)

(using_statement
  (identifier) @namespace)

(import_alias
  (identifier) @namespace)

(selected_import
  .
  (identifier) @namespace)

; Members and parameters
(field_expression
  (_)
  (identifier) @variable.other.member)

(struct_definition
  (block
    (identifier) @variable.other.member))

(struct_definition
  (block
    (typed_expression
      .
      (identifier) @variable.other.member)))

(struct_definition
  (block
    (assignment
      .
      (typed_expression
        .
        (identifier) @variable.other.member))))

(signature
  (call_expression
    (argument_list
      [
        (identifier) @variable.parameter
        (typed_expression
          .
          (identifier) @variable.parameter)
        (assignment
          .
          (identifier) @variable.parameter)
        (assignment
          .
          (typed_expression
            .
            (identifier) @variable.parameter))
        (splat_expression
          (identifier) @variable.parameter)
      ])))

(signature
  (_
    (call_expression
      (argument_list
        [
          (identifier) @variable.parameter
          (typed_expression
            .
            (identifier) @variable.parameter)
          (assignment
            .
            (identifier) @variable.parameter)
          (assignment
            .
            (typed_expression
              .
              (identifier) @variable.parameter))
          (splat_expression
            (identifier) @variable.parameter)
        ]))))

(assignment
  .
  (call_expression
    (argument_list
      [
        (identifier) @variable.parameter
        (typed_expression
          .
          (identifier) @variable.parameter)
        (assignment
          .
          (identifier) @variable.parameter)
        (assignment
          .
          (typed_expression
            .
            (identifier) @variable.parameter))
        (splat_expression
          (identifier) @variable.parameter)
      ])))

(argument_list
  (assignment
    .
    (identifier) @variable.parameter))

(arrow_function_expression
  .
  (identifier) @variable.parameter)

(arrow_function_expression
  .
  (argument_list
    (identifier) @variable.parameter))

(do_clause
  .
  (identifier) @variable.parameter)

; Functions
(call_expression
  .
  (identifier) @function)

(call_expression
  .
  (field_expression
    (identifier) @function
    .))

(broadcast_call_expression
  .
  (identifier) @function)

(broadcast_call_expression
  .
  (field_expression
    (identifier) @function
    .))

((binary_expression
  (_)
  (operator) @_operator
  (identifier) @function
  .)
  (#any-of? @_operator "|>" ".|>"))

((call_expression
  .
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((call_expression
  .
  (field_expression
    (identifier) @constructor
    .))
  (#match? @constructor "^[A-Z]"))

((identifier) @function.builtin
  (#any-of? @function.builtin "applicable"
    "fieldtype" "getfield" "getglobal" "invoke" "isa" "isdefined" "isdefinedglobal" "modifyfield!"
    "modifyglobal!" "nfields" "replacefield!" "replaceglobal!" "setfield!" "setfieldonce!" "setglobal!"
    "setglobalonce!" "swapfield!" "swapglobal!" "throw" "tuple" "typeassert" "typeof"))

(macro_definition
  (signature
    (call_expression
      .
      (identifier) @function.macro)))

(macro_identifier
  "@" @function.macro)

(macro_identifier
  (identifier) @function.macro)

(macro_identifier
  (field_expression
    (identifier) @function.macro
    .))

(prefixed_string_literal
  prefix: (identifier) @function.macro)

(prefixed_command_literal
  prefix: (identifier) @function.macro)

; Literals
[
  (command_literal)
  (string_literal)
] @string

[
  (prefixed_command_literal)
  (prefixed_string_literal)
] @string

; What is before the thing it documents
((string_literal) @comment.block.documentation
  .
  [
    (abstract_definition)
    (assignment)
    (const_statement)
    (function_definition)
    (macro_definition)
    (module_definition)
    (open_tuple)
    (primitive_definition)
    (struct_definition)
  ])

(source_file
  (string_literal) @comment.block.documentation
  .
  [
    (call_expression)
    (identifier)
    (unary_expression)
  ])

(character_literal) @constant.character

(escape_sequence) @constant.character.escape

(interpolation_expression
  "$" @punctuation.special)

(quote_expression
  ":" @string.special.symbol
  [
    (identifier)
    (operator)
  ] @string.special.symbol)

(boolean_literal) @constant.builtin.boolean

(integer_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

((identifier) @constant.numeric.float
  (#any-of? @constant.numeric.float "Inf" "Inf16" "Inf32" "Inf64" "NaN" "NaN16" "NaN32" "NaN64"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "im" "missing" "nothing" "pi" "undef" "π"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "begin" "end")
  (#has-ancestor? @variable.builtin "index_expression"))

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

(line_comment) @comment.line

(block_comment) @comment.block

; Keywords: an `end` is colored as what it ends
(compound_statement
  [
    "begin"
    "typegroup"
    "end"
  ] @keyword)

(quote_statement
  [
    "quote"
    "end"
  ] @keyword)

(let_statement
  [
    "let"
    "end"
  ] @keyword)

[
  "global"
  "local"
] @keyword

(function_definition
  [
    "function"
    "end"
  ] @keyword.function)

(macro_definition
  [
    "macro"
    "end"
  ] @keyword.function)

(do_clause
  [
    "do"
    "end"
  ] @keyword.function)

(module_definition
  [
    "baremodule"
    "module"
    "end"
  ] @keyword.storage.type)

(struct_definition
  [
    "struct"
    "end"
  ] @keyword.storage.type)

(abstract_definition
  [
    "abstract"
    "type"
    "end"
  ] @keyword.storage.type)

(primitive_definition
  [
    "primitive"
    "type"
    "end"
  ] @keyword.storage.type)

[
  "const"
  "mutable"
] @keyword.storage.modifier

(if_statement
  [
    "if"
    "end"
  ] @keyword.control.conditional)

(if_clause
  "if" @keyword.control.conditional)

[
  "else"
  "elseif"
] @keyword.control.conditional

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

(for_statement
  [
    "for"
    "end"
  ] @keyword.control.repeat)

(while_statement
  [
    "while"
    "end"
  ] @keyword.control.repeat)

(for_clause
  "for" @keyword.control.repeat)

(for_binding
  "outer" @keyword.control.repeat)

[
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(try_statement
  [
    "try"
    "end"
  ] @keyword.control.exception)

[
  "catch"
  "finally"
] @keyword.control.exception

[
  "as"
  "export"
  "import"
  "public"
  "using"
] @keyword.control.import

"return" @keyword.control.return

; Signs
(operator) @operator

((for_binding
  (operator) @keyword.control.repeat)
  (#eq? @keyword.control.repeat "in"))

((operator) @keyword.operator
  (#any-of? @keyword.operator "in" "isa")
  (#not-has-parent? @keyword.operator "for_binding"))

"where" @keyword.operator

[
  "->"
  "..."
  "::"
] @operator

(adjoint_expression
  "'" @operator)

(range_expression
  ":" @operator)

(selected_import
  ":" @punctuation.delimiter)

[
  ","
  "."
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

(string_interpolation
  [
    "$"
    "("
    ")"
  ] @punctuation.special)
