// FIRRTL as CIRCT reads it, with what the versions before 4 had.
// https://github.com/chipsalliance/firrtl-spec
const sep1 = (rule, by) => seq(rule, repeat(seq(by, rule)));

const list = rule => optional(seq(sep1(rule, ","), optional(",")));

// The words a statement starts with are also names: `mem.read.en <= UInt(1)`.
const STARTS = [
  "class", "cmem", "connect", "define", "group", "infer", "input", "inst", "layer", "mem", "module", "node",
  "object", "option", "output", "rdwr", "read", "reg", "registry", "skip", "smem", "type", "wire", "write",
];

module.exports = grammar({
  name: "firrtl",

  externals: $ => [$._newline, $._indent, $._dedent, $._recovery],

  extras: $ => [/\s/, $.comment, $.info],

  word: $ => $._word,

  rules: {
    source_file: $ => optional(sep1(choice($.version, $.circuit, $._declaration, $._statement), $._newline)),

    version: $ => seq("FIRRTL", "version", $.number),

    circuit: $ =>
      prec.right(
        seq("circuit", field("name", $._name), ":", optional($.annotations), optional(field("body", alias($._declarations, $.block)))),
      ),

    _declarations: $ => seq($._indent, sep1($._declaration, $._newline), $._dedent),

    // `%[[{"class": "..."}]]`
    annotations: $ => seq("%", $.json),

    json: $ => seq("[", repeat($._json), "]"),

    _json: $ => choice(/[^\s"\[\]]+/, $._json_string, seq("[", repeat($._json), "]")),

    _json_string: _ => token(prec(1, /"([^"\\\n]|\\.)*"/)),

    // Declarations

    _declaration: $ =>
      choice(
        $.module,
        $.class,
        $.layer,
        $.formal,
        $.type_alias,
        $.option_declaration,
        $.domain,
      ),

    module: $ =>
      prec.right(
        seq(
          optional("public"),
          choice("module", "extmodule", "intmodule"),
          field("name", $._name),
          repeat($.requirement),
          ":",
          optional(field("body", $.block)),
        ),
      ),

    // `enablelayer A.B`, `requires "lib"`
    requirement: $ =>
      seq(choice("enablelayer", "knownlayer", "requires"), sep1(choice($.path, $.string), ",")),

    path: $ => prec.right(sep1($._name, ".")),

    _dotted: $ => seq($._name, repeat1(seq(".", $._name))),

    class: $ =>
      prec.right(seq(choice("class", "extclass"), field("name", $._name), ":", optional(field("body", $.block)))),

    // `layer A, bind, "dir":`
    layer: $ =>
      prec.right(
        seq(
          choice("layer", "declgroup"),
          field("name", $._name),
          repeat(seq(",", choice("bind", "inline", $.string))),
          ":",
          optional(field("body", alias($._declarations, $.block))),
        ),
      ),

    formal: $ =>
      prec.right(
        seq(
          choice("formal", "simulation"),
          field("name", $._name),
          "of",
          field("module", $._name),
          repeat(seq(",", $.assignment)),
          optional(seq(":", optional(field("body", $.block)))),
        ),
      ),

    type_alias: $ => seq("type", field("name", $._name), "=", field("type", $._type)),

    option_declaration: $ =>
      prec.right(
        seq("option", field("name", $._name), ":", optional(field("body", alias($._cases, $.block)))),
      ),

    _cases: $ => seq($._indent, sep1($._name, $._newline), $._dedent),

    domain: $ =>
      prec.right(
        seq("domain", field("name", $._name), ":", optional(field("body", alias($._fields, $.block)))),
      ),

    _fields: $ => seq($._indent, sep1($.field, $._newline), $._dedent),

    // Statements

    block: $ => seq($._indent, sep1($._statement, $._newline), $._dedent),

    _suite: $ => choice($.block, $._statement),

    _statement: $ =>
      choice(
        $.port,
        $.node,
        $.wire,
        $.register,
        $.memory,
        $.memory_port,
        $.instance,
        $.instance_choice,
        $.connect,
        $.invalidate,
        $.define,
        $.assignment,
        $.when,
        $.match,
        $.layer_block,
        $.contract,
        $.command,
        "skip",
      ),

    port: $ =>
      seq(field("direction", choice("input", "output")), field("name", $._name), ":", field("type", $._type), optional($.domains)),

    // `domains [A, B]`
    domains: $ => seq("domains", "[", list($._name), "]"),

    node: $ => seq("node", field("name", $._name), "=", field("value", $._expression)),

    wire: $ =>
      seq(
        choice("wire", "cmem", "smem", "registry"),
        field("name", $._name),
        ":",
        field("type", $._type),
        optional(seq(",", $.option)),
        optional($.domains),
      ),

    option: _ => choice("old", "new", "undefined"),

    // `regreset r : UInt<8>, clock, reset, UInt<8>(0)`
    register: $ =>
      prec.right(
        seq(
          choice("reg", "regreset"),
          field("name", $._name),
          ":",
          field("type", $._type),
          repeat1(seq(optional(","), $._expression)),
          optional(seq("with", ":", $._reset)),
        ),
      ),

    _reset: $ => choice($.reset, seq("(", $.reset, ")"), seq($._indent, choice($.reset, seq("(", $.reset, ")")), $._dedent)),

    reset: $ => seq("reset", "=>", "(", $._expression, ",", $._expression, ")"),

    memory: $ =>
      prec.right(
        seq("mem", field("name", $._name), ":", optional(field("body", alias($._memory_fields, $.block)))),
      ),

    _memory_fields: $ => seq($._indent, sep1($.memory_field, $._newline), $._dedent),

    // `data-type => UInt<8>`
    memory_field: $ =>
      seq(field("name", $._name), "=>", field("value", choice($.number, $.option, sep1($._type, ",")))),

    memory_port: $ =>
      seq(
        choice("infer", "read", "write", "rdwr"),
        "mport",
        field("name", $._name),
        "=",
        field("memory", $._expression),
        ",",
        $._expression,
      ),

    instance: $ =>
      seq(
        choice("domain", "inst", "object"),
        field("name", $._name),
        "of",
        field("module", $._name),
        optional(field("arguments", $.arguments)),
        optional($.domains),
      ),

    instance_choice: $ =>
      prec.right(
        seq(
          "instchoice",
          field("name", $._name),
          "of",
          field("module", $._name),
          optional(","),
          field("option", $._name),
          ":",
          optional(field("body", alias($._choices, $.block))),
        ),
      ),

    _choices: $ => seq($._indent, sep1($.choice, $._newline), $._dedent),

    choice: $ => seq(field("name", $._name), "=>", field("module", $._name)),

    connect: $ =>
      choice(
        seq(
          choice("connect", "propassert", "propassign", "registry_insert"),
          field("left", $._expression),
          ",",
          field("right", $._expression),
        ),
        // Before version 4
        seq(field("left", $._target), choice("<=", "<-"), field("right", $._expression)),
      ),

    invalidate: $ => choice(seq("invalidate", $._expression), seq($._target, "is", "invalid")),

    define: $ =>
      seq(choice("define", "domain_define"), field("left", $._expression), "=", field("right", $._expression)),

    _target: $ => choice($._name, $.member_expression, $.subscript_expression),

    // `defname = Name`, `parameter WIDTH = 8` and `intrinsic = name`
    assignment: $ =>
      seq(
        choice(field("name", alias(choice("defname", "intrinsic"), $.identifier)), seq(optional("parameter"), field("name", $._name))),
        "=",
        field("value", choice($._expression, $.array, $.object)),
      ),

    array: $ => seq("[", list(choice($._expression, $.array, $.object)), "]"),

    object: $ => seq("{", list($.assignment), "}"),

    when: $ =>
      prec.right(
        seq(
          "when",
          field("condition", $._expression),
          ":",
          optional(field("consequence", $._suite)),
          optional($.else_clause),
        ),
      ),

    else_clause: $ => prec.right(seq("else", choice($.when, seq(":", optional($._suite))))),

    match: $ =>
      prec.right(
        seq("match", field("value", $._expression), ":", optional(field("body", alias($._branches, $.block)))),
      ),

    _branches: $ => seq($._indent, sep1($.case, $._newline), $._dedent),

    case: $ =>
      prec.right(
        seq(
          field("pattern", $._name),
          optional(seq("(", field("name", $._name), ")")),
          ":",
          optional($._suite),
        ),
      ),

    layer_block: $ =>
      prec.right(seq(choice("layerblock", "group"), field("name", $.path), ":", optional(field("body", $.block)))),

    // `contract a, b = c, d:`
    contract: $ =>
      prec.right(
        seq(
          "contract",
          optional(seq(sep1($._name, ","), "=", sep1($._expression, ","))),
          ":",
          optional(field("body", $.block)),
        ),
      ),

    // `printf(clock, en, "%d", x) : name`
    command: $ => seq(choice($.call, $.intrinsic), optional(seq(":", field("label", $._name)))),

    // Expressions

    _expression: $ =>
      choice(
        $._name,
        $.number,
        $.string,
        $.member_expression,
        $.subscript_expression,
        $.call,
        $.intrinsic,
        $.generic_type,
        $.enum_type,
      ),

    member_expression: $ =>
      prec.left(2, seq(field("object", $._expression), ".", field("member", alias($._member, $.identifier)))),

    _member: $ => choice($._word, /\d[\w$\-]*/, /`[^`\n]+`/),

    subscript_expression: $ =>
      prec.left(2, seq(field("object", $._expression), "[", field("index", $._expression), "]")),

    // `add(a, b)`, `UInt<4>("h0")` and `{|A, B|}(A)`
    call: $ =>
      prec(3, seq(field("function", choice($._name, $.generic_type, $.enum_type)), field("arguments", $.arguments))),

    arguments: $ => seq("(", list($._expression), ")"),

    // `intrinsic(name<WIDTH = 8> : UInt<1>, a)`
    intrinsic: $ =>
      seq(
        "intrinsic",
        "(",
        field("name", $._name),
        optional(seq("<", sep1($.assignment, ","), ">")),
        optional(seq(":", field("type", $._type))),
        repeat(seq(",", $._expression)),
        ")",
      ),

    // Types

    _type: $ =>
      choice($._type_name, $.generic_type, $.const_type, $.bundle_type, $.enum_type, $.vector_type, $.domain_type),

    // `UInt<8>` and `Probe<UInt<1>, A.B>`
    generic_type: $ =>
      prec.right(
        3,
        seq(
          field("name", $._type_name),
          repeat1(
            seq("<", choice(sep1(choice($.number, $._type, alias($._dotted, $.path), "?"), ","), seq("<", $.number, ">")), ">"),
          ),
        ),
      ),

    // `Domain of Clocks`
    domain_type: $ => seq("Domain", "of", $._type_name),

    const_type: $ => prec(1, seq("const", $._type)),

    bundle_type: $ => seq("{", repeat(seq(optional("flip"), $.field, optional(","))), "}"),

    field: $ => seq(field("name", alias($._member, $.identifier)), ":", field("type", $._type)),

    enum_type: $ => seq("{|", list($.variant), "|}"),

    variant: $ =>
      seq(field("name", $._name), optional(seq("=", $.number)), optional(seq(":", field("type", $._type)))),

    vector_type: $ => prec(2, seq($._type, "[", $.number, "]")),

    // Tokens

    _name: $ => choice($.identifier, alias(choice(...STARTS), $.identifier)),

    _type_name: $ => alias(choice($._word, /`[^`\n]+`/), $.type_identifier),

    identifier: $ => choice($._word, /`[^`\n]+`/),

    _word: _ => /[A-Za-z_][\w$\-]*/,

    number: _ => /[+-]?(0[bodh][+-]?[0-9A-Fa-f]+|\d+(\.\d+)*(E[+-]?\d+)?)/,

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),
        seq("'", repeat(choice(token.immediate(prec(1, /[^'\\\n]+/)), $.escape_sequence)), token.immediate("'")),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\[^\n]/)),

    // `@[Main.scala 10:4]`
    info: _ => /@\[([^\]\\\n]|\\.)*\]/,

    comment: _ => /;[^\n]*/,
  },
});
