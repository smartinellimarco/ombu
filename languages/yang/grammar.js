module.exports = grammar(upstream, {
  name: "yang",

  rules: {
    _length_statement: $ =>
      seq(
        alias("length", $.statement_keyword),
        alias($.length_argument, $.argument),
        choice(";", $.block),
      ),

    // YANG 1 leaves any other `\` as it is
    escape_sequence: _ => token.immediate(/\\[^\r\n]/),
  },
});
