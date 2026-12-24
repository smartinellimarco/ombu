// Until the end of 2023 there was no `;`, and those files are still around
const { rules } = upstream.grammar;

for (const name in rules) {
  rules[name] = JSON.parse(JSON.stringify(rules[name]), (_, rule) =>
    rule?.type === "STRING" && rule.value === ";" ? optional(";") : rule,
  );
}

module.exports = grammar(upstream, {
  name: "wit",

  conflicts: ($, original) => [
    ...original,
    // Of a package or of what is below: `package a:b • @1.0.0` and `package a:b • @since(…)`
    [$.use_path],
    [$.decl_head],
  ],

  rules: {
    // `counter: get() -> u32;`
    func_type: ($, original) =>
      choice(original, seq(choice("get", "set"), $.param_list, optional($.result_list))),

    handle: ($, original) => choice(original, seq("own", "<", $.id, ">")),

    // The methods of a resource have gates, as everything else: `@since(version = 0.2.0)`
    _resource_body: $ =>
      seq(
        "{",
        repeat(seq(optional($._gate), optional($.external_id), $.resource_method)),
        "}",
      ),
  },
});
