; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
(intrinsic_type) @type.builtin

(type_name) @type

(derived_type_statement
  (type_name) @type)

(end_type_statement
  (name) @type)

(end_enumeration_type_statement
  (name) @type)

(base_type_specifier
  (identifier) @type)

; Members and parameters
(type_member) @variable.other.member

(derived_type_definition
  (variable_declaration
    declarator: (identifier) @variable.other.member))

(derived_type_definition
  (variable_declaration
    declarator: (init_declarator
      left: (identifier) @variable.other.member)))

(parameters
  (identifier) @variable.parameter)

(keyword_argument
  name: (identifier) @variable.parameter)

(enumerator_statement
  declarator: (identifier) @type.enum.variant)

(enumerator_statement
  declarator: (init_declarator
    left: (identifier) @type.enum.variant))

; Functions
(function_statement
  name: (name) @function)

(subroutine_statement
  name: (name) @function)

(module_procedure_statement
  name: (name) @function)

(entry_statement
  name: (name) @function)

(end_function_statement
  (name) @function)

(end_subroutine_statement
  (name) @function)

(end_module_procedure_statement
  (name) @function)

(interface_statement
  (name) @function)

(end_interface_statement
  (name) @function)

[
  (binding_name)
  (method_name)
] @function.method

(call_expression
  .
  (identifier) @function)

((call_expression
  .
  (identifier) @function.builtin)
  (#match? @function.builtin "^(?i)(abs|achar|acos|acosh|adjustl|adjustr|aimag|aint|all|allocated|anint|any|asin|asinh|associated|atan|atan2|atanh|bit_size|btest|ceiling|char|cmplx|command_argument_count|conjg|cos|cosh|count|cpu_time|cshift|date_and_time|dble|digits|dim|dot_product|dprod|eoshift|epsilon|erf|erfc|exp|exponent|findloc|floor|fraction|gamma|get_command_argument|get_environment_variable|hypot|iachar|iand|ibclr|ibits|ibset|ichar|ieor|index|int|ior|ishft|ishftc|kind|lbound|len|len_trim|log|log10|log_gamma|logical|matmul|max|maxexponent|maxloc|maxval|merge|min|minexponent|minloc|minval|mod|modulo|move_alloc|nearest|nint|norm2|not|null|pack|precision|present|product|radix|random_number|random_seed|range|real|repeat|reshape|scale|scan|selected_int_kind|selected_real_kind|shape|sign|sin|sinh|size|spacing|spread|sqrt|storage_size|sum|system_clock|tan|tanh|tiny|transfer|transpose|trim|ubound|unpack|verify)$"
))

(call_expression
  .
  (derived_type_member_expression
    (type_member) @function.method
    .))

(subroutine_call
  subroutine: (identifier) @function)

(subroutine_call
  subroutine: (derived_type_member_expression
    (type_member) @function.method
    .))

; Modules
(module_name) @namespace

(module_statement
  (name) @namespace)

(submodule_statement
  (name) @namespace)

(program_statement
  (name) @namespace)

(end_module_statement
  (name) @namespace)

(end_submodule_statement
  (name) @namespace)

(end_program_statement
  (name) @namespace)

; Literals
(string_literal) @string

(number_literal) @constant.numeric

(complex_literal
  [
    "("
    ")"
    ","
  ] @constant.numeric)

(boolean_literal) @constant.builtin.boolean

[
  (nil_literal)
  (null_literal)
] @constant.builtin

(format_statement
  (transfer_items) @string.special)

[
  (block_label)
  (statement_label)
  (statement_label_reference)
] @label

(block_label_start_expression) @label

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^!([><!]|\\$)"))

((comment) @keyword.directive
  (#match? @keyword.directive "^(?i)!(\\$|dir\\$)"))

; The preprocessor
[
  (custom_directive)
  (preproc_directive)
] @keyword.directive

(preproc_def
  name: (identifier) @constant)

(preproc_function_def
  name: (identifier) @function.macro)

(preproc_ifdef
  name: (identifier) @constant)

(preproc_defined
  (identifier) @constant)

[
  (filename)
  (system_lib_string)
] @string

(operator
  "operator" @keyword)

(operator_name) @operator

[
  (inline_preproc_comment)
  (multiline_preproc_comment)
] @comment.block

; Keywords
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
  "#include"
  "defined"
] @keyword.directive

[
  "allocate"
  "associate"
  "backspace"
  "block"
  "blockdata"
  "close"
  "common"
  "data"
  "deallocate"
  "endassociate"
  "endblock"
  "endblockdata"
  "endcritical"
  "endteam"
  "entry"
  "equivalence"
  "event"
  "flush"
  "format"
  "implicit"
  "inquire"
  "namelist"
  "nullify"
  "open"
  "parameter"
  "print"
  "read"
  "rewind"
  "save"
  "sequence"
  "sync"
  "write"
  (default)
] @keyword

(implicit_statement
  (none) @keyword)

[
  (contains_statement)
    ] @keyword

[
  "call"
  "endfunction"
  "endprocedure"
  "endsubroutine"
  "function"
  "procedure"
  "subroutine"
] @keyword.function

(type_qualifier
  "parameter" @keyword.storage.modifier)

(procedure_kind) @keyword.function

(final_statement
  "final" @keyword.function)

[
  "class"
  "endenum"
  "endinterface"
  "endmodule"
  "endprogram"
  "endsubmodule"
  "endtype"
  "enum"
  "enumeration"
  "enumerator"
  "interface"
  "module"
  "program"
  "submodule"
  "type"
] @keyword.storage.type

[
  "abstract"
  "allocatable"
  "asynchronous"
  "automatic"
  "bind"
  "codimension"
  "constant"
  "contiguous"
  "deferred"
  "device"
  "dimension"
  "elemental"
  "extends"
  "external"
  "generic"
  "in"
  "inout"
  "intent"
  "intrinsic"
  "managed"
  "non_intrinsic"
  "non_overridable"
  "nopass"
  "optional"
  "out"
  "pass"
  "pinned"
  "pointer"
  "private"
  "protected"
  "public"
  "shared"
  "static"
  "target"
  "texture"
  "value"
  "volatile"
  (abstract_specifier)
  (access_specifier)
  (procedure_attributes)
  (procedure_qualifier)
] @keyword.storage.modifier

[
  ".and."
  ".eq."
  ".eqv."
  ".ge."
  ".gt."
  ".le."
  ".lt."
  ".ne."
  ".neqv."
  ".not."
  ".or."
  (user_defined_operator)
] @keyword.operator

[
  "case"
  "else"
  "elseif"
  "elsewhere"
  "endif"
  "endselect"
  "endwhere"
  "if"
  "rank"
  "select"
  "selectcase"
  "selectrank"
  "selecttype"
  "then"
  "where"
] @keyword.control.conditional

[
  "concurrent"
  "cycle"
  "do"
  "enddo"
  "endforall"
  "exit"
  "forall"
  "while"
] @keyword.control.repeat

[
  "result"
  "return"
] @keyword.control.return

[
  "continue"
  "go"
  "goto"
  "pause"
  "to"
] @keyword.control

[
  "error"
  "stop"
] @keyword.control.exception

[
  "import"
  "include"
  "only"
  "use"
] @keyword.control.import

; Each end is colored as what it ends
(end_if_statement
  "end" @keyword.control.conditional)

(end_where_statement
  "end" @keyword.control.conditional)

(end_select_statement
  "end" @keyword.control.conditional)

(end_do_loop_statement
  "end" @keyword.control.repeat)

(end_do_label_loop_statement
  "end" @keyword.control.repeat)

(end_forall_statement
  "end" @keyword.control.repeat)

(end_function_statement
  "end" @keyword.function)

(end_subroutine_statement
  "end" @keyword.function)

(end_module_procedure_statement
  "end" @keyword.function)

(end_module_procedure_statement
  "procedure" @keyword.function)

(end_module_statement
  "end" @keyword.storage.type)

(end_submodule_statement
  "end" @keyword.storage.type)

(end_program_statement
  "end" @keyword.storage.type)

(end_type_statement
  "end" @keyword.storage.type)

(end_enum_statement
  "end" @keyword.storage.type)

(end_enumeration_type_statement
  "end" @keyword.storage.type)

(end_interface_statement
  "end" @keyword.storage.type)

(end_associate_statement
  "end" @keyword)

(end_block_construct_statement
  "end" @keyword)

(end_block_data_statement
  "end" @keyword)

(end_coarray_critical_statement
  "end" @keyword)

(end_coarray_team_statement
  "end" @keyword)

; Signs
[
  "&"
  "*"
  "**"
  "+"
  "-"
  "/"
  "//"
  "/="
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  (assumed_rank)
] @operator

[
  "%"
  ","
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  "(/"
  ")"
  "/)"
  "<<<"
  ">>>"
  "["
  "]"
] @punctuation.bracket
