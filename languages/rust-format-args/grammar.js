module.exports = grammar(upstream, {
  name: "rust_format_args",

  rules: {
    // `-<` of `{:-<5}`: what fills is only known by the sign after it, and so the two are one word.
    align: _ => token(prec(1, /[^{}]?[<^>]/)),

    format: ($, original) => without_fill(original),
  },
});

function without_fill(rule) {
  if (rule.name === "fill") return blank();
  if (rule.members) return { ...rule, members: rule.members.map(without_fill) };
  if (rule.content) return { ...rule, content: without_fill(rule.content) };

  return rule;
}
