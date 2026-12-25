const list = (...content) => seq(field("open", "("), ...content, field("close", ")"));

const sequence = (...content) => seq(field("open", "["), ...content, field("close", "]"));

const table = (...content) => seq(field("open", "{"), ...content, field("close", "}"));

// `(name …)`
const form = ($, name, ...content) => list(field("call", alias(name, $.symbol)), ...content);

const body = $ => repeat(field("item", $._sexp));

// A macro writes what goes in the brackets: `(let ,bindings …)`
const or_written = ($, value) => choice(value, $._reader_macro);

const loop = ($, name, head) => form($, name, field("iter_body", or_written($, head)), body($));

module.exports = grammar(upstream, {
  name: "fennel",

  conflicts: ($, original) =>
    original.concat([
      [$.list_binding, $.list],
      [$.sequence_binding, $.sequence],
      [$.table_binding, $.table],
    ]),

  rules: {
    for_form: $ => loop($, "for", alias($._for_iter_body, $.for_iter_body)),

    each_form: $ => loop($, "each", alias($._each_iter_body, $.iter_body)),

    collect_form: $ => loop($, "collect", alias($._collect_iter_body, $.iter_body)),

    icollect_form: $ => loop($, "icollect", alias($._collect_iter_body, $.iter_body)),

    let_form: $ => form($, "let", field("vars", or_written($, $.let_vars)), body($)),

    if_form: $ => form($, "if", repeat($.if_pair), optional(field("else", $._sexp))),

    import_macros_form: $ =>
      form($, "import-macros", repeat1(prec.right(seq(field("imports", $._imports), optional(field("module", $._sexp)))))),

    _imports: $ => choice($._reader_macro, alias($.symbol, $.symbol_binding), $.table_binding),

    _function_body: $ =>
      seq(
        optional(field("name", choice($._function_identifier, $._written_name))),
        field("args", or_written($, $.sequence_arguments)),
        optional($._function_inner_body),
      ),

    // What follows says which one it is: `(fn ,name [a] …)`, `(fn ,arguments …)`
    _written_name: $ => prec(1, $._reader_macro),

    // What a loop calls is never a sequence nor a table: those are what it binds
    _iter_body: $ =>
      seq(
        repeat1(field("binding", $._binding)),
        field("iterator", $._iterator),
        repeat(field("option", $.iter_option)),
      ),

    _iterator: $ =>
      choice($._reader_macro, $.symbol, $.multi_symbol, $.multi_symbol_method, $._form, $.list),

    sequence_binding: $ =>
      sequence(
        repeat(field("item", $._binding)),
        optional(field("item", $.rest_binding)),
        optional(field("item", $.as_binding)),
      ),

    // `&as whole`
    as_binding: $ => seq(field("lhs", alias("&as", $.symbol_option)), field("rhs", $._binding)),

    table_binding: $ => table(repeat(field("item", $.table_binding_pair))),

    _table_binding_key: ($, original) => choice(original, $._number_binding, $._boolean_binding),

    case_guard_or_special: $ =>
      form($, "or", repeat(field("item", choice($._binding, alias($._pin, $.list_binding))))),

    // `(= value)`
    _pin: $ => form($, "=", field("item", $._sexp)),

    case_guard: $ => choice(
        form(
          $,
          "where",
          field("item", choice($.case_guard_or_special, $._binding, alias($._pin, $.list_binding))),
          repeat(field("guard", $._sexp)),
        ),
        $._case_guard_legacy,
      ),

    // `(pattern ? guard …)`
    _case_guard_legacy: $ => list(field("item", $._binding), "?", repeat(field("guard", $._sexp))),
  },
});
