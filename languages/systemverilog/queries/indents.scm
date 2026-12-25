; inherits: _semicolon
[
  (case_statement)
  (checker_declaration)
  (class_declaration)
  (clocking_declaration)
  (config_declaration)
  (continuous_assign)
  (covergroup_declaration)
  (function_body_declaration)
  (generate_block)
  (generate_region)
  (interface_class_declaration)
  (par_block)
  (property_declaration)
  (seq_block)
  (sequence_declaration)
  (specify_block)
  (task_body_declaration)
] @indent

; Each one from its own line, which can be below its attributes
[
  (interface_declaration
    (_
      "interface" @anchor))
  (interface_declaration
    "interface" @anchor)
  (module_declaration
    (_
      (module_keyword) @anchor))
  (module_declaration
    (module_keyword) @anchor)
  (package_declaration
    "package" @anchor)
  (program_declaration
    (_
      "program" @anchor))
  (program_declaration
    "program" @anchor)
  (udp_declaration
    (_
      "primitive" @anchor))
  (udp_declaration
    "primitive" @anchor)
] @indent

; What goes between brackets
[
  (bins_or_empty)
  (hierarchical_instance)
  (parameter_port_list)
  (parameter_value_assignment)
  (range_list)
  (system_tf_call)
  (tf_call)
  (method_call_body)
] @indent

[
  (data_type
    "{" @anchor)
  (function_body_declaration
    "(" @anchor)
  (task_body_declaration
    "(" @anchor)
] @indent

[
  "end"
  "endcase"
  "endchecker"
  "endclass"
  "endclocking"
  "endconfig"
  "endfunction"
  "endgenerate"
  "endgroup"
  "endinterface"
  "endmodule"
  "endpackage"
  "endprimitive"
  "endprogram"
  "endproperty"
  "endsequence"
  "endspecify"
  "endtable"
  "endtask"
  ")"
  (join_keyword)
] @outdent

; The one statement below a header
([
  (initial_construct
    (statement_or_null
      (statement
        (statement_item
          (_) @_body))) @indent)
  (final_construct
    (_
      (statement_item
        (_) @_body)) @indent)
  (always_construct
    (statement
      (statement_item
        (procedural_timing_control_statement
          (_)
          .
          (statement_or_null
            (statement
              (statement_item
                (_) @_body))) @indent))))
  (loop_statement
    (statement_or_null
      (statement
        (statement_item
          (_) @_body))) @indent)
  (loop_statement
    "foreach"
    (statement
      (statement_item
        (_) @_body)) @indent)
  (case_item
    ":"
    .
    (statement_or_null
      (statement
        (statement_item
          (_) @_body))) @indent)
] @anchor
  (#not-kind-eq? @_body "seq_block" "par_block"))

; An `else if` goes on from its `if`
((conditional_statement
  (statement_or_null
    (statement
      (statement_item
        (_) @_body))) @indent) @anchor
  (#not-kind-eq? @_body "seq_block" "par_block" "conditional_statement"))

; A value below its sign
((_
  [
    "<="
    "="
    (assignment_operator)
  ] @_sign
  .
  [
    (block_comment)
    (one_line_comment)
  ]*
  .
  (_) @_value) @indent
  (#kind-eq? @indent "net_assignment" "nonblocking_assignment" "operator_assignment" "param_assignment")
  (#not-same-line? @_sign @_value))

((conditional_expression
  "?" @_sign
  .
  [
    (block_comment)
    (one_line_comment)
  ]*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

[
  (block_comment)
  (triple_quoted_string)
] @opaque

[
  (conditional_compilation_directive)
  (default_nettype_compiler_directive)
  (include_compiler_directive)
  (text_macro_definition)
  (timescale_compiler_directive)
  (undefine_compiler_directive)
] @aside

; An `endif goes where its `ifdef is
(conditional_compilation_directive
  [
    "`ifdef"
    "`ifndef"
    "`elsif"
    "`else"
  ] @opener)

(conditional_compilation_directive
  [
    "`elsif"
    "`else"
    "`endif"
  ] @closer)

; What is left open
(ERROR
  [
    "begin"
    "case"
    "checker"
    "class"
    "covergroup"
    "fork"
    "function"
    "generate"
    "interface"
    "package"
    "program"
    "property"
    "sequence"
    "specify"
    "table"
    "task"
    (case_keyword)
    (module_ansi_header)
    (module_keyword)
    (module_nonansi_header)
  ] @opener) @indent @extend

(ERROR
  [
    "<="
    "="
    "always_comb"
    "always_ff"
    "do"
    "else"
    "final"
    "forever"
    "initial"
    (event_control)
  ] @indent @extend)

(ERROR
  [
    "for"
    "foreach"
    "if"
    "repeat"
    "while"
  ] @opener
  "("
  ")" @indent @extend)
