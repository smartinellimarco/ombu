// https://bblanche.gitlabpages.inria.fr/proverif/manual.pdf, appendix A
const list1 = (rule, sign = ",") => seq(rule, repeat(seq(sign, rule)));

const list = rule => optional(list1(rule));

const PREC = {
  implication: 1,
  parallel: 2,
  or: 3,
  and: 4,
  comparison: 5,
  addition: 6,
  replication: 7,
};

module.exports = grammar({
  name: "proverif",

  extras: $ => [/\s/, $.comment, $.preproc],

  word: $ => $.identifier,

  supertypes: $ => [$._declaration, $._term, $._process],

  conflicts: $ => [
      [$.option],
      [$._term, $.application],
      [$.noninterf_name, $.typed_names],
    // query x, y: t; is a declaration, and query a, b is what is asked
    [$.typed_names, $._term],
    [$.typed_name, $._term],
    [$.typed_name, $.typed_names],
    // let x: t <- m, and let (x, y) = m
    [$._pattern, $.typed_names],
  ],

  rules: {
    file: $ => seq(repeat($._declaration), optional($.main)),
    main: $ =>
      choice(
        seq("process", field("body", $._process)),
        seq("equivalence", field("left", $._process), field("right", $._process)),
      ),

    comment: _ => token(seq("(*", /[^*]*\*+([^)*][^*]*\*+)*/, ")")),

    // A model can go through cpp or m4
    preproc: _ => /#[^\n]*/,

    // Declarations

    _declaration: $ =>
      choice(
        $.channel_declaration,
        $.clauses_declaration,
        $.const_declaration,
        $.crypto_declaration,
        $.elimtrue_declaration,
        $.equation_declaration,
        $.event_declaration,
        $.expand_declaration,
        $.free_declaration,
        $.function_declaration,
        $.lemma_declaration,
        $.letfun_declaration,
        $.macro_definition,
        $.noninterf_declaration,
        $.not_declaration,
        $.nounif_declaration,
        $.param_declaration,
        $.predicate_declaration,
        $.process_declaration,
        $.query_declaration,
        $.reduction_declaration,
        $.set_declaration,
        $.table_declaration,
        $.type_declaration,
        $.weaksecret_declaration,
      ),

    type_declaration: $ => seq("type", field("name", $.identifier), optional($.options), "."),
    channel_declaration: $ => seq("channel", list1(field("name", $.identifier)), "."),
    param_declaration: $ =>
      seq("param", list1(field("name", $.identifier)), optional($.options), "."),

    free_declaration: $ => seq("free", $._constants, "."),
    const_declaration: $ => seq("const", $._constants, "."),
    _constants: $ =>
      seq(list1(field("name", $.identifier)), ":", field("type", $._type), optional($.options)),

    function_declaration: $ =>
      seq(
        "fun",
        field("name", $.identifier),
        field("parameters", $.types),
        ":",
        field("type", $._type),
        optional(seq("reduc", list1($.rule, "otherwise"))),
        optional($.options),
        ".",
      ),

    reduction_declaration: $ => seq("reduc", list1($.rule, ";"), optional($.options), "."),
    equation_declaration: $ => seq("equation", list1($.rule, ";"), optional($.options), "."),
    clauses_declaration: $ => seq("clauses", list1($.rule, ";"), optional("."), "."),

    // forall x: t; f(x) = x
    rule: $ => seq(optional($._forall), $._formula),
    _forall: $ => seq("forall", $._typed, ";"),

    predicate_declaration: $ =>
      seq("pred", field("name", $.identifier), optional($.types), optional($.options), "."),
    table_declaration: $ => seq("table", field("name", $.identifier), $.types, "."),
    event_declaration: $ => seq("event", field("name", $.identifier), optional($.types), "."),

    letfun_declaration: $ =>
      seq("letfun", field("name", $.identifier), optional($.parameters), "=", field("body", $._term), "."),

    process_declaration: $ =>
      seq("let", field("name", $.identifier), optional($.parameters), "=", field("body", $._process), "."),

    set_declaration: $ =>
      seq(
        "set",
        field("name", $.identifier),
        "=",
        field("value", choice($.identifier, $.integer, $.string, $.boolean)),
        ".",
      ),
    boolean: _ => choice("false", "true"),

    query_declaration: $ =>
      seq(
        "query",
        optional(seq($._typed, ";")),
        list1(choice($._facts, $.secret_query, $.putbegin_query), ";"),
        optional($.options),
        ".",
      ),
    secret_query: $ =>
      prec.right(seq("secret", $.identifier, optional($.public_variables), optional($.options))),
    putbegin_query: $ =>
      seq("putbegin", choice("event", "inj-event"), ":", list1($.identifier)),
    public_variables: $ => seq("public_vars", list1($.identifier)),

    // a, b ==> c
    _facts: $ => seq(list1($._term), optional($.public_variables)),

    lemma_declaration: $ =>
      seq(
        choice("axiom", "lemma", "restriction"),
        optional(seq($._typed, ";")),
        list1(seq($._facts, optional($.lemma_scope)), ";"),
        optional($.options),
        ".",
      ),
    lemma_scope: $ =>
      seq("for", "{", choice($.public_variables, $.secret_query), "}"),

    noninterf_declaration: $ =>
      seq("noninterf", optional(seq($._typed, ";")), list1($.noninterf_name), "."),
    noninterf_name: $ => seq($.identifier, optional(seq("among", $.tuple))),
    weaksecret_declaration: $ => seq("weaksecret", $.identifier, "."),
    not_declaration: $ => seq("not", optional(seq($._typed, ";")), $._term, "."),
    elimtrue_declaration: $ => seq("elimtrue", optional(seq($._typed, ";")), $._term, "."),

    nounif_declaration: $ =>
      seq(
        choice("noselect", "nounif", "select"),
        optional(seq($._typed, ";")),
        $._term,
        optional(seq("/", $.integer)),
        optional($.options),
        ".",
      ),

    // def a(b, c) { … }, and expand a(d, e).
    macro_definition: $ =>
      seq(
        "def",
        field("name", $.identifier),
        field("parameters", $.names),
        field("body", $.macro_body),
      ),
    macro_body: $ => seq("{", repeat($._declaration), "}"),
    expand_declaration: $ => seq("expand", field("name", $.identifier), $.names, "."),
    names: $ => seq("(", list($._type), ")"),

    // What only CryptoVerif reads
    crypto_declaration: $ =>
      choice(
        seq("proba", $.identifier, optional($.names), optional($.options), "."),
        seq("letproba", $.identifier, optional($.parameters), "=", $._term, "."),
        seq("proof", $.proof),
        seq(
          "implementation",
          list1(
            seq(
              choice("const", "fun", "table", "type"),
              $.identifier,
              "=",
              choice($.integer, $.string),
              optional($.options),
            ),
            ";",
          ),
          ".",
        ),
      ),
    proof: _ => seq("{", optional(/[^}]+/), "}"),

    // [data, a = b, c = {d, e}]
    options: $ => seq("[", list1($.option, choice(",", ";")), "]"),
    option: $ =>
      seq(
        field("name", choice($.identifier, "pred")),
        optional(
          seq(
            "=",
            field(
              "value",
              choice($.identifier, list1($.string), seq("{", list1($.identifier), "}")),
            ),
          ),
        ),
      ),

    // Types

    _type: $ => choice($.identifier, alias("channel", $.identifier)),
    types: $ => seq("(", list($._type), ")"),

    parameters: $ => seq("(", optional($._typed), ")"),

    // a: t, b, c: u
    _typed: $ => list1(choice($.typed_name, $.typed_names)),
    typed_name: $ => $._name_and_type,
    typed_names: $ => seq($.identifier, ",", choice($.typed_names, $.typed_name)),
    _name_and_type: $ =>
      seq(field("name", $.identifier), ":", field("type", $._type), optional(seq("or", "fail"))),

    // Terms

    _term: $ =>
      choice(
        $.application,
        $.binary_expression,
        $.choice,
        $.event_expression,
        $.fail,
        $.get_expression,
        $.identifier,
        $.if_expression,
        $.insert_expression,
        $.integer,
        $.let_expression,
        $.new_expression,
        $.new_name,
        $.tuple,
        $.wildcard,
      ),

    // a -> b, of a clause
    _formula: $ => seq($._term, optional(seq(choice("->", "<->", "<=>"), $._term))),

    fail: _ => "fail",

    // *x, of a nounif
    wildcard: $ => prec(PREC.replication, seq("*", $.identifier)),

    application: $ =>
      prec.right(
        seq(
          field("name", choice($.identifier, "event", "inj-event", "not", "table", $.projection)),
          field("arguments", $.arguments),
          optional(seq("phase", $.integer)),
          optional(seq("@", $.identifier)),
        ),
      ),
    arguments: $ => seq("(", list($._term), ")"),
    projection: _ => /\d+-proj-[A-Za-z0-9][A-Za-z0-9_']*/,

    choice: $ => seq(choice("choice", "diff"), "[", $._term, ",", $._term, "]"),
    tuple: $ => seq("(", list($._term), ")"),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.implication, "==>"],
          [PREC.or, "||"],
          [PREC.and, "&&"],
        ].map(([level, sign]) =>
          prec.right(
            level,
            seq(field("left", $._term), field("operator", sign), field("right", $._term)),
          ),
        ),
        ...[
          [PREC.comparison, choice("=", "<>", "<=", ">=", "<", ">")],
          [PREC.addition, choice("+", "-")],
        ].map(([level, sign]) =>
          prec.left(
            level,
            seq(field("left", $._term), field("operator", sign), field("right", $._term)),
          ),
        ),
      ),

    // new a, and new a[x = b, !1 = c]: a name that a process made
    new_name: $ => prec.right(seq("new", $.identifier, optional($.bindings))),
    bindings: $ => seq("[", optional(list1($.binding, choice(",", ";"))), "]"),
    binding: $ =>
      choice(
        $.identifier,
        seq(choice($.identifier, seq("!", $.integer)), "=", $._term),
      ),

    new_expression: $ =>
      prec.right(seq(choice($._new, $._sample), ";", field("body", $._term))),
    event_expression: $ => prec.right(seq($._event, ";", field("body", $._term))),
    insert_expression: $ => prec.right(seq($._insert, ";", field("body", $._term))),

    if_expression: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._term),
          "then",
          field("consequence", $._term),
          optional(seq("else", field("alternative", $._term))),
        ),
      ),

    let_expression: $ =>
      prec.right(
        choice(
          seq(
            $._let,
            "in",
            field("body", $._term),
            optional(seq("else", field("alternative", $._term))),
          ),
          seq($._assignment, ";", field("body", $._term)),
        ),
      ),

    get_expression: $ =>
      prec.right(
        seq(
          $._get,
          "in",
          field("body", $._term),
          optional(seq("else", field("alternative", $._term))),
        ),
      ),

    // What a term and a process start with

    _new: $ =>
      seq("new", field("name", $.identifier), optional($.bindings), ":", field("type", $._type)),
    _sample: $ => seq(field("name", $.identifier), "<-R", field("type", $._type)),
    _event: $ =>
      prec.right(
        seq("event", field("name", $.identifier), optional($.arguments), optional($.bindings)),
      ),
    _insert: $ => seq("insert", field("table", $.identifier), $.arguments),
    _let: $ =>
      seq(
        "let",
        choice(
          seq(field("pattern", $._pattern), "=", field("value", $._term)),
          seq($._typed, "suchthat", field("value", $._term), optional($.options)),
        ),
      ),
    _assignment: $ =>
      seq(
        field("pattern", choice($.identifier, $.typed_name)),
        "<-",
        field("value", $._term),
      ),
    _get: $ =>
      seq(
        "get",
        field("table", $.identifier),
        $.patterns,
        optional(seq("suchthat", field("condition", $._term))),
        optional($.options),
      ),

    // Patterns

    _pattern: $ =>
      choice(
        $.addition_pattern,
        $.application_pattern,
        $.choice_pattern,
        $.equal_pattern,
        $.identifier,
        $.integer,
        $.tuple_pattern,
        $.typed_name,
      ),
    patterns: $ => seq("(", list($._pattern), ")"),
    tuple_pattern: $ => seq("(", list($._pattern), ")"),
    application_pattern: $ => seq(field("name", $.identifier), $.patterns),
    choice_pattern: $ => seq("choice", "[", $._pattern, ",", $._pattern, "]"),
    equal_pattern: $ => prec.right(seq("=", $._term)),
    addition_pattern: $ => prec.left(seq($._pattern, "+", $._pattern)),

    // Processes

    _process: $ =>
      choice(
        $.block,
        $.call,
        $.event_process,
        $.foreach_process,
        $.get_process,
        $.if_process,
        $.input_process,
        $.insert_process,
        $.let_process,
        $.new_process,
        $.nil,
        $.output_process,
        $.parallel,
        $.phase_process,
        $.replication,
        $.sync_process,
        $.yield,
      ),

    nil: _ => "0",
    yield: _ => "yield",
    block: $ => seq("(", $._process, ")"),
    call: $ => prec.right(seq(field("name", $.identifier), optional($.arguments))),

    parallel: $ =>
      prec.right(PREC.parallel, seq(field("left", $._process), "|", field("right", $._process))),
    replication: $ =>
      prec(
        PREC.replication,
        seq("!", optional(seq($.identifier, "<=", $.identifier)), field("body", $._process)),
      ),
    foreach_process: $ =>
      prec(
        PREC.replication,
        seq("foreach", $.identifier, "<=", $.identifier, "do", field("body", $._process)),
      ),

    input_process: $ =>
      prec.right(
        seq(
          "in",
          $.input,
          optional($.options),
          optional($._next),
        ),
      ),
    input: $ =>
      seq("(", field("channel", $._term), ",", field("pattern", $._pattern), ")"),
    output_process: $ => prec.right(seq("out", $.output, optional($._next))),
    output: $ => seq("(", field("channel", $._term), ",", field("message", $._term), ")"),
    new_process: $ => prec.right(seq(choice($._new, $._sample), optional($._next))),
    event_process: $ => prec.right(seq($._event, optional($._next))),
    insert_process: $ => prec.right(seq($._insert, optional($._next))),
    phase_process: $ => prec.right(seq("phase", $.integer, optional($._next))),
    sync_process: $ =>
      prec.right(
        seq("sync", $.integer, optional(seq("[", $.identifier, "]")), optional($._next)),
      ),

    if_process: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._term),
          "then",
          field("consequence", $._process),
          optional($._else),
        ),
      ),
    let_process: $ =>
      prec.right(
        choice(
          seq($._let, optional(seq("in", field("body", $._process), optional($._else)))),
          seq($._assignment, optional($._next)),
        ),
      ),
    get_process: $ =>
      prec.right(
        seq(
          $._get,
          optional(seq("in", field("body", $._process))),
          optional($._else),
        ),
      ),

    _next: $ => prec.right(seq(";", field("next", $._process))),
    _else: $ => prec.right(seq("else", field("alternative", $._process))),

    // Words

    identifier: _ => /[A-Za-z_~\u00C0-\u024F][A-Za-z0-9_'\u00C0-\u024F]*/,
    integer: _ => /-?\d+/,
    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), '"'),
    escape_sequence: _ => token.immediate(/\\./),
  },
});
