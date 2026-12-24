// The terms and the types of HOL4, what a script writes between “ and ”
// https://hol-theorem-prover.org/logic-frontmatter
//
// Who writes a theory makes its notation, so there's no table of operators to read a term with: a term
// is a run of applications and signs, and only what binds a name or closes a bracket has a shape.

const LETTER = "a-zA-Z\\u0370-\\u03ba\\u03bc-\\u03ff\\u2100-\\u214f\\u{1D400}-\\u{1D7FF}";
const REST = "0-9'_\\u2080-\\u209c\\u2070-\\u2079\\u207f\\u02b0-\\u02b8\\u1d2c-\\u1d6a\\u1d9b-\\u1dbf\\ua673";
const NAME = `[${LETTER}_]('[\\u00b2\\u00b3\\u00b9]|[${LETTER}${REST}])*`;
const SIGN =
  "\\u1d2c-\\u1d6a\\u207a-\\u207e!%&*+\\-\\/<=>?@\\\\^|~#\\u00a1-\\u00aa\\u00ac-\\u00ba\\u00bc-\\u00bf\\u00d7\\u00f7\\u2020-\\u203a\\u2190-\\u2207\\u2209-\\u26ff\\u27c0-\\u27e5\\u27f0-\\u2982\\u2989-\\u2bff\\ua78f";

module.exports = grammar({
  name: "hol",

  externals: $ => [$.comment],

  extras: $ => [/\s/, $.comment],

  word: $ => $.name,

  inline: $ => [$._item],

  rules: {
    source_file: $ => repeat($._item),

    _item: $ =>
      choice(
        $.application,
        $._alone,
        $._literal,
        $.binder,
        $.annotation,
        $.label,
        $.operator,
        $.word_operator,
        alias($._other_sign, $.operator),
        ".",
        ",",
        ";",
        "|",
        "case",
        "do",
        "else",
        "if",
        "in",
        "let",
        "od",
        "of",
        "then",
        "and",
        "updated_by",
        "with",
      ),

    // `f x (y + z)`
    application: $ => prec.right(seq(field("function", $._head), repeat1($._argument))),

    _alone: $ => prec(-1, $._head),

    _head: $ => choice($.name, $.access, $.qualified_name, $.sign_name, $.antiquotation, $.paren),

    _argument: $ => choice($._head, $._literal),

    _literal: $ =>
      choice($.number, $.string, $.character, $.type_variable, $.list, $.set, $.record, $.brackets),

    // `a.b`
    access: $ =>
      prec.left(
        2,
        seq(
          field("record", $._head),
          field("name", alias($._field, $.field)),
        ),
      ),

    _field: _ => token.immediate(new RegExp(`\\.${NAME}`, "u")),

    name: _ => new RegExp(NAME, "u"),

    // `min$=`, `list$MAP`
    qualified_name: $ =>
      seq(
        field("theory", alias($._theory, $.theory)),
        field(
          "name",
          choice(
            alias($._immediate_name, $.name),
            alias($._immediate_number, $.number),
            alias($._immediate_sign, $.operator),
          ),
        ),
      ),

    _theory: _ => new RegExp(`${NAME}\\$`, "u"),

    _immediate_name: _ => token.immediate(new RegExp(NAME, "u")),

    _immediate_number: _ => token.immediate(/[0-9]+/),

    _immediate_sign: _ => token.immediate(/[^\s\w'"()\[\]{},;`]+|,/),

    // `$+` is `+` as any other function, and `$var$(a b)` has a name of any signs.
    sign_name: _ =>
      token(
        choice(
          new RegExp(`\\$([^\\s\\w'"()\\[\\]{},;.\`$]+|,|;|'|${NAME})`, "u"),
          /\$var\$\((\\.|[^)\\])*\)/,
        ),
      ),

    // `!x y::P. a`, `λ(x, y). a`: what is bound is of all that follows, and `LEAST P` binds nothing.
    binder: $ =>
      prec.right(
        seq(
          field("sign", alias($._binder_sign, $.operator)),
          field("parameters", $.parameters),
          optional(seq(".", field("body", repeat($._item)))),
        ),
      ),

    // `~?x. a` is `~(?x. a)`.
    _binder_sign: _ =>
      choice(
        token(/[~¬]*(\?!?|!|@|\\|λ|∀|∃!?|ε)/),
        "FCP",
        "LEAST",
        "OLEAST",
        "oleast",
        "some",
      ),

    parameters: $ =>
      prec.right(
        repeat1(
          choice(
            $.name,
            $.sign_name,
            alias($._parameter_paren, $.paren),
            $.antiquotation,
            $.annotation,
            $.restriction,
            ",",
          ),
        ),
      ),

    _parameter_paren: $ =>
      seq(
        "(",
        repeat(
          choice(
            $.name,
            $.sign_name,
            $.number,
            alias($._parameter_paren, $.paren),
            $.antiquotation,
            $.annotation,
            $.restriction,
            $.operator,
            ",",
          ),
        ),
        ")",
      ),

    restriction: $ => prec.right(seq(choice("::", "∈"), repeat1($._argument))),

    // `x:num -> 'a list`
    annotation: $ => prec.right(seq(":", field("type", $.type))),

    // `'a list -> num`. What goes after `:^ty` is no longer of the type.
    type: $ =>
      prec.right(
        seq(
          optional(alias($._type_sign, $.operator)),
          $._type_run,
          repeat(seq(alias($._type_sign, $.operator), $._type_run)),
        ),
      ),

    _type_run: $ =>
      prec.right(
        choice(
          $.antiquotation,
          seq(
            choice(
              alias($.name, $.type_name),
              alias($.qualified_name, $.qualified_type),
              $.type_variable,
              $.number,
              $.type_arguments,
            ),
            repeat(
              choice(
                alias($.name, $.type_name),
                alias($.qualified_name, $.qualified_type),
                $.dimension,
              ),
            ),
          ),
        ),
      ),

    _type_sign: _ => choice("->", "→", "#", "×", "+", "**", "|->", "↦"),

    type_arguments: $ => seq("(", optional(seq($.type, repeat(seq(",", $.type)))), ")"),

    // `:bool[32]`
    dimension: $ => seq(alias(token.immediate("["), "["), $.type, "]"),

    paren: $ =>
      seq("(", choice(repeat($._item), alias($._binder_sign, $.operator)), ")"),

    list: $ => seq("[", repeat($._item), "]"),

    set: $ => seq("{", repeat($._item), "}"),

    record: $ => seq("<|", repeat($._item), "|>"),

    brackets: $ =>
      choice(
        seq("⟦", repeat($._item), "⟧"),
        seq("⟨", repeat($._item), "⟩"),
        seq("⦇", repeat($._item), "⦈"),
        seq("❲", repeat($._item), "❳"),
        seq("⦃", repeat($._item), "⦄"),
      ),

    // `[~rule1:]`, the name of a clause
    label: _ => token(/\[[~\/\\∧ ]*[A-Za-z0-9_']*(\[[^\]\n]*\])?[^\[\]\n:;]*:\]/),

    // What is of the language that has the quotation: `^x`, `^(f x)`
    antiquotation: $ => seq("^", choice(alias($._immediate_name, $.name), $.code)),

    code: $ => seq(token.immediate("("), repeat(choice($._code, $._inner_code)), ")"),

    _inner_code: $ => seq("(", repeat(choice($._code, $._inner_code)), ")"),

    _code: _ => token(prec(-1, choice(/[^()"\s]+/, /"([^"\\]|\\(.|\n))*"/))),

    type_variable: _ => /'[A-Za-z][A-Za-z0-9_']*/,

    number: _ => token(/(0x[0-9A-Fa-f_]+|0b[01_]+|[0-9][0-9_]*(\.[0-9]+)?)[a-z]?/),

    string: $ =>
      choice(
        seq('"', repeat(choice($._string_text, $.escape)), token.immediate('"')),
        seq("«", repeat(choice(alias($._literal_text, $._string_text), $.escape)), token.immediate("»")),
      ),

    _string_text: _ => token.immediate(prec(1, /[^"\\]+/)),

    _literal_text: _ => token.immediate(prec(1, /[^»\\]+/)),

    escape: _ => token.immediate(/\\([abtnvfr"\\]|\^.|[0-9]{3}|u[0-9A-Fa-f]{4}|\s+\\)/),

    character: _ => /#"([^"\\]|\\([^0-9]|[0-9]{3}))"/,

    // What HOL has between two names, and other theories more
    word_operator: _ =>
      choice(
        "CROSS",
        "DELETE",
        "DIFF",
        "DIV",
        "EXP",
        "IN",
        "INSERT",
        "INTER",
        "MOD",
        "NOTIN",
        "O",
        "PSUBSET",
        "RINTER",
        "RSUBSET",
        "RUNION",
        "SUBSET",
        "UNION",
        "o",
      ),

    // `:-` is one, `:` isn't, and `a <[ b ]` is what some theories have for a substitution.
    operator: _ => token(choice(new RegExp(`:?[${SIGN}][${SIGN}\\u1d2c-\\u1d6a\\u1d9b-\\u1dbf\\u2070-\\u209c]*`, "u"), /:::+/, "<[")),

    _other_sign: $ => choice("::", "∈", ":=", "..", "...", "'", "$", $._type_sign),
  },
});
