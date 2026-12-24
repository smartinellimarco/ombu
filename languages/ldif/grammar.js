// https://www.rfc-editor.org/rfc/rfc2849
// https://www.rfc-editor.org/rfc/rfc4514
//
// Paragraphs of lines. A line that starts with a blank goes on with the one above, anywhere.

const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "ldif",

  externals: $ => [$._line, $._gap],

  extras: _ => [/[ \t]/, /\r?\n /],

  word: $ => $.attribute_type,

  rules: {
    source_file: $ => seq(optional($._gap), optional(seq(sep1($._paragraph, $._gap), optional($._gap)))),

    _paragraph: $ => choice($.record, seq(sep1($.comment, $._line), optional(seq($._line, $.record)))),

    record: $ => prec.right(seq($._entry, repeat(seq($._line, choice($._entry, $.comment))))),

    _entry: $ => choice($.name, $.change_type, $.new_name, $.modification, $.attribute),

    // dn: cn=a,dc=b
    name: $ =>
      seq(choice("dn", "DN"), choice(seq(":", optional($.distinguished_name)), seq("::", optional($.base64)))),

    // changetype: modify
    change_type: $ =>
      seq(
        choice("changetype", "changeType"),
        ":",
        field("type", choice("add", "delete", "moddn", "modify", "modrdn")),
      ),

    // newrdn: cn=b
    new_name: $ =>
      seq(
        choice("newrdn", "newRDN", "newsuperior", "newSuperior"),
        choice(seq(":", optional($.distinguished_name)), seq("::", optional($.base64))),
      ),

    // The lines of `add: mail`, up to a `-`
    modification: $ =>
      prec.right(
        seq(
          field("operation", choice("add", "delete", "increment", "replace")),
          ":",
          $._description,
          repeat(seq($._line, choice($.attribute, $.comment))),
          optional(seq($._line, "-")),
        ),
      ),

    attribute: $ =>
      seq(
        $._description,
        choice(
          seq(":", field("value", optional($.value))),
          seq("::", field("value", optional($.base64))),
          seq(":<", field("value", optional($.url))),
        ),
      ),

    // cn;lang-es
    _description: $ => seq(field("name", $.attribute_type), repeat(seq(";", field("option", $.option)))),

    distinguished_name: $ => sep1($.relative_name, choice(",", ";")),

    // cn=a+uid=b
    relative_name: $ => sep1(choice($.name_part, alias($._placeholder, $.value)), "+"),

    name_part: $ => seq(field("name", $.attribute_type), "=", field("value", optional(alias($._name_value, $.value)))),

    _name_value: $ => repeat1(choice($._characters, $.quoted, $.escape_sequence)),

    _characters: _ => /([^,;+\\"\s]|\r?\n )([^,;+\\"\r\n]|\r?\n )*/,

    quoted: $ => seq('"', repeat(choice(token.immediate(/([^"\\\r\n]|\r?\n )+/), $.escape_sequence)), '"'),

    escape_sequence: _ => token.immediate(/\\([0-9a-fA-F]{2}|[^\r\n])/),

    // dn: ${suffix}
    _placeholder: _ => /[\w.\-]*[^\w.\-\s,;+=\\"][^,;+=\\"\r\n]*/,

    attribute_type: _ => /[a-zA-Z0-9]([\w.\-]|\r?\n )*/,

    option: _ => /[\w\-]+/,

    value: _ => /([^\s]|\r?\n )([^\r\n]|\r?\n )*/,

    base64: _ => /[a-zA-Z0-9+\/=]([a-zA-Z0-9+\/=]|\r?\n )*/,

    url: _ => /[^\s]([^\r\n]|\r?\n )*/,

    comment: _ => /#([^\r\n]|\r?\n )*/,
  },
});
