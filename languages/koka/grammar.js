const comma1 = ($, rule) => seq(rule, repeat(seq($._comma, rule)));

module.exports = grammar(upstream, {
  name: "koka",

  // `tail` is a name too
  conflicts: ($, original) => original.concat([[$.fipmod, $.varid], [$.tailmod, $.varid], [$.inlinemod, $.varid]]),

  rules: {
    string: $ =>
      choice(
        $._raw_string,
        seq('"', repeat(choice(token.immediate(prec(1, /[^\\"]+/)), $.escape)), token.immediate('"')),
      ),

    // `import async/api/evloop` with, below, the module of each host
    import: ($, original) => seq(original, optional($.importbody)),

    importbody: $ => seq($._open_brace_, optional($._semis), repeat1(seq($.importcase, $._semis)), $._close_brace_),

    importcase: $ => seq($.externcond, $.modulepath),

    // `[host=libc|jsnode, os=windows]`
    externcond: $ => seq($._open_square_brace, comma1($, $.externtest), "]"),

    externtest: $ => seq($.varid, "=", $.varid, repeat(seq("|", $.varid))),

    externtarget: ($, original) => seq(original, optional($.externcond)),

    // `with mask<strands,ndet,div> in f()`
    mask: $ => seq("mask", optional($.behindmod), $._open_angle_brace, $.targuments, ">"),

    // `var result : some<a> list<a> := []`
    binder: $ => seq($.qidentifier, optional($.annot)),

    // `tail fun` inside of a function
    decl: ($, original) =>
      choice(original, field("fun", seq(choice($.inlinemod, $.fipmod), "fun", $.fundecl))),

    // `extern get( ref : ref<h,a>, ?hdiv : hdiv<h,a,e> )`
    parameter: ($, original) => choice(original, seq($.qimplicit, ":", $.type)),

    tparam: $ => choice(seq(choice($.identifier, $.qimplicit), ":", $._anntype), $._anntype),

    opparams: $ => seq($._open_round_brace, optional(comma1($, $.opparam)), ")"),

    pattern: ($, original) =>
      choice(
        original,
        field("constructor", seq($.qconid, optional(seq($._open_round_brace, optional($.patargs), ")")))),
      ),
  },
});
