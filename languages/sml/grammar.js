// What starts and ends a declaration of a script of HOL, at the start of its line
// https://hol-theorem-prover.org/guidebook
const WORDS = [
  "Ancestors",
  "CoInductive",
  "Datatype",
  "Definition",
  "End",
  "Finalise",
  "Inductive",
  "Libs",
  "Overload",
  "Proof",
  "QED",
  "Quote",
  "Resume",
  "Termination",
  "Theorem",
  "Theory",
  "Triviality",
  "Type",
];

const word = ($, name) => alias($[`_${name.toLowerCase()}_word`], name);

const attributes = ($, open) =>
  seq(open, optional(seq($.script_attribute, repeat(seq(",", $.script_attribute)))), "]");

const mark = $ => alias($._region_mark, "`");

module.exports = grammar(upstream, {
  name: "sml",

  externals: ($, original) => [
    ...original,
    $.quoted_text,
    ...WORDS.map(name => $[`_${name.toLowerCase()}_word`]),
    $._region_mark,
  ],

  rules: {
    _program: $ =>
      seq(choice(repeat1($._topdec), $._exp), optional(seq(repeat1(";"), optional($._program)))),

    _atexp: ($, original) => choice(original, $.foreign_exp, $.location_exp, $.quotation_exp, $.region_exp),

    _dec_no_local: ($, original) => choice(original, $.overload_dec, $.primitive_dec, $.region_dec, $._script_dec),

    // The declarations of a `let` or of a `local` are a node, to indent them as one.
    let_exp: $ =>
      seq(
        "let",
        optional($.decs),
        "in",
        field("body", seq($._exp, repeat(seq(";", $._exp)), optional(";"))),
        "end",
      ),

    decs: $ => repeat1(choice(";", $._dec)),

    // http://mlton.org/ForeignFunctionInterface
    // `_import "sin" public: real -> real;`
    foreign_exp: $ =>
      choice(
        seq(
          choice(
            "_address",
            "_build_const",
            "_command_line_const",
            "_const",
            "_export",
            "_import",
            "_prim",
            "_symbol",
          ),
          field("name", choice($.string_scon, "*")),
          repeat(field("attribute", $.attribute)),
          ":",
          field("ty", $._ty),
          optional(seq("=", field("default", choice($.scon_exp, $.vid_exp)))),
          ";",
        ),
        // MLKit: `_export ("incr", incr)`
        seq("_export", $.tuple_exp),
      ),

    attribute: _ =>
      choice(
        "alloc",
        "cdecl",
        "external",
        "impure",
        "inline",
        "private",
        "public",
        "pure",
        "reentrant",
        "runtime",
        "stdcall",
      ),

    // MLton's basis: `_overload 2 + : 'a * 'a -> 'a as Int.+ and Real.+`
    overload_dec: $ =>
      seq(
        "_overload",
        optional(alias(/[0-9]/, $.integer_scon)),
        field("name", $.vid),
        ":",
        field("ty", $._ty),
        "as",
        $.longvid,
        repeat(seq("and", $.longvid)),
      ),

    // MLKit: `let with r in f `r () end`
    region_dec: $ => prec.right(seq("with", repeat1($.vid))),

    // The regions of MLKit, `"a"`r` and `f `[r1 atbot r2] ()`, and the effects of its functions
    // https://github.com/melsman/mlkit/blob/master/src/Parsing/Topdec.grm
    region_exp: $ => prec(11, seq($._atexp, alias($._placed_regions, $.regions))),

    region_pat: $ => seq($.vid_pat, $.regions),

    region_ty: $ =>
      choice(
        seq(choice($.record_ty, $.tycon_ty, $.paren_ty, $.region_ty), $.regions),
        seq(mark($), $.region, $.longtycon),
      ),

    constrained_ty: $ =>
      seq(
        $._ty,
        "while",
        choice(
          seq($.region, choice("#", "##", ":>"), $.region),
          seq(field("property", $.region), $.region),
        ),
      ),

    effect: $ => seq("#", $.region),

    regions: $ => seq(mark($), choice($.region, seq("[", repeat1($.region), "]"))),

    _placed_regions: $ => seq(mark($), choice($._placed_region, seq("[", $._placed_region, repeat(seq(optional(","), $._placed_region)), "]"))),

    _placed_region: $ => prec.right(seq(optional(choice("atbot", "attop", "sat")), $.region)),

    region: $ => $._alphaAlphaNumeric_ident,

    _atpat: ($, original) => choice(original, $.region_pat),

    _atty: ($, original) => choice(original, $.region_ty),

    _ty: ($, original) => choice(original, $.constrained_ty),

    fn_ty: $ => seq($._tuple_ty, optional($.effect), "->", $._fn_ty),

    fmrule: ($, original) => {
      const [heads, ...rest] = original.members;
      const [prefix, ...infixes] = heads.members;
      const [op, name, args] = prefix.content.members;

      return seq(choice(prec(2, seq(op, name, optional($.regions), args)), ...infixes), ...rest);
    },

    typbind: ($, original) => {
      const [variables, name, ...rest] = original.members;

      return seq(variables, name, optional($.regions), ...rest);
    },

    // HOL: “x:num”, `x`, ``x``. In them "`" is a string, and ^` a sign.
    quotation_exp: _ =>
      token(
        choice(
          /“([^“”]|“[^”]*”)*”/,
          /‘[^’]*’/,
          /`([^`^"]|\^[`^]?|"([^"\\\n]|\\(.|\n))*")+`/,
          /``([^`^"]|\^[`^]?|"([^"\\\n]|\\(.|\n))*"|`[^`])*``/,
        ),
      ),

    // HOL: `#(FILE)`
    location_exp: _ => token(/#\((FILE|LINE)[^)\n]*\)/),

    // Moscow ML: `prim_val a : b -> c = 1 "d";`
    primitive_dec: $ =>
      seq(
        "prim_val",
        field("name", $.vid),
        ":",
        field("ty", $._ty),
        "=",
        $.integer_scon,
        $.string_scon,
      ),

    _script_dec: $ =>
      choice(
        $.theory_dec,
        $.dependencies_dec,
        $.theorem_dec,
        $.definition_dec,
        $.notation_dec,
        $.quote_dec,
        $.finalise_dec,
      ),

    theory_dec: $ =>
      prec.right(
        seq(word($, "Theory"), field("name", $.strid), optional($.script_attributes)),
      ),

    dependencies_dec: $ =>
      prec.right(
        seq(
          choice(word($, "Ancestors"), word($, "Libs")),
          optional($.script_attributes),
          repeat($.dependency),
        ),
      ),

    dependency: $ => prec.right(seq($.strid, optional($.script_attributes))),

    // Theorem a[simp]:       Theorem a = b       Resume a[b]:
    //   b                                          tac
    // Proof                                      QED
    //   tac
    // QED
    theorem_dec: $ =>
      choice(
        seq(
          choice(word($, "Theorem"), word($, "Triviality")),
          field("name", $.vid),
          optional($.script_attributes),
          choice(seq("=", field("body", $._exp)), seq(":", optional($.quoted_text), $.proof)),
        ),
        seq(
          word($, "Resume"),
          field("name", $.vid),
          optional($.script_attributes),
          ":",
          optional(field("body", $._exp)),
          word($, "QED"),
        ),
      ),

    proof: $ =>
      seq(
        word($, "Proof"),
        optional(alias($._proof_attributes, $.script_attributes)),
        optional(field("body", $._exp)),
        word($, "QED"),
      ),

    definition_dec: $ =>
      seq(
        choice(
          seq(word($, "Datatype"), optional(field("name", $.vid))),
          seq(
            choice(word($, "CoInductive"), word($, "Definition"), word($, "Inductive")),
            field("name", $.vid),
          ),
        ),
        optional($.script_attributes),
        ":",
        optional($.quoted_text),
        optional($.termination),
        word($, "End"),
      ),

    termination: $ => seq(word($, "Termination"), optional(field("body", $._exp))),

    notation_dec: $ =>
      seq(
        choice(word($, "Overload"), word($, "Type")),
        field("name", choice($.vid, $.string_scon)),
        optional($.script_attributes),
        "=",
        field("body", $._exp),
      ),

    // `Quote a = b:`: `b` is what reads the text.
    quote_dec: $ =>
      seq(
        word($, "Quote"),
        optional(seq(field("name", $.vid), "=")),
        field("reader", $.longvid),
        ":",
        optional($.quoted_text),
        word($, "End"),
      ),

    finalise_dec: $ =>
      prec.right(
        seq(word($, "Finalise"), field("name", $.vid), optional($.script_attributes)),
      ),

    script_attributes: $ => attributes($, "["),

    // `Proof [a]` is a tactic, and `Proof[a]` isn't.
    _proof_attributes: $ => attributes($, alias(token.immediate("["), "[")),

    script_attribute: $ =>
      seq(field("name", $.vid), optional(seq("=", repeat1(field("value", $.longvid))))),

    // MLKit's basis has names as `_IntInf`.
    _alphaAlphaNumeric_ident: _ => /_?[A-Za-z][A-Za-z0-9_']*/,

    // Without the "`" of a quotation
    _symbolic_ident: _ => /[!%&$#+\-/:<=>?@\\~^|*]+/,
  },
});
