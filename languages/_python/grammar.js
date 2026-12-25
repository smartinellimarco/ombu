// https://docs.python.org/3/reference/grammar.html

const python_list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

const without_alias = (rule, value) =>
  rule.members
    ? { ...rule, members: rule.members.filter(it => it.value !== value).map(it => without_alias(it, value)) }
    : rule;

const CALL = 22;

const with_python = upstream =>
  grammar(upstream, {
    name: upstream.grammar.name,

    // The scanner counts the brackets that are open. `_line_start` is never found: it tells it where a line can
    // start. The last ones are of Snakemake.
    externals: ($, original) => [
      ...original,
      "[", "(", "{", ":",
      $._no_block, $._stray_indent, $._line_start,
      $._arguments, $._arguments_of_rule, $._end_of_arguments, $._start_of_wildcard,
    ],

    conflicts: ($, original) => [
      ...original.filter(it => !it.some(({ name }) => name === "type_alias_statement")),
      [$.lazy_import, $.primary_expression],
    ],

    rules: {
      module: $ => repeat(choice($._statement, $._line_start)),

      // Of a head that is broken: its block, and the clauses that go on with it
      _statement: ($, original) =>
        choice(
          original,
          seq($._stray_indent, $.block),
          $.elif_clause,
          $.else_clause,
          $.except_clause,
          $.finally_clause,
        ),
      if_statement: ($, original) => prec.right(original),
      for_statement: ($, original) => prec.right(original),
      while_statement: ($, original) => prec.right(original),
      try_statement: ($, original) => prec.right(original),

      // Where one ends is told apart from where a line does, so that a broken line isn't taken for an empty block
      _suite: $ =>
        choice(alias($._simple_statements, $.block), seq($._indent, $.block), alias($._no_block, $.block)),
      _match_block: $ =>
        choice(seq($._indent, repeat(field("alternative", $.case_clause)), $._dedent), $._no_block),

      decorated_definition: ($, original) => choice(original, seq(repeat1($.decorator), $._line_start)),

      _simple_statement: ($, original) => choice(original, $.lazy_import),

      keyword_identifier: ($, original) => choice(original, alias("lazy", $.identifier)),

      // https://peps.python.org/pep-0810/
      lazy_import: $ => seq("lazy", choice($.import_statement, $.import_from_statement)),

      // https://peps.python.org/pep-0696/
      type_parameter: $ => seq("[", python_list(choice($.type, $.default_type)), "]"),
      default_type: $ => seq(field("name", $.type), "=", field("value", $.type)),

      // Only a name and what it takes: `type(a).b = c` is an assignment
      type_alias_statement: $ =>
        prec.dynamic(1, seq("type", field("left", alias($._type_alias_name, $.type)), "=", field("right", $.type))),
      _type_alias_name: $ => choice($.identifier, $.generic_type),

      await: $ => prec.right(CALL, seq("await", $.primary_expression)),

      // What is after a `*` is the whole operand: `return *a.b(c), d`
      primary_expression: ($, original) => without_alias(original, "list_splat"),
      expression: ($, original) => choice(original, alias($._operand_splat, $.list_splat)),
      _operand_splat: $ => prec(-1, seq("*", $.primary_expression)),

      list_splat_pattern: ($, original) =>
        seq("*", choice($.identifier, $.keyword_identifier, $.subscript, $.attribute, $.tuple_pattern, $.list_pattern)),

      subscript: $ =>
        prec(
          CALL,
          seq(
            field("value", $.primary_expression),
            "[",
            python_list(field("subscript", choice($.expression, $.slice, $.list_splat))),
            "]",
          ),
        ),

      // https://peps.python.org/pep-0798/
      dictionary_comprehension: $ =>
        seq("{", field("body", choice($.pair, $.dictionary_splat)), $._comprehension_clauses, "}"),

      _simple_pattern: ($, original) => choice(original, seq("+", choice($.integer, $.float))),
    },
  });
