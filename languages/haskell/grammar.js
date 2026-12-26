const hash = token.immediate(/##?/);
const sized = optional(token.immediate(/##?|#(Int|Word)(8|16|32|64)?/));
const semicolon = ($) => choice(repeat1(";"), $._cond_layout_semicolon);
const fixed = ($) =>
  seq(
    optional(field("namespace", alias(choice("type", "data"), $.namespace))),
    field("operator", choice($._operator_minus, $._varop, $._conop)),
  );
const level = field("level", choice("splice", "quote"));

module.exports = grammar(upstream, {
  name: "haskell",

  externals: ($, original) => original.concat([$._cond_proc]),

  rules: {
    // It ends at the first `'` after what is escaped: `'\n':f('a')`
    char: (_) => token(seq(choice(/'[^']'/, /'\\.[^ ']*'/), optional(hash))),

    // A gap is any run of blanks: the line break of Windows too
    string: (_) =>
      token(
        choice(
          seq('"', repeat(choice(/[^\\"\n]/, /\\(\^)?[^\s]/, /\\\s+\\/)), '"', optional(hash)),
          /"""("{0,2}([^"\\]|\\[^\s]|\\\s+\\))*"""/,
        ),
      ),

    // `0xFF#Word8`
    _integer_literal: (_) => token(seq(/[0-9][0-9_]*/, sized)),
    _binary_literal: (_) => token(seq(/0[bB][01_]+/, sized)),
    _octal_literal: (_) => token(seq(/0[oO][0-7]+/, sized)),
    _hex_literal: (_) =>
      token(
        seq(/0[xX][0-9a-fA-F_]+/, optional(/\.[0-9a-fA-F_]+/), optional(/[pP][+-]?[0-9a-fA-F_]+/), sized),
      ),

    // `#Foo`, `#3`, `#"any text"`
    label: ($, original) => choice(original, /#([\p{Lu}\p{Lt}\pN'][\pL\p{Mn}\pN_']*|"([^"\\\n]|\\.)*")/),

    // `import splice A`, `import A quote`
    import: ($) =>
      seq(
        "import",
        optional("safe"),
        optional(level),
        optional("qualified"),
        optional(field("package", alias($.string, $.import_package))),
        field("module", $.module),
        optional(level),
        optional("qualified"),
        optional(seq("as", field("alias", $.module))),
        optional(seq(optional("hiding"), field("names", $.import_list))),
      ),

    namespace: (_) => choice("pattern", "type", "data"),
    _child_type: ($) => seq(field("namespace", choice("type", "data")), field("type", choice($._tyconids, $.variable))),

    // `module A (default Num)`
    module_export: ($, original) => choice(original, seq("default", field("class", $._tyconids))),

    // `default Num (Int, Double)`
    default_types: ($) =>
      seq(
        "default",
        optional(field("class", $._tyconids)),
        $._paren_open,
        optional(seq(field("type", $._ktype), repeat(seq(",", field("type", $._ktype))))),
        $._paren_close,
      ),

    // `infix 4 type +`
    fixity: ($) =>
      choice(
        $._fun_arrow_fixity,
        seq(
          field("associativity", choice("infixl", "infixr", "infix")),
          field("precedence", optional($.integer)),
          fixed($),
          repeat(seq(",", fixed($))),
        ),
      ),

    // `infix 4 ->`
    _fun_arrow_fixity: ($) =>
      seq(
        field("associativity", choice("infixl", "infixr", "infix")),
        field("precedence", choice(alias($._fun_arrow_prec, $.integer), $.integer)),
        field("operator", alias("->", $.operator)),
      ),

    // `let infix 4 =:`
    _let_binds: ($) =>
      seq(
        choice($._cmd_layout_start_let, alias($._cmd_layout_start_explicit, "{")),
        optional(
          seq(
            optional(semicolon($)),
            field("decl", $._local_decl),
            repeat(seq(semicolon($), field("decl", $._local_decl))),
            optional(semicolon($)),
          ),
        ),
        $._layout_end,
      ),

    // `A { (+) = 1 }`
    field_name: ($) => $._var,

    // `{ a %Many :: Int }`
    field: ($) =>
      prec(
        "annotated",
        seq(
          field("name", $.field_name),
          repeat(seq(",", field("name", $.field_name))),
          optional(field("multiplicity", $.modifier)),
          $._colon2,
          field("type", $._parameter_type),
        ),
      ),

    // `let %1 x = a`
    bind: ($, original) => prec("bind", seq(optional(field("multiplicity", $.modifier)), original)),

    // `(A; B)`
    _pat_parens: ($) =>
      seq(
        $._paren_open,
        field("pattern", $._pat_texp),
        repeat(seq(";", field("pattern", $._pat_texp))),
        $._paren_close,
      ),

    // `1; 2 -> a`
    alternative: ($) =>
      seq(
        field("pattern", $._pat),
        repeat(seq(semicolon($), field("pattern", $._pat))),
        $._matches,
        optional($._where_binds),
      ),

    // `f (forall a. a)`
    _exp_parens: ($, original) =>
      choice(
        original,
        seq(
          $._paren_open,
          field(
            "type",
            choice(alias($._qtype_forall, $.forall), alias($._qtype_forall_required, $.forall_required)),
          ),
          $._paren_close,
        ),
      ),

    // `proc x -> f -< x`
    _exp_proc: ($) =>
      seq($._cond_proc, "proc", field("pattern", $._pat), $._arrow, field("command", $._exp)),

    _exp_greedy: ($, original) => choice(original, alias($._exp_proc, $.proc)),

    // `(| f (g -< x) |)`
    _exp_control: ($) => seq($._paren_open, "|", field("expression", $._exp), "|", $._paren_close),

    expression: ($, original) => choice(original, alias($._exp_control, $.control)),
  },
});
