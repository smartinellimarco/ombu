module.exports = grammar(upstream, {
  name: "xml",

  conflicts: ($, original) => original.concat([[$.prolog], [$.document, $.prolog], ]),

  rules: {
    // Other languages have pieces of it, as the comments of C# and F#: many elements, and text among them
    document: $ =>
      prec(
        2,
        seq(
          optional($._S),
          optional($.prolog),
          repeat(choice(field("root", $.element), $.CharData, $.CDSect, $._Reference, $._Misc)),
        ),
      ),
  },
});
