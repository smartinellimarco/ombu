// LALRPOP, as its own grammar and tokenizer read it:
// https://github.com/lalrpop/lalrpop/blob/master/lalrpop/src/parser/lrgrammar.lalrpop
//
// The code of an action is Rust up to a `,` or a `;` with no bracket open, so its brackets are read here.
const commaSep = rule => optional(commaSep1(rule));

const commaSep1 = rule => seq(rule, repeat(seq(",", rule)), optional(","));

module.exports = grammar({
  name: "lalrpop",

  word: $ => $.identifier,

  extras: $ => [/\s/, $.line_comment, $.block_comment],

  rules: {
    source_file: $ =>
      seq(repeat($.shebang_attribute), repeat($.use), repeat($.attribute), $.grammar, repeat($._item)),

    shebang_attribute: _ => token(/#!\[([^\[\]]|\[[^\[\]]*\])*\]/),

    use: _ => token(/use\s[^;]+;/),

    // `grammar<'a>(scale: i32) where T: Copy;`
    grammar: $ => seq("grammar", optional($.type_parameters), optional($.parameters), optional($.where_clause), ";"),

    type_parameters: $ => seq("<", commaSep(choice($.lifetime, $._type_name)), ">"),

    parameters: $ => seq("(", commaSep($.parameter), ")"),

    parameter: $ => seq(field("name", $.identifier), ":", field("type", $._type)),

    where_clause: $ => seq("where", commaSep($.where_predicate)),

    where_predicate: $ => seq(optional($.for_lifetimes), choice($.lifetime, $._type), ":", $._bounds),

    _bounds: $ => seq($._bound, repeat(seq("+", $._bound)), optional("+")),

    _bound: $ => choice($.lifetime, seq(optional($.for_lifetimes), choice($._path, $.generic_type, $.function_type))),

    for_lifetimes: $ => seq("for", $.type_parameters),

    _item: $ => choice($.use, $.match, $.extern, $.nonterminal),

    // `#[precedence(level = "1")]`
    attribute: $ => seq("#", "[", $._attribute, "]"),

    _attribute: $ =>
      seq(
        field("name", $.identifier),
        optional(choice(seq("=", $.string), seq("(", commaSep(alias($._attribute, $.attribute_argument)), ")"))),
      ),

    // match { "a", r"[0-9]+" => NUM } else { _ }
    match: $ => seq("match", $.match_block, repeat(seq("else", $.match_block))),

    match_block: $ => seq("{", commaSep($.match_item), "}"),

    match_item: $ =>
      choice("_", seq($._literal, optional(seq("=>", choice($._literal, alias($.identifier, $.terminal), $.skip))))),

    skip: _ => seq("{", "}"),

    // extern { type Location = usize; enum Token { "a" => Token::A(<i32>) } }
    extern: $ => seq("extern", "{", repeat(choice($.associated_type, $.enum)), "}"),

    associated_type: $ => seq("type", $._type_name, "=", $._type, ";"),

    enum: $ => seq("enum", $._type, "{", commaSep($.conversion), "}"),

    conversion: $ =>
      seq(repeat($.attribute), choice($._literal, alias($.identifier, $.terminal)), "=>", field("pattern", $._pattern)),

    _pattern: $ =>
      choice(
        $._path,
        $.enum_pattern,
        $.struct_pattern,
        $.tuple_pattern,
        $.chosen_type,
        $.string,
        $.character,
        "_",
        "..",
      ),

    enum_pattern: $ => seq($._path, "(", commaSep($._pattern), ")"),

    struct_pattern: $ => seq($._path, "{", commaSep(choice($.field_pattern, "..")), "}"),

    field_pattern: $ => seq(field("name", $.identifier), ":", $._pattern),

    tuple_pattern: $ => seq("(", commaSep($._pattern), ")"),

    chosen_type: $ => seq("<", $._type, ">"),

    // pub Comma<T>: Vec<T> = { ... };
    nonterminal: $ =>
      seq(
        repeat($.attribute),
        optional($.visibility),
        field("name", choice($.identifier, $.escape)),
        optional($.macro_parameters),
        optional(seq(":", field("type", $._type))),
        "=",
        choice(seq($.alternative, ";"), seq($.alternatives, optional(";"))),
      ),

    macro_parameters: $ => seq(token.immediate("<"), commaSep($.identifier), ">"),

    visibility: $ => seq("pub", optional(seq("(", optional("in"), $._path, ")"))),

    alternatives: $ => seq("{", commaSep($.alternative), "}"),

    alternative: $ =>
      seq(
        repeat($.attribute),
        choice(seq(repeat1($._symbol), optional($.condition), optional($.action)), seq(optional($.condition), $.action)),
      ),

    condition: $ => seq("if", $.identifier, choice("==", "!=", "~~", "!~"), $.string),

    // Symbols

    _symbol: $ => choice($.binding, $._repeated),

    // `<a>`, `<mut a: B>` and `<(a, b): C>`
    binding: $ => seq("<", optional(seq($._bound_name, ":")), $._repeated, ">"),

    _name: $ => seq(optional("mut"), field("name", $.identifier)),

    tuple_name: $ => seq("(", repeat1(seq($._bound_name, ",")), optional($._bound_name), ")"),

    _bound_name: $ => choice($._name, $.tuple_name),

    _repeated: $ => choice($._symbol_atom, $.repetition),

    repetition: $ => seq($._repeated, choice("*", "+", "?")),

    _symbol_atom: $ =>
      choice(
        alias($.identifier, $.symbol_name),
        $.escape,
        $.macro_call,
        $._literal,
        $.group,
        alias("@L", $.location),
        alias("@R", $.location),
        alias("!", $.error),
      ),

    macro_call: $ => seq(field("name", $.identifier), token.immediate("<"), commaSep($._symbol), ">"),

    group: $ => seq("(", repeat($._symbol), ")"),

    escape: _ => /`[^`\n]*`/,

    // Actions

    action: $ => choice("=>@L", "=>@R", seq(choice("=>", "=>?"), optional($.code))),

    code: $ => repeat1($._code),

    _code: $ =>
      choice(
        $._code_text,
        $._code_string,
        $.placeholder,
        seq("(", repeat($._code_inside), ")"),
        seq("[", repeat($._code_inside), "]"),
        seq("{", repeat($._code_inside), "}"),
      ),

    _code_inside: $ => choice($._code, ",", ";"),

    // `<>`, all that was bound
    placeholder: _ => "<>",

    _code_text: _ => token(prec(-1, /[^\s()\[\]{},;"'\/<>]+|[\/<>']/)),

    _code_string: _ =>
      token(
        choice(
          /b?"([^"\\]|\\(.|\n))*"/,
          /b?r"[^"]*"/,
          /b?r#"([^"]|"+[^"#])*"+#/,
          /'([^'\\\n]|\\[^\n][^'\n]*)'/,
        ),
      ),

    // Types

    _type: $ =>
      choice(
        $._path,
        $.generic_type,
        $.dynamic_type,
        $.tuple_type,
        $.slice_type,
        $.reference_type,
        $.symbol_type,
      ),

    _path: $ => choice($._type_name, $.path),

    path: $ =>
      seq(choice("::", seq(optional("::"), repeat1(seq(alias($.identifier, $.namespace), "::")))), $._type_name),

    _type_name: $ => alias($.identifier, $.type_identifier),

    generic_type: $ =>
      seq($._path, "<", commaSep(choice($.lifetime, $._type, $.type_binding)), ">"),

    type_binding: $ => seq($._type_name, "=", $._type),

    dynamic_type: $ => seq("dyn", choice($._path, $.generic_type, seq(optional($.for_lifetimes), $.function_type))),

    function_type: $ => prec.right(seq($._path, "(", commaSep($._type), ")", optional(seq("->", $._type)))),

    tuple_type: $ => seq("(", commaSep($._type), ")"),

    slice_type: $ => seq("[", $._type, "]"),

    reference_type: $ => seq("&", optional($.lifetime), optional("mut"), $._type),

    // `#Expr#`, the type of a symbol
    symbol_type: $ => seq("#", $._symbol, "#"),

    lifetime: _ => /'[A-Za-z_]\w*/,

    // Literals

    _literal: $ => choice($.string, $.regex),

    string: $ =>
      seq('"', repeat(choice($.escape_sequence, token.immediate(prec(2, /[^"\\]+/)))), token.immediate('"')),

    escape_sequence: _ => token.immediate(/\\(x[0-9a-fA-F]{2}|u\{[0-9a-fA-F]+\}|(.|\n))/),

    regex: $ =>
      choice(
        seq('r"', optional(alias(token.immediate(prec(2, /[^"]+/)), $.regex_content)), token.immediate('"')),
        seq('r#"', optional(alias(token.immediate(prec(2, /([^"]|"+[^"#])+/)), $.regex_content)), token.immediate(/"+#/)),
        seq(
          'r##"',
          optional(alias(token.immediate(prec(2, /([^"]|"+[^"#]|"+#[^"#])+/)), $.regex_content)),
          token.immediate(/"+##/),
        ),
      ),

    character: _ => /'([^'\\\n]|\\[^\n][^'\n]*)'/,

    identifier: _ => /(r#)?[_\p{XID_Start}][\p{XID_Continue}]*/,

    line_comment: _ => token(/\/\/[^\n]*/),

    block_comment: _ => token(/\/\*([^*]|\*+[^*\/])*\*+\//),
  },
});
