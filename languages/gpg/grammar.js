// https://www.gnupg.org/documentation/manuals/gnupg/GPG-Configuration.html
//
// A line has the name of an option of the command, with no dashes, and what the option takes.
module.exports = grammar({
  name: "gpg",

  extras: _ => [/[ \t\r\f]/],

  rules: {
    config: $ => seq(optional($._line), repeat(seq($._newline, optional($._line)))),

    _newline: _ => /\n/,

    _line: $ => choice($.comment, $.option),

    comment: _ => token(prec(1, /#[^\n]*/)),

    option: $ =>
      choice(
        seq(field("name", $.name), repeat(field("value", choice($._value, $.string)))),
        // What a filter has between quotes is an expression.
        seq(field("name", alias($._filter_name, $.name)), repeat(field("value", choice($._value, $.quote)))),
      ),

    _filter_name: _ => /(--)?(export|import|list)-filter/,

    name: _ => /(--)?[a-z][a-z0-9-]*/,

    _value: $ => choice($.number, $.key, $.url, $.modifier, $.word, $.operator),

    // `2y` and `20240102T030405!` too
    number: _ => /[0-9]+[dwmy]?|[0-9]{8}T[0-9]{6}!?/,

    modifier: _ => token(prec(1, "sensitive:")),

    quote: _ => choice('"', "'"),

    key: _ => /(0[xX])?([0-9A-Fa-f]{8}|[0-9A-Fa-f]{16}|[0-9A-Fa-f]{40})!?/,

    url: _ => /[a-z][a-z0-9+]*:\/\/[^\s]+/,

    string: _ => token(choice(/"([^"\\\n]|\\.)*"/, /'([^'\\\n]|\\.)*'/)),

    word: _ => /[^\s,="'<>&|!%][^\s,="<>&|]*|%[^\s,="<>&|]*/,

    operator: _ => choice(",", "=", "<", ">", "&", "|", "!", "&&", "||", "<=", ">=", "=~", "!~", "<>", "==", "!="),
  },
});
