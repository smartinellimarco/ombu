// https://agda.readthedocs.io/en/latest/language/lexical-structure.html
// https://github.com/agda/agda/blob/master/src/full/Agda/Syntax/Parser/Parser.y
const NAME = /([^\s.;{}()@"'\\_]|\\[^\sa-zA-Z.;{}()@"_]|_[^\s.;{}()@"])[^\s.;{}()@"]*/;

const paren = (...rule) => seq("(", ...rule, ")");

const brace = (...rule) => seq("{", ...rule, "}");

const instance = (...rule) => choice(seq("{{", ...rule, "}}"), seq("⦃", ...rule, "⦄"));

const enclosed = (...rule) => choice(paren(...rule), brace(...rule), instance(...rule));

const separated = rule => seq(repeat(";"), optional(seq(rule, repeat(seq(repeat1(";"), rule)), repeat(";"))));

// The lines of a column, the one of the first
const block = ($, rule, open = $._open) =>
  seq(
    open,
    rule,
    repeat(seq(choice($._next, seq(repeat1(";"), optional($._next))), rule)),
    repeat(";"),
    $._close,
  );

// What follows a `{-`, with others inside
const comment = depth => {
  const text = [/[^{\-]/, /-+[^{}\-]/, /-*\{+[^{\-]/];

  if (depth > 0) {
    text.push(seq(/-*\{+-/, comment(depth - 1)));
  }

  return seq(repeat(choice(...text)), /-+\}/);
};

// {-# FOREIGN GHC {-# NOINLINE a #-} #-}
const pragma = depth => {
  const text = [/[^{#]/, /#+[^{#\-]/, /#+-[^}]/, /\{[^{\-]/, /\{-[^#]/];

  if (depth > 0) {
    text.push(seq("{-#", pragma(depth - 1)));
  }

  return seq(repeat(choice(...text)), /#+-\}/);
};

const goal = depth => {
  const text = [/[^{!]/, /!+[^{}!]/, /!*\{+[^{!]/];

  if (depth > 0) {
    text.push(seq(/!*\{+!/, goal(depth - 1)));
  }

  return seq(repeat(choice(...text)), /!+\}/);
};

module.exports = grammar({
  name: "agda",

  externals: $ => [$._open, $._open_let, $._open_below, $._next, $._close, $._open_idiom, $._recovering],

  extras: $ => [/\s/, $.comment, $.pragma],

  word: $ => $.id,

  // The words that are no name anywhere
  reserved: {
    global: _ => [
      "abstract",
      "constructor",
      "data",
      "do",
      "field",
      "forall",
      "import",
      "in",
      "infix",
      "infixl",
      "infixr",
      "instance",
      "let",
      "macro",
      "module",
      "mutual",
      "open",
      "pattern",
      "postulate",
      "primitive",
      "private",
      "record",
      "syntax",
      "unquoteDecl",
      "unquoteDef",
      "variable",
      "where",
      "with",
    ],
  },

  conflicts: $ => [
    [$.module_name, $.atom],
    [$.field_assignment, $._qid],
    [$.record_assignments, $.untyped_binding],
  ],

  inline: $ => [$._name, $._atoms, $._bindings],

  rules: {
    source_file: $ => optional(block($, $._declaration)),

    comment: _ => token(choice(/--.*/, seq("{-", comment(3)))),

    // Before the names, that can be the same: `1` is a number and `1'` a name
    integer: _ => /-?(\d[\d_]*|0x[\da-fA-F_]+|0b[01_]+)/,

    float: _ => /-?\d[\d_]*(\.\d[\d_]*([eE][+\-]?\d+)?|[eE][+\-]?\d+)/,

    pragma: _ => token(prec(1, seq("{-#", pragma(1)))),

    _declaration: $ =>
      choice(
        $.function,
        $.data,
        $.record,
        $.record_constructor,
        $.record_directive,
        $.fields,
        $.generalize,
        $.infix,
        $.mutual,
        $.abstract,
        $.private,
        $.instance,
        $.macro,
        $.opaque,
        $.postulate,
        $.primitive,
        $.unfolding,
        $.open,
        $.import,
        $.module,
        $.module_macro,
        $.syntax,
        $.pattern,
        $.unquote_decl,
      ),

    // Functions

    function: $ =>
      seq(
        repeat($.attribute),
        choice(
          seq(alias($.lhs_decl, $.lhs), alias($.rhs_decl, $.rhs)),
          seq($.lhs, optional($.rhs), optional($.where)),
        ),
      ),

    lhs_decl: $ => alias($._patterns, $.function_name),

    rhs_decl: $ => seq(":", $.expr),

    lhs: $ =>
      seq($._patterns, repeat(choice($.rewrite_equations, $.with_expressions, $.using_expressions))),

    rhs: $ => seq("=", $.expr),

    // `f x | yes p | no q`
    _patterns: $ => prec.right(seq($._application, repeat(seq("|", $._application)))),

    rewrite_equations: $ => seq("rewrite", $._with),

    with_expressions: $ => seq("with", $._with),

    using_expressions: $ => seq("using", $._with),

    _with: $ => seq($._with_expression, repeat(seq("|", $._with_expression))),

    _with_expression: $ =>
      seq(
        optional(seq($._application, choice("←", "<-"))),
        $.with_expression,
        optional(seq("in", $._name)),
      ),

    with_expression: $ => seq(repeat($._domain), $._application),

    where: $ =>
      seq(
        optional(seq("module", $.module_name, optional($.bindings))),
        "where",
        optional(block($, $._declaration)),
      ),

    // Types

    data: $ =>
      seq(
        choice("data", "codata"),
        repeat($.attribute),
        alias($._qid, $.data_name),
        optional($.bindings),
        optional(seq(":", $.expr)),
        optional(seq("where", optional(block($, $._declaration)))),
      ),

    // More than the `record a where` of an expression, that no declaration starts with
    record: $ =>
      prec(
        1,
        seq(
          "record",
          repeat($.attribute),
          alias($._qid, $.record_name),
          optional($.bindings),
          optional(seq(":", $.expr)),
          optional(seq("where", optional(block($, $._declaration)))),
        ),
      ),

    // `constructor a; field` has no block
    record_constructor: $ =>
      seq("constructor", choice($._constructor, block($, $._constructor, $._open_below))),

    _constructor: $ => seq(repeat1($._name), optional(seq(":", $.expr))),

    record_directive: _ =>
      choice("inductive", "coinductive", "eta-equality", "no-eta-equality", "pattern"),

    fields: $ => seq("field", optional(block($, $.signature))),

    generalize: $ => seq("variable", optional(block($, $.signature))),

    signature: $ =>
      choice(
        seq(
          repeat($.attribute),
          optional("overlap"),
          repeat1($._field_names),
          ":",
          $.expr,
          optional(seq("=", $.expr)),
        ),
        seq("instance", block($, $.signature)),
      ),

    _field_names: $ =>
      seq(
        optional(choice(".", "..")),
        choice($._field_name, enclosed(repeat($.attribute), repeat1($._field_name))),
      ),

    _field_name: $ => choice(alias($.id, $.field_name), "_"),

    // Blocks

    infix: $ =>
      seq(choice("infix", "infixl", "infixr"), choice($.integer, $.float), repeat1($._name)),

    mutual: $ => seq(optional("interleaved"), "mutual", optional(block($, $._declaration))),

    abstract: $ => seq("abstract", optional(block($, $._declaration))),

    private: $ => seq("private", optional(block($, $._declaration))),

    instance: $ => seq("instance", optional(block($, $._declaration))),

    macro: $ => seq("macro", optional(block($, $._declaration))),

    opaque: $ => seq("opaque", optional(block($, $._declaration))),

    postulate: $ => seq("postulate", optional(block($, $._declaration))),

    primitive: $ => seq("primitive", optional(block($, $._declaration))),

    unfolding: $ => seq("unfolding", repeat($._qid)),

    // Modules

    module: $ =>
      seq(
        "module",
        repeat($.attribute),
        $.module_name,
        optional($.bindings),
        "where",
        optional(block($, $._declaration)),
      ),

    module_macro: $ =>
      seq(
        optional("open"),
        "module",
        repeat($.attribute),
        $.module_name,
        optional($.bindings),
        "=",
        $.module_application,
        repeat($.import_directive),
      ),

    module_application: $ => seq($.module_name, optional($._atoms)),

    open: $ =>
      seq(
        "open",
        choice($.import, seq($.module_name, optional($._atoms), repeat($.import_directive))),
      ),

    import: $ =>
      prec.right(
        seq(
          "import",
          repeat($.attribute),
          $.module_name,
          optional(seq("as", alias($._qid, $.module_name))),
          optional($._atoms),
          repeat($.import_directive),
        ),
      ),

    module_name: $ => $._qid,

    import_directive: $ =>
      choice(
        "public",
        seq(choice("using", "hiding"), paren(separated(seq(optional("module"), $._name)))),
        seq("renaming", paren(separated($.renaming))),
      ),

    renaming: $ =>
      seq(
        optional("module"),
        $._name,
        "to",
        optional(seq(choice("infix", "infixl", "infixr"), choice($.integer, $.float))),
        $._name,
      ),

    // The rest

    syntax: $ => seq("syntax", $._name, repeat($.atom), "=", repeat1($.atom)),

    pattern: $ => seq("pattern", $._name, repeat($.atom), "=", $.expr),

    unquote_decl: $ =>
      choice(
        seq("unquoteDecl", repeat($._name), "=", $.expr),
        seq("unquoteDecl", "data", $._name, "constructor", repeat($._name), "=", $.expr),
        seq("unquoteDef", repeat($._name), "=", $.expr),
      ),

    attribute: $ =>
      seq("@", choice($.integer, $._qid, paren(optional("tactic"), $.expr))),

    // Expressions

    _arrow: _ => choice("->", "→"),

    expr: $ => seq(repeat($._domain), $._patterns),

    // `A →`, `(a : A) (b : B) →` and `∀ a b →`
    _domain: $ =>
      seq(
        choice(repeat1($.typed_binding), seq(repeat($.attribute), $._atoms), $.forall),
        $._arrow,
      ),

    forall: $ => seq(choice("∀", "forall"), $._bindings),

    _atoms: $ => repeat1($.atom),

    // Only the last one can be a function with no parentheses
    _application: $ =>
      choice(
        $._atoms,
        seq(optional($._atoms), choice($.lambda, $.let, $.do)),
        seq($._atoms, $.forall, $._arrow, $.expr),
      ),

    lambda: $ =>
      seq(
        choice("λ", "\\"),
        repeat($.attribute),
        choice(
          seq($._bindings, optional(seq($._arrow, $.expr))),
          brace(
            $._clause,
            repeat(seq(repeat1(";"), $._clause)),
            repeat(";"),
          ),
          seq("where", optional(block($, $._clause))),
        ),
      ),

    _clause: $ => choice($.lambda_clause, alias($.absurd_clause, $.lambda_clause)),

    lambda_clause: $ => seq(optional($._atoms), $._arrow, $.expr),

    // `λ { () }`, that is also what a parameter in braces looks like
    absurd_clause: $ => prec(-1, $._atoms),

    let: $ => seq("let", $.declarations, "in", $.expr),

    declarations: $ => block($, $._declaration, $._open_let),

    do: $ => seq("do", block($, $._statement)),

    _statement: $ =>
      choice(
        alias($.let_statement, $.let),
        seq($.stmt, optional($.do_where)),
      ),

    let_statement: $ => seq("let", $.declarations),

    stmt: $ => seq(optional(seq($._application, choice("←", "<-"))), $.expr),

    do_where: $ => seq("where", block($, $._clause)),

    atom: $ =>
      choice(
        $._qid,
        $.integer,
        $.float,
        $.string,
        $.char,
        $.goal,
        "...",
        "…",
        "quote",
        "quoteTerm",
        "unquote",
        enclosed(optional($._inside)),
        seq(alias($._open_idiom, "(|"), optional($.expr), "|)"),
        seq("⦇", optional($.expr), "⦈"),
        seq($.id, "@", $.atom),
        seq(choice(".", ".."), $.atom),
        $.record_assignments,
      ),

    // `{x = y}` and `(i = i0)`
    _inside: $ => choice($.expr, seq($._application, "=", $.expr)),

    record_assignments: $ =>
      prec.right(
        seq(
          "record",
          optional(choice($._qid, paren($.expr))),
          choice(
            brace(separated($._assignment)),
            seq("where", optional(block($, $._declaration))),
          ),
        ),
      ),

    _assignment: $ => choice($.field_assignment, $.module_assignment),

    field_assignment: $ => seq(alias($.id, $.field_name), "=", $.expr),

    module_assignment: $ => seq($.module_name, optional($._atoms), repeat($.import_directive)),

    // Bindings

    bindings: $ => $._bindings,

    _bindings: $ => repeat1(choice($.typed_binding, $.untyped_binding)),

    typed_binding: $ =>
      seq(
        optional(choice(".", "..")),
        choice(
          enclosed(
            repeat($.attribute),
            $._application,
            optional(seq("=", $.expr)),
            ":",
            $.expr,
          ),
          paren($.open),
          paren("let", $.declarations),
        ),
      ),

    untyped_binding: $ =>
      seq(
        optional(choice(".", "..")),
        choice(
          $.bid,
          seq($.bid, "@", $.atom),
          enclosed(optional(seq(repeat($.attribute), $._application, optional(seq("=", $.expr))))),
        ),
      ),

    bid: $ => $._name,

    // Names

    _name: $ => choice($.id, "_"),

    id: _ => NAME,

    _qid: $ => choice(alias($.id, $.qid), $.qid, "_"),

    qid: _ => token(seq(repeat1(seq(NAME, token.immediate("."))), NAME)),

    string: _ => /"([^"\\\n]|\\[^\n]|\\\s*\n\s*\\)*"/,

    char: _ => /'([^'\\\n]|\\'|\\[^'\n]+)'/,

    goal: _ => token(choice("?", seq("{!", goal(3)))),
  },
});
