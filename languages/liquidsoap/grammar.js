// The escapes of a string have a node.
const named = ($, rule) => {
  if (rule.type === "SYMBOL" && rule.name === "_escape_sequence") {
    return alias(rule, $.escape_sequence);
  }

  if (rule.members) {
    rule.members = rule.members.map((member) => named($, member));
  }

  if (rule.content) {
    rule.content = named($, rule.content);
  }

  return rule;
};

module.exports = grammar(upstream, {
  name: "liquidsoap",

  rules: {
    _double_quote_string: ($, original) => named($, original),

    _single_quote_string: ($, original) => named($, original),

    regexp: ($, original) => named($, original),

    // `_` is one node.
    _underscore: $ => seq("_", $._var),

    _optvar: $ => choice(alias($._underscore, $.var), $.var),

    underscore_lpar: $ => seq("_", $._var_lpar),

    meth_pattern: ($, original) => {
      original.members[3].members[0] = alias($._underscore, $.var);
      return original;
    },

    // \u{1F600}, \x41, \101
    _escape_sequence: _ =>
      token.immediate(/\\([^xuo0-9]|[0-9]{3}|x[0-9a-fA-F]{2}|o[0-7]{3}|u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|[xuo0-9])/),
  },
});
