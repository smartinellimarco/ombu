// https://docs.bpftrace.org/language

module.exports = grammar(upstream, {
  name: "bpftrace",

  rules: {
    string_literal: $ =>
      seq(
        '"',
        repeat(
          choice(
            alias(token.immediate(prec(1, /[^"\\\n]+/)), $.string_content),
            alias(token.immediate(/\\[^\n]/), $.escape_sequence),
          ),
        ),
        token.immediate('"'),
      ),

    // kprobe:0xffffffff81000000, kprobe:nf_tables@net/nft.c:42
    _kprobe: ($, original) =>
      choice(
        original,
        seq(
          field("provider", alias(choice("kprobe", "k"), $.kprobe_kretprobe_provider)),
          ":",
          choice(
            field("address", $.integer_literal),
            seq(field("module", $._wildcard_identifier), $._source_code_location),
          ),
        ),
      ),

    _kretprobe: ($, original) =>
      choice(
        original,
        seq(
          field("provider", alias(choice("kretprobe", "kr"), $.kprobe_kretprobe_provider)),
          ":",
          field("address", $.integer_literal),
        ),
      ),

    _uprobe: $ =>
      seq(
        field("provider", alias(choice("uprobe", "u"), $.uprobe_uretprobe_provider)),
        ":",
        field("binary", $._file_identifier),
        choice(
          seq($._symbol, optional(seq("+", field("offset", $.integer_literal)))),
          $._source_code_location,
        ),
      ),

    _uretprobe: $ =>
      seq(
        field("provider", alias(choice("uretprobe", "ur"), $.uprobe_uretprobe_provider)),
        ":",
        field("binary", $._file_identifier),
        choice($._symbol, $._source_code_location),
      ),

    // uprobe:/bin/app:cpp:"App::run"
    _symbol: $ =>
      seq(
        ":",
        choice(
          field("address", $.integer_literal),
          seq(
            optional(seq(field("language", $.wildcard_identifier), ":")),
            field("function", choice($.wildcard_identifier, $.string_literal)),
          ),
        ),
      ),

    _usdt: $ =>
      seq(
        field("provider", $.ustd_provider),
        ":",
        optional(field("binary", $._file_identifier)),
        optional(
          seq(
            optional(seq(":", optional(field("namespace", $._usdt_name)))),
            ":",
            field("function", $._usdt_name),
          ),
        ),
      ),

    _usdt_name: $ => choice($.wildcard_identifier, $.string_literal),

    _file_identifier: ($, original) => choice(original, $.string_literal),

    watchpoint_provider: _ => choice("asyncwatchpoint", "aw", "watchpoint", "w"),

    watchpoint_mode: _ => /[rwx]+/,

    // The value of a block that ends in a `;` is none.
    _block_expression: ($, original) => {
      original.members[2] = optional($._expression);
      return original;
    },

    map_variable: $ => seq($.map_identifier, optional($.indexes_list)),

    map_identifier: _ => /@([_a-zA-Z][_a-zA-Z0-9]*)?/,
  },
});
