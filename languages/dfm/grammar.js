// The forms of Delphi and Lazarus, as their streams of components are written as text:
// https://docwiki.embarcadero.com/Libraries/en/System.Classes.ObjectBinaryToText
const kw = word => alias(token(new RegExp(word.replace(/[a-z]/g, c => `[${c}${c.toUpperCase()}]`))), word);

module.exports = grammar({
  name: "dfm",

  extras: $ => [/\s/, "\ufeff"],

  word: $ => $.identifier,

  rules: {
    source_file: $ => repeat($.object),

    // object Button1: TButton [2] … end
    object: $ =>
      seq(
        field("kind", choice(kw("object"), kw("inherited"), kw("inline"))),
        optional(seq(field("name", $.identifier), ":")),
        field("class", $.type_identifier),
        optional($.index),
        repeat($.property),
        repeat($.object),
        kw("end"),
      ),

    type_identifier: $ => $._dotted,

    index: $ => seq("[", $.number, "]"),

    property: $ => seq(field("name", $.property_name), "=", field("value", $._value)),

    // Font.Name
    property_name: $ => seq($.identifier, repeat(seq(".", $.identifier))),

    _value: $ => choice($.boolean, $.nil, $.name, $.number, $.string, $.set, $.list, $.collection, $.binary),

    // Of a constant, a component or a method: `clWindow`, `Form2.Image1`
    name: $ => $._dotted,

    _dotted: $ => prec.right(seq($.identifier, repeat(seq(".", $.identifier)))),

    boolean: _ => choice(kw("false"), kw("true")),

    nil: _ => kw("nil"),

    number: _ => token(choice(/-?[0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)?[cCdDsSwW]?/, /-?\$[0-9a-fA-F]+/)),

    // 'It''s'#13#10 +
    //   'b'
    string: $ => seq($._piece, repeat(choice($._next_piece, seq("+", $._piece)))),

    _piece: $ => choice($._quoted, $.character),

    _next_piece: $ => choice($._next_quoted, alias($._next_character, $.character)),

    _quoted: $ => seq("'", $._rest_of_quoted),

    _next_quoted: $ => seq(alias(token.immediate("'"), "'"), $._rest_of_quoted),

    _rest_of_quoted: $ =>
      seq(repeat(choice($.string_content, $.escape_sequence)), alias(token.immediate(prec(1, "'")), "'")),

    string_content: _ => token.immediate(/[^'\r\n]+/),

    escape_sequence: _ => token.immediate(prec(2, "''")),

    character: _ => /#\$?[0-9a-fA-F]+/,

    _next_character: _ => token.immediate(/#\$?[0-9a-fA-F]+/),

    set: $ => seq("[", optional(seq($._value, repeat(seq(",", $._value)))), "]"),

    list: $ => seq("(", repeat($._value), ")"),

    collection: $ => seq("<", repeat($.item), ">"),

    item: $ => seq(kw("item"), optional($.index), repeat($.property), kw("end")),

    // What a component writes in its own way: an image
    binary: $ => seq("{", repeat($.bytes), "}"),

    bytes: _ => /[0-9a-fA-F]+/,

    identifier: _ => /[A-Za-z_\u0080-\ufefe][A-Za-z0-9_\u0080-\ufefe]*/,
  },
});
