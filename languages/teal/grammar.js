// https://teal-language.org/book/grammar.html
const list = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "teal",

  rules: {
    // local type Args = require("tlcli.args").Args
    _type_def: ($, original) =>
      choice(
        original,
        seq("type", field("name", $.identifier), "=", field("value", alias($.required_type, $.type_index))),
      ),

    required_type: $ =>
      seq(alias("require", $.identifier), $.arguments, repeat(seq(".", $.identifier))),

    // function(string, any...): any...
    _partype: ($, original) => choice(original, field("type", $.variadic_type)),

    return_type: ($, original) => choice(original, prec.dynamic(10, seq("(", $.variadic_type, ")"))),

    // ... with no type
    _annotated_var_arg: ($, original) => choice(original, "..."),

    // A name that is also a word of the language
    record_field: ($, original) =>
      choice(original, seq(field("key", alias("macroexp", $.identifier)), ":", field("type", $._type))),

    record_body: $ =>
      seq(
        optional(field("is_types", seq("is", list($._type)))),
        optional(field("where", seq("where", $._expression))),
        optional(seq("{", alias($._type, $.record_array_type), "}")),
        repeat(
          choice(
            $._record_entry,
            alias("userdata", $.userdata),
            field("metamethod", alias($.metamethod_annotation, $.metamethod)),
          ),
        ),
        "end",
      ),

    escape_sequence: _ =>
      token.immediate(prec(3, /\\([abfnrtvz"'\\\n]|x[0-9a-fA-F]{2}|[0-9]{1,3}|u\{[0-9a-fA-F]+\})/)),
  },
});
