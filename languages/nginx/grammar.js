// https://nginx.org/en/docs/beginners_guide.html#conf_structure
//
// A directive is words up to a `;` or a block. What a word is comes from `ngx_conf_read_token`: it ends in
// a blank, a `;` or a `{`, and a quote or a `#` in the middle of one is as any other character.

const PIECE = /([^\s;{}"'#$\\=~]|\\(.|\r?\n))([^\s;{$\\=]|\\(.|\r?\n))*/;
const NUMBER = /\d+(\.\d+)?(%|[kKmMgG]|r\/[sm])?|(\d+(ms|[smhdwMy]))+/;
const PATTERN = /([^\s;{}"'#\\]|\\.)([^\s;{\\]|\\.)*/;

// `if ($a ~ ^/(b|c)$)`: the parentheses of a pattern are in pairs
const PLAIN = "([^\\s;{}\"'()\\\\]|\\\\.)";
const PAIR = `\\((${PLAIN}|\\((${PLAIN}|\\(${PLAIN}*\\))*\\))*\\)`;
const PATTERN_IN_PARENTHESES = new RegExp(`(${PLAIN}|${PAIR})+`);

module.exports = grammar({
  name: "nginx",

  externals: $ => [$.lua_code, $._recovery],

  extras: $ => [/\s/, $.comment],

  rules: {
    conf: $ => repeat($._directive),

    // Of the tokens that match as much, the first one here is
    lua_name: _ => /\w+_by_lua_block/,
    name: _ => /[A-Za-z_]\w*/,
    number: _ => NUMBER,
    address: _ => /(\d{1,3}(\.\d{1,3}){3}|\[[0-9a-fA-F:.]*\]|\*)(:\d+)?(\/\d+)?/,

    _directive: $ =>
      choice(
        $.directive,
        $.block_directive,
        $.map_directive,
        $.if_directive,
        $.location_directive,
        $.rewrite_directive,
        $.lua_directive,
      ),

    // listen 80 default_server;
    directive: $ => seq(field("name", choice($.name, $.word)), repeat($._argument), ";"),

    // upstream a { … }
    block_directive: $ => seq(field("name", $.name), repeat($._argument), field("body", $.block)),

    block: $ => seq("{", repeat($._directive), "}"),

    // The block of these has pairs of a value and another
    map_directive: $ =>
      seq(
        field("name", alias(choice("charset_map", "geo", "map", "split_clients", "types"), $.name)),
        repeat($._argument),
        field("body", $.map_block),
      ),

    map_block: $ => seq("{", repeat(choice($.map_entry, alias($.map_setting, $.directive))), "}"),

    map_setting: $ =>
      seq(
        field(
          "name",
          alias(choice("delete", "hostnames", "include", "proxy", "proxy_recursive", "ranges", "volatile"), $.name),
        ),
        repeat($._argument),
        ";",
      ),

    map_entry: $ =>
      seq(
        field("key", choice(alias("default", $.default), $._value, $.regex)),
        repeat1(field("value", $._argument)),
        ";",
      ),

    if_directive: $ =>
      seq(field("name", alias("if", $.name)), "(", field("condition", $._condition), ")", field("body", $.block)),

    _condition: $ => choice($.variable, $.binary_condition, $.file_condition),

    binary_condition: $ =>
      seq(
        field("left", $.variable),
        choice(
          seq(field("operator", choice("=", "!=")), field("right", optional(choice($.string, alias($.word_in_condition, $.word))))),
          seq(
            field("operator", choice("~", "~*", "!~", "!~*")),
            field("right", alias(choice($._quoted_pattern, $._pattern_in_condition), $.regex)),
          ),
        ),
      ),

    // !-e $request_filename
    file_condition: $ =>
      seq(field("operator", $.file_operator), field("file", choice($.string, alias($.word_in_condition, $.word)))),

    file_operator: _ => /!?-[fdex]/,

    word_in_condition: $ =>
      seq(choice($.variable, $._text_in_condition), repeat(choice($._immediate_variable, $._more_text_in_condition))),
    _text_in_condition: _ => /[^\s;{}"'#$()]+/,
    _more_text_in_condition: _ => token.immediate(/[^\s;{$()]+/),

    // location ~* \.(png|jpg)$ { … }
    location_directive: $ =>
      seq(
        field("name", alias("location", $.name)),
        choice(
          seq(optional(field("modifier", choice("=", "^~"))), field("path", $._value)),
          seq(field("modifier", choice("~", "~*")), field("path", alias(choice($._quoted_pattern, $._pattern), $.regex))),
        ),
        field("body", $.block),
      ),

    // rewrite ^/a/(.*)$ /b/$1 last;
    rewrite_directive: $ =>
      seq(
        field("name", alias("rewrite", $.name)),
        field("pattern", alias(choice($._quoted_pattern, $._pattern), $.regex)),
        repeat($._argument),
        ";",
      ),

    // content_by_lua_block { ngx.say("a") }
    lua_directive: $ =>
      seq(field("name", alias($.lua_name, $.name)), repeat($._argument), field("body", $.lua_block)),
    lua_block: $ => seq("{", optional($.lua_code), "}"),

    _argument: $ => choice($._value, $.attribute, $.regex),
    _value: $ => choice(alias($.name, $.word), $.word, $.string, $.number, $.address, $.variable),

    // max_fails=3
    attribute: $ =>
      seq(field("name", $.name), token.immediate("="), field("value", optional($._immediate_value))),
    _immediate_value: $ => choice(alias($.immediate_word, $.word), alias($.immediate_number, $.number)),
    immediate_number: _ => token.immediate(NUMBER),
    immediate_word: $ => $._pieces,

    word: $ =>
      choice(
        seq(choice($._text, $.variable), $._pieces),
        $._text,
        // `a$b`: with no variable it is all one token
        seq(choice($.name, $.number, $.address), $._immediate_variable, optional($._pieces)),
      ),
    _pieces: $ => repeat1(choice($._immediate_variable, $._more_text, token.immediate("="))),
    _text: _ => choice(PIECE, "$", "="),
    _more_text: _ => token.immediate(/([^\s;{$\\=]|\\(.|\r?\n)|\$)([^\s;{$\\]|\\(.|\r?\n))*/),

    // server_name ~^(www\.)?a\.com$;
    regex: $ => seq(choice("~", "~*"), alias(token.immediate(PATTERN), $.pattern)),
    _pattern: $ => alias($._bare_pattern, $.pattern),
    _bare_pattern: _ => PATTERN,
    _pattern_in_condition: $ => alias($._bare_pattern_in_condition, $.pattern),
    _bare_pattern_in_condition: _ => PATTERN_IN_PARENTHESES,
    _quoted_pattern: $ =>
      choice(
        seq('"', alias(token.immediate(prec(1, /([^"\\]|\\(.|\n))+/)), $.pattern), '"'),
        seq("'", alias(token.immediate(prec(1, /([^'\\]|\\(.|\n))+/)), $.pattern), "'"),
      ),

    string: $ =>
      choice(
        seq('"', repeat(choice($.escape_sequence, $._immediate_variable, token.immediate(/[^"\\$]+|\$/))), token.immediate('"')),
        seq("'", repeat(choice($.escape_sequence, $._immediate_variable, token.immediate(/[^'\\$]+|\$/))), token.immediate("'")),
      ),
    escape_sequence: _ => token.immediate(/\\(.|\r?\n)/),

    variable: _ => /\$(\w+|\{\w+\})/,
    _immediate_variable: $ => alias(token.immediate(/\$(\w+|\{\w+\})/), $.variable),

    comment: _ => token(prec(-1, /#[^\n]*/)),
  },
});
