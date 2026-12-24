// https://docs.nvidia.com/cuda/parallel-thread-execution/index.html
const list = (rule, separator = ",") => optional(list1(rule, separator));

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));

const BINARY = [
  [2, ["||"]],
  [3, ["&&"]],
  [4, ["|"]],
  [5, ["^"]],
  [6, ["&"]],
  [7, ["==", "!="]],
  [8, ["<", ">", "<=", ">="]],
  [9, ["<<", ">>"]],
  [10, ["+", "-"]],
  [11, ["*", "/", "%"]],
];

const UNARY = 12;

module.exports = grammar({
  name: "ptx",

  extras: $ => [/\s/, $.comment, $.preproc],

  conflicts: $ => [[$.label, $.data]],

  rules: {
    module: $ => repeat(choice($._directive, $.function, $.variable, $.label, $.data, ";")),

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),

    // It can go through cpp
    preproc: _ => /#[^\n]*/,

    // Directives

    _directive: $ =>
      choice($.setting, $.pragma, $.target, $.file, $.location, $.alias, $.section, $.metadata_section, $.source_section),

    // .version 7.0, and what goes between the name of a function and its body
    setting: $ =>
      choice(
        seq(
          choice(
            ".abi_preserve",
            ".abi_preserve_control",
            ".address_size",
            ".language",
            ".maxclusterrank",
            ".maxnctapersm",
            ".maxnreg",
            ".maxntid",
            ".minnctapersm",
            ".minperctamemory",
            ".reqnctapercluster",
            ".reqntid",
            ".version",
          ),
          list1(choice($.number, $.string)),
        ),
        ".blocksareclusters",
        ".explicitcluster",
        ".noreturn",
      ),

    pragma: $ => seq(".pragma", list1($.string), ";"),

    // .target sm_80, debug
    target: $ => seq(".target", list1($.identifier)),

    // .file 1 "a.cu", 1700000000, 1234
    file: $ => seq(".file", $.number, $.string, repeat(seq(",", $.number))),

    // .loc 1 2 3, function_name $L__info_string0, inlined_at 1 5 7
    location: $ =>
      seq(
        choice(".loc", ".loc_intermediate"),
        $._position,
        optional(seq(",", "function_name", $._expression, ",", "inlined_at", $._position)),
      ),

    _position: $ => seq($.number, $.number, $.number),

    alias: $ => seq(".alias", field("name", $.identifier), ",", field("value", $.identifier), ";"),

    // .section .debug_str { .b8 1, 2 }, and the old one, @@DWARF .section .debug_str, "", @progbits
    section: $ =>
      seq(
        optional($.dwarf),
        ".section",
        field("name", $.section_name),
        choice(
          $.section_body,
          seq(",", $.string, optional(seq(",", alias(/@\w+/, $.section_type)))),
        ),
      ),

    section_body: $ => seq("{", repeat(choice($.label, $.data)), "}"),

    section_name: _ => /\.?[\w.$]+/,

    _section_reference: _ => /\.\w[\w.$]*/,

    dwarf: _ => /@@[a-zA-Z]+/,

    data: $ =>
      seq(
        optional($.dwarf),
        choice(
          seq(
            choice($.type, alias(choice(".2byte", ".4byte", ".byte", ".quad", ".string"), $.type)),
            list1(choice($._expression, $.string, alias($._section_reference, $.section_name))),
          ),
          seq($.dwarf, $.label),
        ),
      ),

    metadata_section: $ => seq(".metadata_section", "{", repeat(choice($.metadata_domain, $.metadata)), "}"),

    metadata_domain: $ => seq(".metadata_domain", $.number),

    metadata: $ => seq(".metadata", $.number, "{", list($._metadata_value), "}"),

    _metadata_value: $ =>
      choice(
        $.string,
        seq($.type, $.number),
        seq(".metadata_index", $.number),
        seq(".metadata_label", $.string),
      ),

    source_section: $ => seq(".nv_intermediate_source_section", "{", repeat($.source_block), "}"),

    source_block: $ =>
      seq(
        ".code_block",
        "{",
        ".ir_name",
        ":",
        $.string,
        ".sourceFileName",
        ":",
        $.number,
        ".source_begin",
        optional($.source_text),
        ".source_end",
        "}",
      ),

    source_text: $ => repeat1($._source_line),

    _source_line: _ => token(prec(-1, /[^\s][^\n]*/)),

    // Functions

    // .visible .entry a(.param .u64 b) { }, .func (.param .b32 a) b (.param .b32 c);
    function: $ =>
      seq(
        repeat($.linkage),
        choice(".entry", ".func"),
        optional($.attribute),
        optional(field("result", $.parameters)),
        field("name", $.identifier),
        optional(field("parameters", $.parameters)),
        repeat(choice($.setting, $.pragma)),
        choice(field("body", $.block), ";"),
      ),

    linkage: _ => choice(".common", ".extern", ".visible", ".weak"),

    attribute: $ => seq(".attribute", "(", list1($.attribute_value), ")"),

    attribute_value: $ => seq(field("name", choice(".managed", ".unified")), optional(seq("(", list1($.number), ")"))),

    parameters: $ => seq("(", list($.parameter), ")"),

    parameter: $ => seq($._storage, $._declarator),

    block: $ => seq("{", repeat($._statement), "}"),

    _statement: $ =>
      choice(
        $._directive,
        $.block,
        $.call_prototype,
        $.instruction,
        $.label,
        $.targets,
        $.variable,
        ";",
      ),

    label: $ => seq(field("name", $.identifier), ":"),

    // a: .branchtargets b, c;
    targets: $ => seq(choice(".branchtargets", ".calltargets"), list1($._declarator), ";"),

    // a: .callprototype (.param .b32 _) _ (.param .b64 _);
    call_prototype: $ =>
      seq(
        ".callprototype",
        optional(field("result", $.parameters)),
        $.identifier,
        optional(field("parameters", $.parameters)),
        repeat($.setting),
        ";",
      ),

    // Variables

    // .global .align 4 .b8 a[8] = {1, 2}, b;
    variable: $ => seq(repeat($.linkage), $._storage, list1($._variable), ";"),

    _storage: $ => seq($.space, repeat(choice($.space, $.type, $.alignment, $.attribute, $.pointer))),

    space: _ => choice(".const", ".global", ".local", ".param", ".reg", ".shared", ".sreg", ".tex"),

    alignment: $ => seq(".align", $._expression),

    // .param .u64 .ptr .global .align 4 a
    pointer: _ => ".ptr",

    _variable: $ => seq($._declarator, optional(seq("=", field("value", choice($._expression, $.vector))))),

    _declarator: $ => seq(field("name", $.identifier), choice(repeat($.dimension), $.range)),

    dimension: $ => seq("[", optional($._expression), "]"),

    // %r<100> is %r0, %r1 and up to %r99
    range: $ => seq("<", $.number, ">"),

    // Instructions

    // @!%p1 ld.global.b32 %r1, [%rd1+4];
    instruction: $ =>
      seq(
        optional($.guard),
        field("name", alias($.identifier, $.opcode)),
        repeat(choice($.type, $.space, $.modifier)),
        list($._operand),
        ";",
      ),

    guard: $ => seq("@", optional("!"), $.identifier),

    type: _ =>
      token(
        choice(
          /\.v\d+/,
          /\.([usb]|b?f|tf)\d+(x\d+)?(_p\d+)?/,
          /\.b6p2x16|\.s2f6x2|\.u?e\d+m\d+(x\d+)?/,
          /\.pred|\.texref|\.samplerref|\.surfref/,
        ),
      ),

    modifier: _ => token(choice(/\.[a-zA-Z_]\w*/, /\.\d+[a-zA-Z_]\w*/, /::\w+/)),

    _operand: $ => choice($._expression, $.address, $.vector),

    // [%rd1+4], [tex, {%f1, %f2}]
    address: $ => seq("[", list1($._operand), "]", optional($.modifier), optional($.arguments)),

    // {%f1, %f2}
    vector: $ => seq("{", list($._element), "}"),

    // The fields are of a .texref: { filter_mode = nearest }
    _element: $ =>
      choice($._expression, $.vector, seq(field("field", alias($.identifier, $.field)), "=", $._expression)),

    // Expressions

    _expression: $ =>
      choice(
        $.binary_expression,
        $.call,
        $.conditional,
        $.identifier,
        $.number,
        $.member,
        $.subscript,
        $.tuple,
        $.unary_expression,
      ),

    binary_expression: $ =>
      choice(
        ...BINARY.map(([level, operators]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", choice(...operators)), field("right", $._expression)),
          ),
        ),
      ),

    unary_expression: $ =>
      prec(
        UNARY,
        seq(field("operator", choice("+", "-", "!", "~", seq("(", $.type, ")"))), field("operand", $._expression)),
      ),

    conditional: $ => prec.right(1, seq($._expression, "?", $._expression, ":", $._expression)),

    // generic(a), 0xff(a)
    call: $ => prec(UNARY + 1, seq(field("function", choice($.identifier, $.number)), $.arguments)),

    arguments: $ => seq("(", list($._expression), ")"),

    // (%r1, %r2)
    tuple: $ => seq("(", list($._operand), ")"),

    // %tid.x
    member: $ => seq($.identifier, alias(token.immediate(/\.[a-z]\w*/), $.component)),

    subscript: $ => prec(UNARY + 1, seq($._expression, "[", $._expression, "]")),

    string: $ => seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(prec(1, /\\(x[0-9a-fA-F]+|[0-7]{1,3}|[^x0-7])/)),

    number: _ =>
      token(
        choice(
          /0[xX][0-9a-fA-F]+U?/,
          /0[bB][01]+U?/,
          /\d+U?/,
          /0[fF][0-9a-fA-F]{8}/,
          /0[dD][0-9a-fA-F]{16}/,
          /(\d+\.\d*|\.\d+)([eE][+-]?\d+)?/,
          /\d+[eE][+-]?\d+/,
        ),
      ),

    identifier: _ => /[a-zA-Z][\w$]*|[_$%][\w$]*/,
  },
});
