// https://llvm.org/docs/LangRef.html
const commaSep = rule => optional(commaSep1(rule));
const commaSep1 = rule => seq(rule, repeat(seq(",", rule)));

// What an operation can say of how it is done: `nuw`, `samesign`, `nnan`
const flags = $ => repeat(choice("disjoint", "exact", "nneg", "nonnull", "nsw", "nuw", "samesign", $.fast_math));

module.exports = grammar(upstream, {
  name: "llvm",

  conflicts: ($, original) => [
    ...original,
    [$.param_or_return_attrs, $._primitive_value],
    [$.calling_conv, $.param_or_return_attrs],
    [$.attribute, $._attribute_argument],
    [$.attribute, $.attribute_arguments],
    [$.attribute, $._attribute_call],
    [$._gep_flag],
  ],

  rules: {
    comment: _ => token(choice(/;.*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),

    number: _ => choice(/[+-]?\d+/, /[su]?0x[KMLHR]?[0-9a-fA-F]+/, /[+-]?f0x[0-9a-fA-F]+/),

    float: _ => choice(/[+-]?\d+\.\d*([Ee][+-]?\d+)?/, /[+-]?0x[0-9a-fA-F]+(\.[0-9a-fA-F]*)?p[+-]?\d+/, /[+-]?(inf|nan|qnan|pinf|ninf)/, /[+-]?s?nan\(0x[0-9a-fA-F]+\)/),

    module_asm: $ => seq("module", "asm", optional($.attribute_arguments), $.asm),

    calling_conv: ($, original) =>
      choice(original, seq(/[a-z0-9_]+cc/, optional(seq(token.immediate("("), $.number, ")")))),

    type: ($, original) => choice(original, seq($.target_type, optional($.addrspace))),

    // target("spirv.Image", float, 1)
    target_type: $ => seq("target", "(", $.string, repeat(seq(",", choice($.type, $.number))), ")"),

    type_keyword: ($, original) => choice(original, /b\d+/),

    param_or_return_attrs: $ =>
      choice(
        prec(1, seq("align", choice($.number, seq("(", $.number, ")")))),
        $._attribute_call,
        seq($.string, optional(seq("=", $.string))),
      ),

    attribute: ($, original) => choice(original, $._attribute_call),

    _attribute_call: $ => prec.right(seq($.attribute_name, optional($.attribute_arguments))),

    // !!scope(scope: !9), one with no name of its own
    specialized_md: ($, original) => choice(original, seq("!", $.specialized_md)),

    // The list of them grows with every version, and any of them can have what it says between parentheses
    attribute_name: _ => /[a-z][a-z0-9_-]*/,

    // range(i32 0, 8), captures(ret: address), initializes((0, 4), (8, 12))
    attribute_arguments: $ =>
      seq("(", optional(seq($._attribute_argument, repeat(seq(choice(",", "|"), $._attribute_argument)))), ")"),

    _attribute_argument: $ =>
      choice(
        seq($.type, optional($.number)),
        $.number,
        $.string,
        $.attribute_arguments,
        seq(repeat1($.attribute_value), optional(seq(":", $._attribute_argument))),
        seq($.type_keyword, ":", $._attribute_argument),
      ),

    attribute_value: _ => /[a-z][a-z0-9_]*/,

    addrspace: $ => seq("addrspace", "(", choice($.number, $.string), ")"),

    _instruction_body: ($, original) =>
      choice(original, $.debug_record, $.instruction_bitextract, $.instruction_bitinsert),

    instruction_bitextract: $ =>
      seq(field("inst_name", "bitextract"), $.type, ",", $.type_and_value, ",", $.type_and_value),

    instruction_bitinsert: $ =>
      seq(
        field("inst_name", "bitinsert"),
        $.type_and_value,
        ",",
        $.type_and_value,
        ",",
        $.type_and_value,
      ),

    instruction_callbr: $ =>
      seq(
        field("inst_name", "callbr"),
        $._call_part,
        "to",
        $.type_and_value,
        optional(seq("[", commaSep($.type_and_value), "]")),
      ),

    // #dbg_value(ptr %a, !17, !DIExpression(), !18)
    debug_record: $ => seq(field("inst_name", $.debug_name), "(", commaSep($.metadata), ")"),

    debug_name: _ => /#dbg_[a-z_]+/,

    instruction_bin_op: $ =>
      seq(field("inst_name", $.bin_op_keyword), flags($), $.type_and_value, ",", $.value),

    instruction_icmp: $ =>
      seq(field("inst_name", "icmp"), flags($), $.icmp_cond, $.type_and_value, ",", $.value),

    instruction_cast: $ => seq(field("inst_name", $.cast_inst), flags($), $.type_and_value, "to", $.type),

    instruction_load: $ =>
      seq(
        field("inst_name", "load"),
        repeat(choice("atomic", "volatile", "elementwise")),
        $.type,
        ",",
        $._load_store_suffix,
      ),

    instruction_store: $ =>
      seq(
        field("inst_name", "store"),
        repeat(choice("atomic", "volatile", "elementwise")),
        $.type_and_value,
        ",",
        $._load_store_suffix,
      ),

    instruction_atomicrmw: $ =>
      seq(
        field("inst_name", "atomicrmw"),
        repeat(choice("volatile", "elementwise")),
        $.atomic_bin_op_keyword,
        $.type_and_value,
        ",",
        $.type_and_value,
        optional($.syncscope),
        $.atomic_ordering,
        optional(seq(",", $.alignment)),
      ),

    instruction_getelementptr: $ =>
      seq(field("inst_name", "getelementptr"), repeat($._gep_flag), commaSep1($.type_and_value)),

    constant_getelementptr: $ =>
      seq(field("inst_name", "getelementptr"), repeat($._gep_flag), "(", commaSep1($.type_and_value), ")"),

    _gep_flag: $ =>
      choice("inbounds", "nusw", "nuw", seq("inrange", optional(seq("(", $.number, ",", $.number, ")")))),

    constant_cast: $ =>
      seq(field("inst_name", $.cast_inst), flags($), "(", $.type_and_value, "to", $.type, ")"),

    constant_bin_op: $ =>
      seq(field("inst_name", $.bin_op_keyword), flags($), "(", $.type_and_value, ",", $.type_and_value, ")"),

    constant_expr: ($, original) => choice(original, $.constant_splat, $.constant_ptrauth),

    constant_splat: $ => seq(field("inst_name", "splat"), "(", $.type_and_value, ")"),

    constant_ptrauth: $ => seq(field("inst_name", "ptrauth"), "(", commaSep1($.type_and_value), ")"),

    atomic_bin_op_keyword: ($, original) =>
      choice(
        original,
        "fmax",
        "fmaximum",
        "fmaximumnum",
        "fmin",
        "fminimum",
        "fminimumnum",
        "udec_wrap",
        "uinc_wrap",
        "usub_cond",
        "usub_sat",
      ),

    cast_inst: ($, original) => choice(original, "ptrtoaddr"),
  },
});
