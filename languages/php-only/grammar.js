// inherits: _php

module.exports = grammar(upstream, {
  name: "php_only",

  rules: {
    ...php,

    // The code of a template is often only an expression, the arguments of a call or what a loop goes over
    program: $ =>
      seq(
        optional($.php_tag),
        repeat($.statement),
        optional(choice(
          seq($.expression, repeat(seq(",", $.expression)), optional(",")),
          seq($.expression, alias(/as/i, "as"), choice(alias($.foreach_pair, $.pair), $._foreach_value)),
        )),
        optional($.php_end_tag),
      ),
  },
});
