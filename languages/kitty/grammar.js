module.exports = grammar(upstream, {
  name: "kitty",

  rules: {
    // A command, a font or a path: all of the line.
    string_option: ($, original) => {
      original.members[1].content = alias(/[^\s][^\n]*/, $.string);
      return original;
    },

    // map f1 x
    function: _ => token(prec(1, /f([1-9]|[12][0-9]|3[0-5])/)),

    special: ($, original) => choice(original, "esc"),

    // enabled_layouts tall:bias=50;full_size=1,stack
    layout_list: $ =>
      seq(
        $.layout,
        optional($.layout_options),
        repeat(seq(token.immediate(","), alias($.layout_, $.layout), optional($.layout_options))),
      ),

    layout_options: _ => token.immediate(/:[^\s,]+/),

    cursor_blink_interval: $ =>
      seq(
        alias("cursor_blink_interval", $.option_name),
        field("interval", $.number),
        repeat(field("ease", choice($.ease, alias(/ease(-in|-out|-in-out)?|linear|step-(start|end)/, $.ease)))),
      ),
  },
});
