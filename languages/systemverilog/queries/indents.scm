[
  (seq_block)
  (par_block)
  (generate_block)
  (checker_declaration)
  (class_declaration)
  (clocking_declaration)
  (config_declaration)
  (covergroup_declaration)
  (interface_class_declaration)
  (interface_declaration)
  (module_declaration)
  (package_declaration)
  (program_declaration)
  (property_declaration)
  (sequence_declaration)
  (specify_block)
  (udp_declaration)
  (case_statement)
  (function_body_declaration)
  (generate_region)
  (task_body_declaration)
] @indent

; What goes between brackets
[
  (assignment_pattern)
  (bins_or_empty)
  (concatenation)
  (constraint_block)
  (hierarchical_instance)
  (list_of_port_declarations)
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
  "]"
  "}"
  (join_keyword)
] @outdent

; What is left without its end
(ERROR
  [
    "begin"
    "fork"
    "generate"
    "covergroup"
    "class"
    "package"
    "function"
    "task"
    "property"
    "sequence"
    (case_keyword)
    (module_keyword)
  ] @indent @extend)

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
          (_) @_body))) @indent
    .)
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
(([
  (net_assignment
    "=" @_sign
    .
    (_) @_value)
  (param_assignment
    "=" @_sign
    .
    (_) @_value)
  (nonblocking_assignment
    "<=" @_sign
    .
    (_) @_value)
  (operator_assignment
    (assignment_operator) @_sign
    .
    (_) @_value)
]) @indent
  (#not-same-line? @_sign @_value))

((conditional_expression
  "?" @_sign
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
