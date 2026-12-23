[
  (impl_machine_decl
    (machine_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (spec_machine_decl
    (machine_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (state_decl
    "{"
    .
    (_)* @class.inside
    "}")
] @class.around

[
  (p_fun_decl
    (function_body
      "{"
      .
      (_)* @function.inside
      "}"))
  (state_entry
    (anon_event_handler
      (function_body
        "{"
        .
        (_)* @function.inside
        "}")))
  (state_exit
    (no_param_anon_event_handler
      (function_body
        "{"
        .
        (_)* @function.inside
        "}")))
  (on_event_do_action
    (anon_event_handler
      (function_body
        "{"
        .
        (_)* @function.inside
        "}")))
] @function.around

[
  (safety_test_decl
    (mod_expr) @test.inside)
  (refinement_test_decl
    (mod_expr) @test.inside)
] @test.around

(fun_param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(rvalue_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(enum_elem_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
