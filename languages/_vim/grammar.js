// What a script of before Vim 9 and one of after have in common. The grammar of the repository is for Neovim: this has the
// commands, the tuples and the shifts of Vim too, https://vimhelp.org/vim9.txt.html

// The names of commands that only Vim has, in the order of `CommandClass` in `patches/vim.patch`.
const ONLY_IN_VIM = [
  "_name_var",
  "_name_def",
  "_name_enddef",
  "_name_class",
  "_name_endclass",
  "_name_interface",
  "_name_endinterface",
  "_name_enum",
  "_name_endenum",
  "_name_type",
  "_name_import",
  "_name_export",
  "_name_member",
  "_name_abstract",
  "_name_legacy",
  "_name_vim9",
];

// The levels of the repository, with one more for the shifts: https://vimhelp.org/eval.txt.html#expression-syntax
const PREC = { TERNARY: 0, OR: 1, AND: 2, COMPARE: 3, SHIFT: 4, PLUS: 5, MULTI: 6, UNARY: 7, POSTFIX: 8 };
const COMPARISONS = ["==", "!=", ">", ">=", "<", "<=", "=~", "!~", "is", "isnot"];

const list_of = rule => seq(rule, repeat(seq(",", rule)));

const externals = ($, original) => {
  const after = original.findIndex(token => token.name === "_name_unknown") + 1;

  return [
    ...original.slice(0, after),
    ...ONLY_IN_VIM.map(name => $[name]),
    ...original.slice(after),
    $._vim9_block,
  ];
};

// Text from the scanner, which is more than one token when a line goes on in another.
const text_of = ($, token, node) => choice(alias($[token], node), alias($["_several" + token], node));

// A command and what comes after its name.
const command_of = ($, name, args) =>
  seq(
    optional($._modifiers),
    optional(field("range", text_of($, "_range", $.range))),
    field("name", alias(name, $.command_name)),
    optional($.bang),
    optional(args),
  );

const rest_of_line = $ => field("arguments", text_of($, "_arg_line", $.arguments));

const operation = ($, operator) =>
  seq(field("left", $._expression), field("operator", operator), field("right", $._expression));

const binary_operation = concatenation => $ =>
  choice(
    prec.right(PREC.TERNARY, operation($, "??")),
    prec.left(PREC.OR, operation($, "||")),
    prec.left(PREC.AND, operation($, "&&")),
    ...COMPARISONS.flatMap(it => [it, it + "#", it + "?"]).map(it => prec.left(PREC.COMPARE, operation($, it))),
    ...["<<", ">>"].map(it => prec.left(PREC.SHIFT, operation($, it))),
    ...["+", "-", ...concatenation].map(it => prec.left(PREC.PLUS, operation($, it))),
    ...["*", "/", "%"].map(it => prec.left(PREC.MULTI, operation($, it))),
  );

const ternary_expression = colon => $ =>
  prec.right(
    PREC.TERNARY,
    seq(
      field("condition", $._expression),
      "?",
      field("left", $._expression),
      colon($),
      field("right", $._expression),
    ),
  );

// `:command`, whose text can be a block of Vim 9.
const command_statement = block => $ =>
  command_of(
    $,
    $._name_command,
    seq(
      repeat($.command_attribute),
      optional(
        seq(
          field("defined", alias(/[A-Z][a-zA-Z0-9]*/, $.command_name)),
          optional(field("replacement", choice(text_of($, "_arg_line", $.arguments), block($)))),
        ),
      ),
    ),
  );

const both = {
  // It goes on with the line above: https://vimhelp.org/repeat.txt.html#line-continuation
  line_continuation: _ => /\n[ \t]*\\/,

  integer_literal: _ =>
    token(choice(/0[xX][0-9a-fA-F]+('[0-9a-fA-F]+)*/, /0[bB][01]+('[01]+)*/, /0[oO][0-7]+('[0-7]+)*/, /[0-9]+('[0-9]+)*/)),

  float_literal: _ => /[0-9]+('[0-9]+)*\.[0-9]+([eE][+-]?[0-9]+)?/,

  option: _ => /&([lg]:)?([a-zA-Z_][a-zA-Z0-9_]*|t_[^ \t\r\n]{2})/,

  tuple: $ =>
    seq("(", optional(seq($._expression, ",", optional(seq(list_of($._expression), optional(","))))), ")"),

  _value: ($, original) => choice(original, $.tuple),
};
