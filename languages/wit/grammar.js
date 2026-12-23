module.exports = grammar(upstream, {
  name: "wit",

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
