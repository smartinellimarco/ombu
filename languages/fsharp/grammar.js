const { rules } = upstream.grammar;

// The expressions that start with another one, which are no argument with nothing around them: `f a + b` adds. After
// what is called, `-` and `&` are between two things too, so what has them before it isn't one either.
const LOOSE = [
  "application_expression",
  "ce_expression",
  "infix_expression",
  "mutate_expression",
  "prefixed_expression",
  "sequential_expression",
  "tuple_expression",
  "typecast_expression",
];

// But for the ones that are read before a call: `f a.b` is `f (a.b)`
const TIGHT = ["dot_expression", "index_expression", "typed_expression"];

const GIVES = ["return", "return!", "yield", "yield!"];

// A rule that starts with an expression, of an argument
function of_argument(rule) {
  if (rule.name === "_expression") return { type: "SYMBOL", name: "_argument" };
  if (rule.members) return { ...rule, members: [of_argument(rule.members[0]), ...rule.members.slice(1)] };

  return { ...rule, content: of_argument(rule.content) };
}

module.exports = grammar(upstream, {
  name: "fsharp",

  // What binds tighter comes later: `<-`, `,`, `||` and `&&` with 13 and 14, the rest of the operators with 16, and
  // calls: `a |> f b` is `a |> (f b)`, and so is `a |> async { b }`
  rules: {
    // Upstream takes a comment after the `=` for the whole of the type, and what is below it is read out of it
    anon_type_defn: (_, original) => {
      const [name, parameters, equals, body] = original.content.members;

      return prec.left(seq(name, parameters, equals, choice(...body.members.slice(1))));
    },

    mutate_expression: ($, original) => prec.right(11, original.content),
    tuple_expression: ($, original) => prec.right(12, original.content),
    prefixed_expression: ($, original) => {
      const [[words, value], ...others] = original.members.map(it => it.members);
      const tight = words.members.filter(it => !GIVES.includes(it.value));

      return choice(
        seq(choice(...GIVES), prec.right(11, $._expression)),
        seq(choice(...tight), value),
        ...others.map(it => seq(...it)),
      );
    },
    ce_expression: ($, original) => prec.left(17, original.content),
    _low_prec_app: $ => prec.left(17, seq($._expression, $._argument)),

    _argument: $ =>
      choice(
        ...rules._expression.members.filter(it => ![...LOOSE, ...TIGHT].includes(it.name)),
        alias($._argument_call, $.application_expression),
        alias($._argument_dot, $.dot_expression),
        alias($._argument_index, $.index_expression),
        alias($._argument_typed, $.typed_expression),
        alias($._argument_prefixed, $.prefixed_expression),
      ),

    _argument_call: _ => of_argument(rules._high_prec_app),
    _argument_dot: _ => of_argument(rules.dot_expression),
    _argument_index: _ => of_argument(rules.index_expression),
    _argument_typed: _ => of_argument(rules.typed_expression),

    _argument_prefixed: $ =>
      seq(alias(choice("~", /[!?][!%&*+./<=>@^|~?-]*/), $.prefix_op), $._argument),
  },
});
