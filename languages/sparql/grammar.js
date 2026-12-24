// https://www.w3.org/TR/sparql12-query/#sparqlGrammar

const word = (text) =>
  alias(
    token(new RegExp([...text].map((letter) => (/[a-z]/i.test(letter) ? `[${letter.toUpperCase()}${letter.toLowerCase()}]` : letter)).join(""))),
    text,
  );

const words = (...texts) => choice(...texts.map(word));

const list = (rule) => seq(rule, repeat(seq(",", rule)));

// Of a word and a name that are as long, the first one here is read. So the name is the last one.
const { pn_prefix: name, var: variable } = upstream.grammar.rules;

// ?a\u0062 is ?ab
const CODE = /\\u[0-9a-fA-F]{4}|\\U[0-9a-fA-F]{8}/;

delete upstream.grammar.rules.pn_prefix;

module.exports = grammar(upstream, {
  name: "sparql",

  rules: {
    // A file can have only the prefixes, and many updates with prefixes of their own.
    unit: $ => repeat(choice($.prologue, $._query, $._update)),

    _query: $ =>
      seq(
        choice($.select_query, $.construct_query, $.describe_query, $.ask_query),
        optional($.values_clause),
      ),

    _update: $ =>
      seq(
        choice(
          $.load,
          $.clear,
          $.drop,
          $.add,
          $.move,
          $.copy,
          $.create,
          $.insert_data,
          $.delete_data,
          $.delete_where,
          $.modify,
        ),
        optional(";"),
      ),

    prologue: $ =>
      prec.right(repeat1(choice($.base_declaration, $.prefix_declaration, $.version_declaration))),

    construct_template: $ => seq("{", optional($.construct_triples), "}"),

    property_path_rest: ($, original) => {
      original.members[1] = alias($.object_list_path, $.object_list);
      return original;
    },

    unary_expression: $ =>
      seq(choice("!", "+", "-"), choice($._primary_expression, $.unary_expression)),

    // VERSION "1.2"
    version_declaration: $ => seq(word("VERSION"), $.string),

    insert_data: $ => seq(word("INSERT"), word("DATA"), $.quads),

    delete_data: $ => seq(word("DELETE"), word("DATA"), $.quads),

    delete_where: $ => seq(word("DELETE"), word("WHERE"), $.quads),

    // SELECT ?a WITH { SELECT … } AS %b WHERE { INCLUDE %b }, of Blazegraph, that is the one of Wikidata
    select_query: $ =>
      seq(
        $.select_clause,
        repeat($.dataset_clause),
        repeat($.named_subquery),
        $.where_clause,
        optional($.solution_modifier),
      ),

    named_subquery: $ => seq(word("WITH"), "{", $.sub_select, "}", word("AS"), $.subquery_name),

    include: $ => seq(word("INCLUDE"), $.subquery_name),

    subquery_name: _ => token(prec(1, /%[A-Za-z0-9_]+/)),

    // :a{1,3}
    path_element: $ =>
      seq(optional($.path_inverse), $._primary_path, optional(choice($.path_mod, $.path_count))),

    path_count: $ =>
      seq("{", choice($.integer, seq($.integer, ",", optional($.integer)), seq(",", $.integer)), "}"),

    _graph_pattern_not_triples: ($, original) =>
      choice(original, $.lateral_graph_pattern, $.unfold, $.include),

    // The lists and the maps of https://awslabs.github.io/SPARQL-CDTs/spec/latest.html
    unfold: $ =>
      seq(
        word("UNFOLD"),
        "(",
        $._expression,
        word("AS"),
        field("bound_variable", $.var),
        optional(seq(",", field("bound_variable", $.var))),
        ")",
      ),

    // https://github.com/w3c/sparql-dev/blob/main/SEP/SEP-0006/sep-0006.md
    lateral_graph_pattern: $ => seq(word("LATERAL"), $.group_graph_pattern),

    // <<( ?s ?p ?o )>> is a term, and << ?s ?p ?o >> a triple that others are said of.
    triple_term: $ => seq("<<(", $._var_or_term, $._predicate, $._var_or_term, ")>>"),

    reified_triple: $ =>
      seq("<<", $._reified_term, $._predicate, $._reified_term, optional($.reifier), ">>"),

    _reified_term: $ => choice($._var_or_term, $.reified_triple),

    // ~ :name
    reifier: $ => prec.right(seq("~", optional(choice($._var_or_iri, $._blank_node)))),

    annotation_block: $ => seq("{|", $.property_list, "|}"),

    annotation_block_path: $ => seq("{|", alias($.property_list_path, $.property_list), "|}"),

    _graph_term: ($, original) => choice(original, $.triple_term),

    _triples_node: ($, original) => choice(original, $.reified_triple),

    _triples_node_path: ($, original) => choice(original, $.reified_triple),

    _data_block_value: ($, original) => choice(original, $.triple_term),

    _primary_expression: ($, original) => choice(original, $.triple_term),

    object_list: $ => list(seq($._graph_node, repeat(choice($.reifier, $.annotation_block)))),

    object_list_path: $ =>
      list(
        seq($._graph_node_path, repeat(choice($.reifier, alias($.annotation_block_path, $.annotation_block)))),
      ),

    _nullary_build_in_function: $ =>
      seq(words("NOW", "RAND", "STRUUID", "UUID"), field("arguments", $.nil)),

    _unary_build_in_function: $ =>
      seq(
        words(
          "ABS",
          "CEIL",
          "DATATYPE",
          "DAY",
          "ENCODE_FOR_URI",
          "FLOOR",
          "HOURS",
          "IRI",
          "LANG",
          "LANGDIR",
          "LCASE",
          "MD5",
          "MINUTES",
          "MONTH",
          "OBJECT",
          "PREDICATE",
          "ROUND",
          "SECONDS",
          "SHA1",
          "SHA256",
          "SHA384",
          "SHA512",
          "STR",
          "STRLEN",
          "SUBJECT",
          "TIMEZONE",
          "TZ",
          "UCASE",
          "URI",
          "YEAR",
          "hasLANG",
          "hasLANGDIR",
          "isBLANK",
          "isIRI",
          "isLITERAL",
          "isNUMERIC",
          "isTRIPLE",
          "isURI",
        ),
        field("arguments", $.bracketted_expression),
      ),

    _binary_build_in_function: $ =>
      seq(
        words(
          "CONTAINS",
          "LANGMATCHES",
          "STRAFTER",
          "STRBEFORE",
          "STRDT",
          "STRENDS",
          "STRLANG",
          "STRSTARTS",
          "sameTerm",
          "sameValue",
        ),
        field("arguments", seq("(", $._expression, ",", $._expression, ")")),
      ),

    _variadic_build_in_function: $ =>
      seq(words("COALESCE", "CONCAT", "STRLANGDIR", "TRIPLE"), field("arguments", $.expression_list)),

    aggregate: $ =>
      choice(
        seq(
          word("COUNT"),
          "(",
          optional(word("DISTINCT")),
          choice("*", $._expression),
          ")",
        ),
        seq(words("AVG", "MAX", "MIN", "SAMPLE", "SUM"), "(", optional(word("DISTINCT")), $._expression, ")"),
        seq(
          word("GROUP_CONCAT"),
          "(",
          optional(word("DISTINCT")),
          $._expression,
          optional(seq(";", word("SEPARATOR"), "=", $.string)),
          ")",
        ),
        seq(
          word("FOLD"),
          "(",
          optional(word("DISTINCT")),
          $._expression,
          optional(seq(",", $._expression)),
          optional($.order_clause),
          ")",
        ),
      ),

    boolean_literal: _ => words("true", "false"),

    // `a:b` is a name, and `a :b` a type.
    namespace: $ =>
      choice(
        seq(optional($.pn_prefix), ":"),
        seq(alias("a", $.pn_prefix), alias(token.immediate(prec(1, ":")), ":")),
      ),

    // A name after a `:` is never a word of the language.
    pn_local: ($, original) =>
      token.immediate(prec(1, seq(choice(original.content, CODE), repeat(choice(/\.*/, original.content, CODE))))),

    var: _ => token(choice(seq(variable.content, repeat(choice(CODE, /\w/))), seq(/[?$]/, repeat1(choice(CODE, /\w/))))),

    lang_tag: _ => token(/@[a-zA-Z]+(-[a-zA-Z0-9]+)*(--[a-zA-Z]+)?/),

    iri_reference: _ =>
      seq(
        "<",
        token.immediate(/([^<>"{}|^`\\\x00-\x20]|\\u[0-9a-fA-F]{4}|\\U[0-9a-fA-F]{8})*/),
        token.immediate(">"),
      ),

    echar: _ => /\\([tbnrf\\"']|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8})/,

    pn_prefix: _ => name,
  },
});
