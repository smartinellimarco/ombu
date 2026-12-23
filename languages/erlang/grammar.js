module.exports = grammar(upstream, {
  name: "erlang",

  conflicts: ($, original) => original.concat([[$._macro_body_expr, $.catch_clause]]),

  rules: {
    // catch
    //   ?WITH_STACKTRACE(Class, Reason, Stack)
    //     raise(Stack)
    catch_clause: ($, original) =>
      choice(original, seq(field("pat", $.macro_call_expr), field("body", alias($._open_body, $.clause_body)))),

    _open_body: $ => prec.right(seq($._expr, repeat(seq(",", $._expr)))),

    // -define(WITH_STACKTRACE(Class, Reason, Stack), Class:Reason:Stack ->).
    _macro_def_replacement: ($, original) => choice(original, $.replacement_catch),

    replacement_catch: $ =>
      seq(
        field("class", $.try_class),
        field("pat", $._catch_pat),
        field("stack", optional($.try_stack)),
        "->",
        repeat(seq($._expr, ",")),
      ),
  },
});
