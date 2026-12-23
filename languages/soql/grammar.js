// https://developer.salesforce.com/docs/atlas.en-us.soql_sosl.meta/soql_sosl/sforce_api_calls_soql_select_conditionexpression.htm

module.exports = grammar(upstream, {
  name: "soql",

  rules: {
    // A NOT goes before any condition, and not only before the first one.
    _boolean_expression: $ => choice($.and_expression, $.or_expression, $._condition_expression),

    _condition_expression: ($, original) => choice(original, $.not_expression),

    // 2020-10-10T00:00:00Z, +01:00 and +0100
    date_time: _ => /[1-4]\d{3}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d:[0-5]\d(\.\d{1,3})?(Z|[+-][01]\d:?[0-5]\d)/,
  },
});
