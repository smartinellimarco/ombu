// The text of WebAssembly and of its scripts, written from the specification:
// https://webassembly.github.io/spec/core/text/index.html
// https://github.com/WebAssembly/spec/tree/main/interpreter#scripts

const list = (...items) => seq("(", ...items, ")");

const digits = /[0-9](_?[0-9])*/;

const hex = /[0-9a-fA-F](_?[0-9a-fA-F])*/;

const integer = choice(digits, seq("0x", hex));

// The label and the type of a block
const type = $ => [
  optional(field("label", $.identifier)),
  repeat(choice($.reference, $.parameters, $.results)),
];

module.exports = grammar({
  name: "wat",

  word: $ => $.opcode,

  extras: $ => [/\s/, $.comment_line, $.comment_block, $.annotation],

  // After `block` or `select`, a `(` can be of its type or of the next instruction
  conflicts: $ => [[$.instruction]],

  rules: {
    source_file: $ => repeat(choice($.module, $._field, $.command)),

    module: $ =>
      list(
        "module",
        optional(choice("definition", "instance")),
        optional(seq(field("name", $.identifier), optional($.identifier))),
        choice(repeat($._field), seq(choice("binary", "quote"), repeat($.string))),
      ),

    _field: $ =>
      choice(
        $.type_definition,
        $.recursive_types,
        $.import,
        $.export,
        $.function,
        $.table,
        $.memory,
        $.global,
        $.tag,
        $.start,
        $.elements,
        $.data,
      ),

    // Types

    type_definition: $ => list("type", optional(field("name", $.identifier)), $._composite),

    recursive_types: $ => list("rec", repeat($.type_definition)),

    _composite: $ => choice($.subtype, $.function_type, $.struct_type, $.array_type, $.continuation_type),

    subtype: $ => list("sub", optional("final"), repeat($._index), $._composite),

    function_type: $ => list("func", repeat(choice($.parameters, $.results))),

    struct_type: $ => list("struct", repeat($.struct_field)),

    struct_field: $ => list("field", optional(field("name", $.identifier)), repeat($._type)),

    array_type: $ => list("array", $._type),

    continuation_type: $ => list("cont", $._index),

    parameters: $ => list("param", optional(field("name", $.identifier)), repeat($._type)),

    results: $ => list("result", repeat($._type)),

    _type: $ => choice($.number_type, $.reference_type, $.mutable_type),

    mutable_type: $ => list("mut", $._type),

    number_type: _ => choice("i32", "i64", "f32", "f64", "v128", "i8", "i16"),

    // funcref, (ref null $a)
    reference_type: $ =>
      choice(
        "anyref",
        "arrayref",
        "contref",
        "eqref",
        "exnref",
        "externref",
        "funcref",
        "i31ref",
        "nullcontref",
        "nullexnref",
        "nullexternref",
        "nullfuncref",
        "nullref",
        "structref",
        list("ref", optional("null"), choice($.heap_type, $._index, $.exact_type)),
      ),

    exact_type: $ => list("exact", $._index),

    heap_type: _ =>
      choice(
        "any",
        "array",
        "cont",
        "eq",
        "exn",
        "extern",
        "func",
        "i31",
        "nocont",
        "noexn",
        "noextern",
        "nofunc",
        "none",
        "struct",
      ),

    // Fields

    // (import "env" "memory" (memory 1)), and inside of what it imports with no more than its names
    import: $ =>
      list("import", $.string, $.string, optional(choice($.function, $.table, $.memory, $.global, $.tag))),

    export: $ => list("export", $.string, optional($.reference)),

    // (func $a), (type 0), (memory $b)
    reference: $ => list(choice("func", "global", "memory", "table", "tag", "type"), $._index),

    function: $ =>
      list(
        "func",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.reference, $.parameters, $.results, $.locals)),
        optional($.body),
      ),

    body: $ => repeat1($._instruction),

    locals: $ => list("local", optional(field("name", $.identifier)), repeat($._type)),

    table: $ =>
      list(
        "table",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.number_type, $.integer, "shared", $.reference_type, $.elements, $._instruction)),
      ),

    memory: $ =>
      list(
        "memory",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.number_type, $.integer, "shared", $.data, $.page_size)),
      ),

    page_size: $ => list("pagesize", $.integer),

    global: $ =>
      list(
        "global",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import)),
        $._type,
        repeat($._instruction),
      ),

    tag: $ =>
      list(
        "tag",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.reference, $.parameters, $.results)),
      ),

    start: $ => list("start", $._index),

    // (elem $a (table 0) (offset i32.const 0) funcref (ref.func 1))
    elements: $ =>
      list(
        "elem",
        repeat(choice($._index, $.reference, "declare", "func", $.reference_type, $.offset, $.item, $._folded)),
      ),

    item: $ => list("item", repeat($._instruction)),

    offset: $ => list("offset", repeat($._instruction)),

    data: $ => list("data", repeat(choice($._index, $.reference, $.offset, $._folded, $.string))),

    // Instructions: one after another, or folded inside of parentheses

    _instruction: $ =>
      choice($.instruction, $._folded, $.block, $.loop, $.if, $.try),

    _folded: $ =>
      choice(
        $.expression,
        alias($._folded_block, $.block),
        alias($._folded_loop, $.loop),
        alias($._folded_if, $.if),
        alias($._folded_try, $.try),
      ),

    instruction: $ => seq($.opcode, repeat($._immediate)),

    expression: $ => list($.opcode, repeat($._immediate), repeat($._instruction)),

    _immediate: $ =>
      choice(
        $._index,
        $.float,
        $.string,
        $.memory_argument,
        $.shape,
        $.heap_type,
        $.reference,
        $.parameters,
        $.results,
        $.reference_type,
        $.handler,
      ),

    // offset=4
    memory_argument: $ =>
      seq(choice("align", "offset"), token.immediate("="), alias(token.immediate(integer), $.integer)),

    // v128.const i32x4 1 2 3 4
    shape: _ => choice("i8x16", "i16x8", "i32x4", "i64x2", "f32x4", "f64x2"),

    _end: $ => prec.right(seq("end", optional($.identifier))),

    block: $ => seq("block", ...type($), optional($.body), $._end),

    _folded_block: $ => list("block", ...type($), optional($.body)),

    loop: $ => seq("loop", ...type($), optional($.body), $._end),

    _folded_loop: $ => list("loop", ...type($), optional($.body)),

    if: $ =>
      seq(
        "if",
        ...type($),
        optional($.body),
        optional(seq("else", optional($.identifier), optional($.body))),
        $._end,
      ),

    _folded_if: $ => list("if", ...type($), repeat($._folded), $.then, optional($.else)),

    then: $ => list("then", optional($.body)),

    else: $ => list("else", optional($.body)),

    // The first proposal of exceptions had `try`, and the one of today has `try_table`
    try: $ =>
      choice(
        seq("try_table", ...type($), repeat($.handler), optional($.body), $._end),
        seq(
          "try",
          ...type($),
          optional($.body),
          repeat(seq(choice(seq("catch", $._index), "catch_all"), optional($.body))),
          choice($._end, seq("delegate", $._index)),
        ),
      ),

    _folded_try: $ =>
      list(
        choice("try_table", "try"),
        ...type($),
        repeat($.handler),
        optional($.body),
      ),

    // (catch $exception $label), (on $tag $label)
    handler: $ =>
      list(choice("catch", "catch_all", "catch_all_ref", "catch_ref", "delegate", "do", "on"), repeat(choice($._index, "switch", $._instruction))),

    // Scripts

    command: $ =>
      list(
        choice(
          "assert_exception",
          "assert_exhaustion",
          "assert_invalid",
          "assert_invalid_custom",
          "assert_malformed",
          "assert_malformed_custom",
          "assert_return",
          "assert_return_arithmetic_nan",
          "assert_return_canonical_nan",
          "assert_suspension",
          "assert_trap",
          "assert_unlinkable",
          "either",
          "get",
          "input",
          "invoke",
          "output",
          "register",
          "script",
          "shared",
          "thread",
          "wait",
        ),
        repeat(choice($.identifier, $.string, $.module, $.command, $.expression)),
      ),

    // Tokens

    _index: $ => choice($.identifier, $.integer),

    identifier: $ => choice(/\$[0-9A-Za-z!#$%&'*+\-./:<=>?@\\^_`|~]+/, seq("$", $.string)),

    opcode: _ => /[a-z][a-z0-9_.]*/,

    integer: _ => token(seq(optional(/[+-]/), integer)),

    float: _ =>
      token(
        prec(
          1,
          seq(
            optional(/[+-]/),
            choice(
              seq(digits, ".", optional(digits), optional(seq(/[eE][+-]?/, digits))),
              seq(digits, /[eE][+-]?/, digits),
              seq("0x", hex, ".", optional(hex), optional(seq(/[pP][+-]?/, digits))),
              seq("0x", hex, /[pP][+-]?/, digits),
              "inf",
              seq("nan", optional(choice(":canonical", ":arithmetic", seq(":0x", hex)))),
            ),
          ),
        ),
      ),

    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(4, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(/\\([0-9a-fA-F]{2}|u\{[0-9a-fA-F_]+\}|[^0-9a-fu])/),

    // (@name "x")
    annotation: $ =>
      seq("(@", choice(token.immediate(/[0-9A-Za-z!#$%&'*+\-./:<=>?@\\^_`|~]+/), $.string), repeat($._annotated), ")"),

    _annotated: $ => choice($.string, /[^\s()"]+/, seq(choice("(", "(@"), repeat($._annotated), ")")),

    comment_line: _ => token(seq(";;", /.*/)),

    comment_block: $ => seq(token(prec(3, "(;")), repeat(choice(token(prec(2, /[^(;]+|[(;]/)), $.comment_block)), token(prec(3, ";)"))),
  },
});
