// https://help.salesforce.com/s/articleView?id=sf.code_debug_log.htm

module.exports = grammar(upstream, {
  name: "sflog",

  rules: {
    source_file: $ =>
      seq($.log_header, optional($.anonymous_block), repeat(choice($.log_entry, $.skipped))),

    component: _ => /[A-Z][A-Z_]*/,

    anonymous_block: $ => repeat1(seq($._anonymous_label, optional($.apex_code))),

    apex_code: _ => token.immediate(/[^\r\n]+/),

    log_entry: $ =>
      seq(
        $.timestamp,
        "|",
        choice(
          seq($.event_identifier, optional(seq("|[", $.location, "]")), optional($.event_details)),
          seq(
            alias($._limit_usage_event, $.event_identifier),
            "|(",
            $.namespace,
            ")|",
            optional($.limit_usage),
          ),
        ),
      ),

    _limit_usage_event: $ => alias("LIMIT_USAGE_FOR_NS", $.identifier),

    // *** Skipped 1024 bytes of detailed log
    skipped: _ => /\*\*\* [^\r\n]*/,

    // [12], [EXTERNAL] or [Case: 00001001 5005w000001abcd]
    location: $ => choice($.number, "EXTERNAL", $.record),

    record: _ => /[A-Za-z][^\]|\r\n]*/,

    // Maximum CPU time: 9800 out of 10000 ******* CLOSE TO LIMIT
    limit: $ =>
      seq(
        field("name", alias(/[A-Za-z][^:\r\n]*/, $.identifier)),
        ":",
        field("consumed", $.number),
        "out of",
        field("available", $.number),
        optional($.warning),
      ),

    warning: _ => /\*{4,}[^\r\n]*/,

    event_detail: $ => seq("|", optional($.event_detail_value)),

    // Its other lines are the ones that don't begin with a time.
    event_detail_value: _ =>
      token.immediate(
        /[^\r\n|]+((\r?\n)+([^\d\r\n|]|\d[^\d\r\n|]|\d\d[^:\r\n|]|\d\d:[^\d\r\n|])[^\r\n|]*)*/,
      ),
  },
});
