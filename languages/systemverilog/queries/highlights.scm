; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (escaped_identifier)
  (simple_identifier)
] @variable

((simple_identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(name_of_instance
  (simple_identifier) @variable)

; Types: modules, interfaces and classes are too
[
  (checker_declaration
    name: (_) @type)
  (class_declaration
    name: (_) @type)
  (interface_ansi_header
    name: (_) @type)
  (interface_class_declaration
    name: (_) @type)
  (interface_declaration
    name: (_) @type)
  (interface_nonansi_header
    name: (_) @type)
  (module_ansi_header
    name: (_) @type)
  (module_declaration
    name: (_) @type)
  (module_nonansi_header
    name: (_) @type)
  (program_ansi_header
    name: (_) @type)
  (program_declaration
    name: (_) @type)
  (program_nonansi_header
    name: (_) @type)
]

[
  (checker_instantiation
    instance_type: (_) @type)
  (interface_instantiation
    instance_type: (_) @type)
  (module_instantiation
    instance_type: (_) @type)
  (program_instantiation
    instance_type: (_) @type)
  (udp_instantiation
    .
    (simple_identifier) @type)
]

[
  (class_type
    (simple_identifier) @type)
  (interface_class_type
    (simple_identifier) @type)
  (data_type
    .
    (simple_identifier) @type)
  (net_declaration
    .
    (simple_identifier) @type)
  (casting_type
    (simple_identifier) @type)
  (enum_base_type
    (simple_identifier) @type)
  (net_port_type
    (simple_identifier) @type)
]

(class_type
  (simple_identifier) @namespace
  .
  "::")

(class_type
  "::"
  .
  (simple_identifier) @type)

[
  (type_declaration
    type_name: (_) @type)
  (type_declaration
    (simple_identifier) @type)
  (type_assignment
    name: (_) @type)
  (interface_port_header
    interface_name: (_) @type)
  (interface_port_header
    modport_name: (_) @type)
  (modport_item
    .
    (simple_identifier) @type)
  (covergroup_declaration
    name: (_) @type)
]

[
  (integer_atom_type)
  (integer_vector_type)
  (default_nettype_value)
  (net_type)
  (non_integer_type)
  "chandle"
  "event"
  "string"
] @type.builtin

[
  (data_type_or_void) @type.builtin
  (#eq? @type.builtin "void")
]

"void'" @type.builtin

(package_declaration
  name: (_) @namespace)

(package_import_item
  .
  (simple_identifier) @namespace)

(package_scope
  (simple_identifier) @namespace)

; Functions, tasks, properties and sequences
[
  (function_body_declaration
    name: (_) @function)
  (function_prototype
    name: (_) @function)
  (let_declaration
    name: (_) @function)
  (property_declaration
    name: (_) @function)
  (sequence_declaration
    name: (_) @function)
  (task_body_declaration
    name: (_) @function)
  (task_prototype
    name: (_) @function)
]

(tf_call
  .
  (hierarchical_identifier
    .
    (simple_identifier) @function
    .))

(tf_call
  .
  (hierarchical_identifier
    (_)
    (simple_identifier) @function.method
    .))

(method_call_body
  name: (_) @variable.other.member)

(method_call_body
  name: (_) @function.method
  arguments: (_))

[
  (array_method_name)
  (associative_array_method_name)
  (enum_method_name)
  (queue_method_name)
  (string_method_name)
] @function.method

[
  (system_tf_identifier)
  "$error"
  "$exit"
  "$fatal"
  "$finish"
  "$fullskew"
  "$hold"
  "$info"
  "$nochange"
  "$period"
  "$recovery"
  "$recrem"
  "$removal"
  "$setup"
  "$setuphold"
  "$skew"
  "$stop"
  "$timeskew"
  "$warning"
  "$width"
] @function.builtin

[
  (class_new
    "new" @constructor)
  (class_constructor_declaration
    "new" @constructor)
  (class_constructor_prototype
    "new" @constructor)
  (dynamic_array_new
    "new" @constructor)
]

(randomize_call
  "randomize" @function.builtin)

; A name after the dot of another
(hierarchical_identifier
  (_)
  "."
  (simple_identifier) @variable.other.member)

(variable_lvalue
  (implicit_class_handle)
  (hierarchical_identifier
    .
    (simple_identifier) @variable.other.member))

(struct_union_member
  (list_of_variable_decl_assignments
    (variable_decl_assignment
      name: (_) @variable.other.member)))

(class_property
  (data_declaration
    (list_of_variable_decl_assignments
      (variable_decl_assignment
        name: (_) @variable.other.member))))

(assignment_pattern
  (simple_identifier) @variable.other.member)

[
  (tf_call
    .
    (hierarchical_identifier
      .
      (simple_identifier) @function
      .))
  (tf_call
    .
    (hierarchical_identifier
      (_)
      (simple_identifier) @function.method
      .))
]

; Parameters, and the ports a module has
[
  (ansi_port_declaration
    port_name: (_) @variable.parameter)
  (class_constructor_arg
    (tf_port_item
      name: (_) @variable.parameter))
  (formal_argument
    (simple_identifier) @variable.parameter)
  (named_parameter_assignment
    .
    "."
    .
    (simple_identifier) @variable.parameter)
  (named_port_connection
    port_name: (_) @variable.parameter)
  (port
    (simple_identifier) @variable.parameter)
  (tf_port_item
    name: (_) @variable.parameter)
]

(list_of_arguments
  "."
  .
  (simple_identifier) @variable.parameter)

(list_of_port_identifiers
  (simple_identifier) @variable.parameter)

(tf_port_declaration
  (list_of_tf_variable_identifiers
    (simple_identifier) @variable.parameter))

(list_of_variable_port_identifiers
  (simple_identifier) @variable.parameter)

(param_assignment
  (simple_identifier) @constant)

(enum_name_declaration
  .
  (simple_identifier) @type.enum.variant)

; Names of blocks
[
  (generate_block
    name: (_) @label)
  (seq_block
    (simple_identifier) @label)
  (par_block
    (simple_identifier) @label)
  (disable_statement
    (hierarchical_identifier
      (simple_identifier) @label))
  (cover_point
    name: (_) @label)
  (cover_cross
    name: (_) @label)
  (bins_or_options
    name: (_) @label)
]

(implicit_class_handle) @variable.builtin

[
  "super"
  "this"
] @variable.builtin

; What a module says of itself to a tool: (* keep *)
(attr_spec
  .
  (simple_identifier) @attribute)

[
  "(*"
  "*)"
] @attribute

; Macros and directives
(text_macro_name
  (simple_identifier) @function.macro)

(text_macro_usage
  [
    "`"
    (simple_identifier)
  ] @function.macro)

(undefine_compiler_directive
  (simple_identifier) @function.macro)

[
  (celldefine_compiler_directive)
  (conditional_compilation_directive)
  (endcelldefine_compiler_directive)
  (endkeywords_directive)
  (resetall_compiler_directive)
  (undefineall_compiler_directive)
  "`__FILE__"
  "`__LINE__"
  "`begin_keywords"
  "`default_nettype"
  "`define"
  "`elsif"
  "`error"
  "`ifdef"
  "`ifndef"
  "`line"
  "`pragma"
  "`timescale"
  "`unconnected_drive"
  "`undef"
] @keyword.directive

(ifdef_condition
  (simple_identifier) @constant)

[
  "`include"
  "include"
] @keyword.control.import

; Literals
[
  (quoted_string)
  (triple_quoted_string)
] @string

(include_compiler_directive
  [
    (quoted_string)
    (system_lib_string)
  ] @string.special.path)

(string_escape_seq) @constant.character.escape

[
  (integral_number)
  (unbased_unsized_literal)
  (unsigned_number)
] @constant.numeric.integer

[
  (fixed_point_number)
  (real_number)
] @constant.numeric.float

[
  (binary_base)
  (decimal_base)
  (hex_base)
  (octal_base)
] @type.builtin

(time_unit) @type

(time_literal
  (unsigned_number) @constant.numeric.integer)

(primary_literal
  (time_literal
    (time_unit) @type))

[
  (primary
    "null" @constant.builtin)
  (primary
    "$" @constant.builtin)
]

"1step" @constant.numeric.integer

; Keywords
[
  "enum"
  (struct_union)
  "typedef"
  "type"
  "class"
  "interface"
  "endclass"
  "endinterface"
  "package"
  "endpackage"
  (module_keyword)
  "endmodule"
  "program"
  "endprogram"
  "checker"
  "endchecker"
  "genvar"
  "localparam"
  "parameter"
  "specparam"
  "covergroup"
  "endgroup"
  "nettype"
  "modport"
  "clocking"
  "endclocking"
  "config"
  "endconfig"
  "primitive"
  "endprimitive"
  "constraint"
  "let"
] @keyword.storage.type

[
  "function"
  "endfunction"
  "task"
  "endtask"
  "property"
  "endproperty"
  "sequence"
  "endsequence"
] @keyword.function

[
  (class_item_qualifier)
  (lifetime)
  (method_qualifier)
  (port_direction)
  (random_qualifier)
  (unique_priority)
  "const"
  "extern"
  "extends"
  "implements"
  "inout"
  "input"
  "local"
  "output"
  "packed"
  "pure"
  "ref"
  "scalared"
  "signed"
  "static"
  "unsigned"
  "var"
  "vectored"
  "virtual"
  "context"
  "default"
  "global"
] @keyword.storage.modifier

[
  "extends"
  "implements"
] @keyword

[
  (always_keyword)
  (bins_keyword)
  (join_keyword)
  "alias"
  "assert"
  "assign"
  "assume"
  "before"
  "begin"
  "bind"
  "cover"
  "coverpoint"
  "cross"
  "deassign"
  "defparam"
  "disable"
  "end"
  "endgenerate"
  "endspecify"
  "expect"
  "final"
  "force"
  "fork"
  "generate"
  "initial"
  "randsequence"
  "release"
  "restrict"
  "solve"
  "specify"
  "table"
  "endtable"
  "timeprecision"
  "timeunit"
  "wait"
  "wait_order"
  "with"
] @keyword

[
  (edge_identifier)
  (timing_check_event_control)
] @keyword.operator

[
  "accept_on"
  "and"
  "dist"
  "first_match"
  "iff"
  "implies"
  "inside"
  "intersect"
  "matches"
  "not"
  "or"
  "reject_on"
  "throughout"
  "within"
] @keyword.operator

[
  (case_keyword)
  "case"
  "else"
  "endcase"
  "if"
  "randcase"
] @keyword.control.conditional

(case_item
  "default" @keyword.control.conditional)

[
  "do"
  "for"
  "foreach"
  "forever"
  "repeat"
  "while"
] @keyword.control.repeat

((jump_statement) @keyword.control.repeat
  (#match? @keyword.control.repeat "^(break|continue)"))

(jump_statement
  "return" @keyword.control.return)

[
  "export"
  "import"
] @keyword.control.import

(gate_instantiation
  .
  (_) @type.builtin)

; Signs
[
  (assignment_operator)
  (event_trigger
    [
      "->"
      "->>"
    ])
  (inc_or_dec_operator)
  (stream_operator)
  (unary_operator)
  "!="
  "!=="
  "!=?"
  "#"
  "##"
  "%"
  "&"
  "&&"
  "&&&"
  "*"
  "**"
  "+"
  "+:"
  "-"
  "-:"
  "->"
  "/"
  "<"
  "<->"
  "<<"
  "<<<"
  "<="
  "="
  "=="
  "==="
  "==?"
  "=>"
  ">"
  ">="
  ">>"
  ">>>"
  "?"
  "@"
  "^"
  "^~"
  "|"
  "|->"
  "|=>"
  "||"
  "~^"
  ".*"
  "*>"
  ":/"
  ":="
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
  "'"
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
  "'{"
] @punctuation.bracket

(one_line_comment) @comment.line

(block_comment) @comment.block
