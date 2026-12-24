// https://kotlinlang.org/spec/syntax-and-grammar.html

module.exports = grammar(upstream, {
  name: "kotlin",

  rules: {
    string_literal: $ =>
      seq(
        $._string_start,
        repeat(
          choice(
            $.string_content,
            $.character_escape_seq,
            alias(token.immediate("\\"), $.string_content),
            $._interpolation,
          ),
        ),
        $._string_end,
      ),

    character_escape_seq: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|[bnrt'"\\$])/),
  },
});
