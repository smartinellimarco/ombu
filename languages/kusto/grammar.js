// https://learn.microsoft.com/en-us/kusto/query/ and the grammar of Microsoft, Kql.g4:
// https://github.com/microsoft/Kusto-Query-Language/tree/master/grammar
//
// An operator is its name, some parameters, a list of expressions and some clauses, so most of them are
// one rule. The names of operators and clauses are words only where one can go: a column can be `kind`.

const PRECEDENCE = { command: -2, pipe: -1, or: 1, and: 2, compare: 3, add: 4, multiply: 5, sign: 6, access: 7 };

const TYPES = [
  "bool", "boolean", "date", "datetime", "decimal", "double", "dynamic", "float", "guid", "int", "int16", "int32",
  "int64", "int8", "long", "real", "string", "time", "timespan", "uint", "uint16", "uint32", "uint64", "uint8", "ulong",
  "uniqueid", "uuid",
];

// datetime(2024-01-31)
const TYPES_WITH_LITERAL = ["bool", "boolean", "datetime", "decimal", "double", "guid", "int", "long", "real", "time", "timespan"];

const COMPARISONS = [
  "!=", "!contains", "!contains_cs", "!endswith", "!endswith_cs", "!has", "!has_cs", "!hasprefix", "!hasprefix_cs",
  "!hassuffix", "!hassuffix_cs", "!startswith", "!startswith_cs", "!~", "<", "<=", "<>", "==", "=~", ">", ">=",
  "contains", "contains_cs", "endswith", "endswith_cs", "has", "has_cs", "hasprefix", "hasprefix_cs", "hassuffix",
  "hassuffix_cs", "like", "notcontains", "notlike", "startswith", "startswith_cs",
];

const list = (rule) => seq(rule, repeat(seq(",", rule)));

const text = (plain, other) => repeat1(choice(token.immediate(prec(1, plain)), other));

const word = (words) => token(prec(1, choice(...words)));

const command = ($, name) =>
  prec.right(
    PRECEDENCE.command,
    seq(
      field("name", name),
      choice(
        seq(repeat($._command_part), optional(choice(seq("<|", $._query), $._script))),
        seq("inline", repeat($._command_part), "<|", $.data),
      ),
      optional($._blank_line),
    ),
  );

module.exports = grammar({
  name: "kusto",

  externals: $ => [$._blank_line, $.command_name, $._recovering],

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => repeat($._statement),

    _statement: $ =>
      seq(
        choice(
          $.let_statement,
          $.set_statement,
          $.alias_statement,
          $.declare_statement,
          $.pattern_statement,
          $.restrict_statement,
          $.directive,
          $._query,
          $.command,
        ),
        optional(";"),
      ),

    let_statement: $ =>
      seq("let", field("name", $._name), "=", field("value", choice($._query, $.function, $.entity_group))),

    function: $ => seq(optional("view"), field("parameters", $.parameters), field("body", $.block)),

    parameters: $ => seq("(", optional(list($.parameter)), ")"),

    parameter: $ =>
      seq(
        field("name", $._name),
        ":",
        field("type", choice($.type, $.schema)),
        optional(seq("=", field("default", $._expression))),
      ),

    block: $ => seq("{", repeat($._statement), "}"),

    set_statement: $ => seq("set", field("name", $._name), optional(seq("=", field("value", $._expression)))),

    alias_statement: $ => seq("alias", "database", field("name", $._name), "=", field("value", $._expression)),

    declare_statement: $ => seq("declare", "query_parameters", $.parameters),

    pattern_statement: $ =>
      seq(
        "declare",
        "pattern",
        field("name", $._name),
        optional(seq("=", $.parameters, optional(seq("[", $.parameter, "]")), "{", repeat1($.pattern_rule), "}")),
      ),

    pattern_rule: $ =>
      seq("(", list($.string), ")", optional(seq(".", "[", $.string, "]")), "=", $.block, optional(";")),

    restrict_statement: $ => seq("restrict", "access", "to", "(", list($._table), ")"),

    directive: _ => token(prec(-1, /#[^\n]*/)),

    // A query is an expression with pipes after it, and one with none is a table by its name.
    _query: $ =>
      prec(PRECEDENCE.command, choice($._expression, $.pipeline, alias($._first_operator, $.operator))),

    pipeline: $ =>
      prec.left(
        PRECEDENCE.pipe,
        seq(choice($._expression, $.command, alias($._first_operator, $.operator)), repeat1(seq("|", $.operator))),
      ),

    operator: $ =>
      choice(
        $._first_operator,
        $._list_operator,
        $._columns_operator,
        seq(field("name", "assert-schema"), $.schema),
        $._join_operator,
        $._expand_operator,
        $._series_operator,
        $._parse_operator,
        $._nested_operator,
        $._partition_operator,
        $._fork_operator,
        $._render_operator,
        $._scan_operator,
        $._graph_operator,
      ),

    // The ones a query can start with.
    _first_operator: $ =>
      choice(
        $._union_operator,
        $._search_operator,
        $._range_operator,
        $._macro_operator,
        prec.right(seq(field("name", "evaluate"), repeat($.setting), $._expression, optional(seq(":", $.schema)))),
        prec.right(seq(field("name", "print"), list($._item))),
      ),

    _list_operator: $ =>
      prec.right(
        seq(
          field(
            "name",
            choice(
              "as", "consume", "count", "distinct", "extend", "filter", "getschema", "invoke", "limit",
              "order", "project", "project-by-names", "project-rename", "reduce", "sample", "sample-distinct", "serialize",
              "sort", "summarize", "take", "top", "top-hitters", "where", "__executeAndCache",
            ),
          ),
          repeat($.setting),
          optional(list($._item)),
          repeat($.clause),
        ),
      ),

    _columns_operator: $ =>
      prec.right(
        seq(
          field("name", choice("project-away", "project-keep", "project-reorder")),
          optional(list(seq(choice($._name, $.star, $.wildcard), optional($._order)))),
        ),
      ),

    clause: $ =>
      prec.right(
        choice(
          seq(choice("as", "by", "of", "on", "where", "project"), list($._item)),
          seq("with", choice($.arguments, list(alias($._assignment, $.named_expression)))),
        ),
      ),

    _join_operator: $ =>
      prec.right(seq(field("name", choice("join", "lookup")), repeat($.setting), $._table, optional($.clause))),

    _union_operator: $ => prec.right(seq(field("name", "union"), repeat($.setting), list($._table))),

    _table: $ => choice($._expression, $.wildcard, alias($._wildcard_member, $.member_expression)),

    _wildcard_member: $ =>
      prec.left(PRECEDENCE.access, seq(field("object", $._expression), $._dot, field("member", $.wildcard))),

    _search_operator: $ =>
      prec.right(
        seq(
          field("name", choice("find", "search")),
          repeat($.setting),
          optional(alias($._in_clause, $.clause)),
          optional($._item),
          repeat($.clause),
        ),
      ),

    _in_clause: $ => seq("in", "(", list($._table), ")"),

    _range_operator: $ =>
      seq(
        field("name", "range"),
        field("column", $.identifier),
        alias($._from, $.clause),
        alias($._to, $.clause),
        alias($._step, $.clause),
      ),

    _from: $ => seq("from", $._expression),

    _to: $ => seq("to", $._expression),

    _step: $ => seq("step", $._expression),

    _macro_operator: $ =>
      seq(
        field("name", "macro-expand"),
        repeat($.setting),
        choice($.entity_group, $._name),
        "as",
        field("scope", $._name),
        "(",
        repeat($._statement),
        ")",
      ),

    entity_group: $ => seq("entity_group", "[", list($._expression), "]"),

    // mv-expand a to typeof(string), b
    _expand_operator: $ =>
      prec.right(
        seq(
          field("name", choice("mv-apply", "mv-expand", "mvapply", "mvexpand")),
          repeat($.setting),
          list(seq($._item, optional(alias($._to_type, $.clause)))),
          optional(alias($._limit, $.clause)),
          optional(alias($._on_operators, $.clause)),
        ),
      ),

    _to_type: $ => seq("to", $.typeof),

    _limit: $ => seq("limit", $._expression),

    _on_operators: $ => seq("on", $.subquery),

    // Operators with no table: they are over the one of around.
    subquery: $ => seq("(", $._operators, ")"),

    _operators: $ => seq($.operator, repeat(seq("|", $.operator))),

    _series_operator: $ =>
      prec.right(
        seq(
          field("name", "make-series"),
          repeat($.setting),
          list(seq($._item, optional(alias($._default, $.clause)))),
          repeat(choice($.clause, alias(choice($._from, $._to, $._step), $.clause))),
        ),
      ),

    _default: $ => seq("default", "=", $._expression),

    // parse a with "id=" id:long *
    _parse_operator: $ =>
      prec.right(
        choice(
          seq(
            field("name", choice("parse", "parse-where")),
            repeat($.setting),
            $._expression,
            "with",
            repeat1(choice($.star, $.string, $._name, $.column)),
          ),
          seq(field("name", "parse-kv"), $._expression, "as", $.schema, optional($.clause)),
        ),
      ),

    _nested_operator: $ => prec.right(list($._nested)),

    _nested: $ =>
      seq(
        field("name", "top-nested"),
        optional($._expression),
        "of",
        $._item,
        optional(seq("with", "others", "=", $._expression)),
        "by",
        choice($._expression, $.named_expression),
        optional($._order),
      ),

    _partition_operator: $ =>
      seq(
        field("name", choice("partition", "facet")),
        repeat($.setting),
        "by",
        list($._name),
        optional("with"),
        choice($.subquery, seq("{", $._query, "}"), $.operator),
      ),

    _fork_operator: $ =>
      prec.right(seq(field("name", "fork"), repeat1(seq(optional(seq(field("branch", $._name), "=")), $.subquery)))),

    _render_operator: $ =>
      prec.right(
        seq(
          field("name", "render"),
          field("chart", choice($.identifier, alias("3Dchart", $.identifier))),
          optional(choice($.clause, repeat1($.setting))),
        ),
      ),

    _scan_operator: $ =>
      seq(
        field("name", "scan"),
        repeat($.setting),
        repeat(choice(seq("order", "by", list($._item)), seq("partition", "by", list($._item)))),
        optional(seq("declare", $.parameters)),
        "with",
        "(",
        repeat1($.step),
        ")",
      ),

    step: $ =>
      seq(
        "step",
        field("name", $._name),
        optional("optional"),
        optional($.setting),
        ":",
        field("condition", $._expression),
        optional(seq("=>", list($.named_expression))),
        ";",
      ),

    _graph_operator: $ =>
      prec.right(
        choice(
          seq(
            field("name", choice("graph-match", "graph-shortest-paths")),
            repeat($.setting),
            list($.graph_pattern),
            repeat($.clause),
          ),
          seq(
            field("name", "make-graph"),
            repeat($.setting),
            $._name,
            choice("-->", "--"),
            $._name,
            optional(choice($.setting, seq("with", list(seq($._table, "on", $._name))))),
            optional(seq("partitioned-by", $._name, $.subquery)),
          ),
          seq(field("name", "graph-to-table"), list(seq(choice("nodes", "edges"), optional(seq("as", $._name)), repeat($.setting)))),
          seq(field("name", choice("graph-mark-components", "graph-where-nodes", "graph-where-edges")), repeat($.setting), optional($._item)),
        ),
      ),

    // (a)-[follows*1..3]->(b)
    graph_pattern: $ => seq($._graph_node, repeat(seq(choice("-->", "<--", "--", $.graph_edge), $._graph_node))),

    _graph_node: $ => seq("(", optional($._name), ")"),

    graph_edge: $ =>
      seq(
        choice("-[", "<-["),
        $._name,
        optional(seq("*", $._expression, $._to_dots, $._expression)),
        choice("]->", "]-"),
      ),

    // kind=inner, hint.strategy=shuffle
    setting: $ => seq(field("name", $.setting_name), "=", field("value", choice($.identifier, $._literal, $.unary_expression))),

    setting_name: _ =>
      choice(
        word([
          "bagexpansion", "cycles", "datascope", "decodeblocks", "expandoutput", "flags", "isfuzzy", "kind", "output",
          "title", "with_itemindex", "with_match_id", "with_node_id", "with_source", "with_step_name", "withsource",
        ]),
        /hint\.[a-z_]+/,
      ),

    _item: $ => choice($._expression, $.named_expression, $.ordered_expression),

    named_expression: $ =>
      choice($._assignment, seq(field("name", $.names), "=", field("value", $._expression))),

    _assignment: $ => seq(field("name", $._name), "=", field("value", $._expression)),

    names: $ => seq("(", $._name, repeat1(seq(",", $._name)), ")"),

    ordered_expression: $ => seq($._expression, $._order),

    _order: $ => choice(seq(choice("asc", "desc", "granny-asc", "granny-desc"), optional($._nulls)), $._nulls),

    _nulls: _ => seq("nulls", choice("first", "last")),

    star: _ => "*",

    // Sign*, *_count
    wildcard: _ => /[A-Za-z0-9_]*\*[A-Za-z0-9_*]*/,

    _expression: $ =>
      choice(
        $._name,
        $.star,
        $.string,
        $.concatenated_string,
        $.integer,
        $.float,
        $.timespan,
        $.boolean,
        $.typed_literal,
        $.dynamic,
        $.typeof,
        $.datatable,
        $.external_data,
        $.call,
        $.member_expression,
        $.index_expression,
        $.unary_expression,
        $.binary_expression,
        $.in_expression,
        $.between_expression,
        $.search_term,
        $.parenthesized_query,
      ),

    _literal: $ => choice($.string, $.integer, $.float, $.timespan, $.boolean, $.typed_literal),

    _name: $ => choice($._plain_name, $.quoted_identifier),

    // A type is one of these only when its literal follows.
    _plain_name: $ => choice($.identifier, alias(choice(...TYPES_WITH_LITERAL), $.identifier)),

    parenthesized_query: $ => seq("(", $._query, ")"),

    call: $ =>
      prec(
        PRECEDENCE.access,
        seq(
          field("function", choice($._name, alias("range", $.identifier), $.member_expression)),
          field("arguments", $.arguments),
        ),
      ),

    arguments: $ => seq("(", optional(list(choice($._query, $.named_expression))), ")"),

    member_expression: $ =>
      prec.left(PRECEDENCE.access, seq(field("object", $._expression), $._dot, field("member", $._plain_name))),

    index_expression: $ =>
      prec.left(PRECEDENCE.access, seq(field("object", $._expression), optional($._dot), "[", field("index", $._expression), "]")),

    // A `.` goes on with what is above it, but for the one of a command, which has a blank line before.
    _dot: _ => alias(token(prec(1, ".")), "."),

    _to_dots: _ => alias(token(prec(1, "..")), ".."),

    unary_expression: $ => prec(PRECEDENCE.sign, seq(choice("-", "+"), $._expression)),

    binary_expression: $ =>
      choice(
        ...[
          [PRECEDENCE.or, "or"],
          [PRECEDENCE.and, "and"],
          [PRECEDENCE.compare, choice(...COMPARISONS, seq("matches", "regex"))],
          [PRECEDENCE.add, choice("+", "-")],
          [PRECEDENCE.multiply, choice("*", "/", "%")],
        ].map(([level, operator]) =>
          prec.left(level, seq(field("left", $._expression), field("operator", operator), field("right", $._expression))),
        ),
      ),

    in_expression: $ =>
      prec.left(
        PRECEDENCE.compare,
        seq(
          field("left", $._expression),
          choice("in", "!in", "in~", "!in~", "has_any", "has_all"),
          field("right", choice($.values, $._name, $.call)),
        ),
      ),

    values: $ => prec(1, seq("(", optional(list($._query)), ")")),

    between_expression: $ =>
      prec.left(
        PRECEDENCE.compare,
        seq($._expression, choice("between", "!between"), "(", $._expression, $._to_dots, $._expression, ")"),
      ),

    // search Name:"ana"
    search_term: $ => prec(PRECEDENCE.compare, seq($._name, ":", $._literal)),

    datatable: $ => seq("datatable", repeat($.setting), $.schema, "[", optional(list($._expression)), optional(","), "]"),

    external_data: $ =>
      prec.right(
        seq(
          choice("externaldata", "external_data"),
          repeat($.setting),
          $.schema,
          "[",
          list($.string),
          "]",
          optional(seq("with", $.arguments)),
        ),
      ),

    schema: $ => seq("(", optional(list(choice($.star, $.column))), optional(","), ")"),

    column: $ => seq(field("name", $._name), ":", field("type", $.type)),

    type: _ => choice(...TYPES),

    typeof: $ => seq("typeof", "(", list(choice($.type, $.star, $.column)), ")"),

    typed_literal: $ =>
      seq(
        field("type", alias(choice(...TYPES_WITH_LITERAL), $.type)),
        token.immediate(prec(1, "(")),
        optional(field("value", alias(token(prec(1, /[^\s()][^()\n]*/)), $.literal_text))),
        ")",
      ),

    // What a dynamic holds is JSON, with the literals of Kusto too.
    dynamic: $ => seq("dynamic", "(", $._json, ")"),

    _json: $ => choice($.object, $.array, $.null, $._literal, $.concatenated_string, $.unary_expression, $.dynamic),

    object: $ => seq("{", optional(list($.pair)), optional(","), "}"),

    pair: $ => seq(field("key", $.string), ":", field("value", $._json)),

    array: $ => seq("[", optional(list($._json)), optional(","), "]"),

    null: _ => "null",

    boolean: _ => choice("true", "false", "True", "False", "TRUE", "FALSE"),

    integer: _ => /\d+|0[xX][0-9a-fA-F]+/,

    float: _ => /\d+(\.\d+([eE][+-]?\d+)?|[eE][+-]?\d+)/,

    timespan: _ =>
      /\d+(\.\d+)?(d|days?|h|hr|hrs|hours?|m|min|minutes?|s|sec|seconds?|ms|milli(s|sec|seconds?)?|micro(s|sec|seconds?)?|nano(s|sec|seconds?)?|ticks?)/,

    concatenated_string: $ => $._strings,

    _strings: $ => prec.right(1, seq($.string, choice($.string, $._strings))),

    // `h` hides it from the traces, and `@` has no escapes but its quote twice.
    string: $ =>
      choice(
        seq(/[hH]?"/, optional(alias($._double_content, $.string_content)), token.immediate('"')),
        seq(/[hH]?'/, optional(alias($._single_content, $.string_content)), token.immediate("'")),
        seq(/[hH]?@"/, optional(alias($._double_verbatim, $.string_content)), token.immediate('"')),
        seq(/[hH]?@'/, optional(alias($._single_verbatim, $.string_content)), token.immediate("'")),
        seq(/[hH]?```/, optional(alias($._backtick_content, $.string_content)), token.immediate("```")),
        seq(/[hH]?~~~/, optional(alias($._tilde_content, $.string_content)), token.immediate("~~~")),
      ),

    _double_content: $ => text(/[^"\\\n]+/, $.escape_sequence),

    _single_content: $ => text(/[^'\\\n]+/, $.escape_sequence),

    _double_verbatim: $ => text(/[^"\n]+/, alias(token.immediate('""'), $.escape_sequence)),

    _single_verbatim: $ => text(/[^'\n]+/, alias(token.immediate("''"), $.escape_sequence)),

    _backtick_content: _ => text(/[^`]+/, token.immediate(/`{1,2}/)),

    _tilde_content: _ => text(/[^~]+/, token.immediate(/~{1,2}/)),

    escape_sequence: _ => token.immediate(/\\([0-7]{1,3}|x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[^\n])/),

    // ['a name']
    quoted_identifier: $ => seq("[", $.string, "]"),

    // .create table T (a: string)
    //
    // There are hundreds, and new ones every month: what comes after the name is a row of words.
    command: $ => command($, $.command_name),

    // .execute database script <|
    _script: $ =>
      prec.right(seq("script", repeat($._command_part), "<|", repeat1(alias($._script_command, $.command)))),

    _script_command: $ => command($, alias(token(prec(2, /\.[a-z][a-z-]*/)), $.command_name)),

    // .ingest inline into table T <|
    data: _ => /[^\s][^\n]*(\n[^\n]+)*/,

    command_name: _ => /\.[a-z][a-z-]*/,

    _command_part: $ =>
      choice(
        alias($.identifier, $.word),
        $.quoted_identifier,
        $._literal,
        $.dynamic,
        $.command_group,
        $.block,
        seq(":", choice($.type, $.command_group)),
        "=",
        ",",
        $.star,
        "-",
        token.immediate(prec(1, ".")),
      ),

    command_group: $ => seq("(", repeat($._command_part), ")"),

    identifier: _ => /[$_A-Za-z][A-Za-z0-9_]*|\d+[A-Za-z_][A-Za-z0-9_]*/,

    comment: _ => token(seq("//", /[^\n]*/)),
  },
});
