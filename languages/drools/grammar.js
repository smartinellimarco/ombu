// https://docs.drools.org/latest/drools-docs/drools/language-reference/index.html
// and the grammar of its parser, DRL10Parser.g4: the expressions and the statements are Java's
const REL = 10;

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));

const list = (rule, separator) => optional(list1(rule, separator));

const operators = ["contains", "excludes", "isA", "matches", "memberOf", "soundslike"];

// after[ 1h, 2h ]
const parametric = [
  "after",
  "before",
  "coincides",
  "during",
  "finishedby",
  "finishes",
  "includes",
  "meets",
  "metby",
  "overlappedby",
  "overlaps",
  "startedby",
  "starts",
  "str",
];

const negated = words => token(seq(/not\s+/, choice(...words)));

module.exports = grammar(upstream, {
  name: "drools",

  conflicts: ($, original) =>
    original.concat([
      [$._operator],
      [$._reserved_identifier, $._operator],
      [$.instanceof_expression],
      [$.record_pattern, $._unannotated_type],
      [$.field_access, $.method_invocation],
      [$.primary_expression, $.method_invocation],
      [$.scoped_type_identifier, $._pattern_type],
      [$.generic_type, $._pattern_type],
      [$.module_declaration, $.modifiers, $.annotated_type],
      [$.marker_annotation, $.annotation],
      [$.modifiers, $.type_declaration],
      [$._unannotated_type, $.parameter],
      [$._bound, $.primary_expression],
      [$._bound, $._unannotated_type, $.primary_expression],
    ]),

  rules: {
    program: $ =>
      seq(
        optional($.template_header),
        repeat(
          choice(
            $.attribute,
            $.function_declaration,
            $.global_declaration,
            $.import_declaration,
            $.package_declaration,
            $.query_declaration,
            $.rule_declaration,
            $.template,
            $.type_declaration,
            $.unit_declaration,
            ";",
          ),
        ),
      ),

    // template header
    // name
    template_header: $ => seq("template", "header", repeat1($.template_parameter)),

    // template "a" … end template
    template: $ =>
      seq(
        "template",
        field("name", $._string_id),
        repeat($.template_parameter),
        repeat($.rule_declaration),
        "end",
        "template",
      ),

    // ages[], age : int, age > 21
    template_parameter: $ =>
      seq(
        field("name", $.identifier),
        optional($.dimensions),
        optional(choice(seq(":", field("type", $._unannotated_type)), field("condition", $.template_condition))),
      ),

    template_condition: _ => /[<>=!][^\r\n]*/,

    package_declaration: $ => prec.right(seq("package", $._name, optional(";"))),

    unit_declaration: $ => prec.right(seq("unit", field("name", $._name), optional(";"))),

    import_declaration: $ =>
      prec.right(
        seq(
          "import",
          choice(
            seq(optional(choice("static", "function")), $._name, optional(seq(".", $.asterisk))),
            seq(choice("accumulate", "acc"), $._name, field("alias", $.identifier)),
          ),
          optional(";"),
        ),
      ),

    global_declaration: $ =>
      prec.right(seq("global", field("type", $._unannotated_type), field("name", $.identifier), optional(";"))),

    function_declaration: $ =>
      seq(
        "function",
        optional(field("type", $._unannotated_type)),
        field("name", $.identifier),
        field("parameters", $.parameters),
        field("body", $.block),
      ),

    parameters: $ => seq("(", list($.parameter), ")"),

    parameter: $ =>
      seq(optional(field("type", $._unannotated_type)), field("name", $.identifier), optional($.dimensions)),

    // declare Person … end
    type_declaration: $ =>
      seq(
        "declare",
        choice(
          seq(
            optional(choice("trait", "type")),
            field("name", $._name),
            optional(seq("extends", list1(field("superclass", $._pattern_type)))),
            repeat($._annotation),
            repeat($.type_field),
          ),
          seq(
            "enum",
            field("name", $._name),
            repeat($._annotation),
            list1($.enum_constant),
            ";",
            repeat($.type_field),
          ),
          seq("entry-point", field("name", $._string_id), repeat($._annotation)),
          seq("window", field("name", $.identifier), repeat($._annotation), $.fact_pattern),
        ),
        "end",
      ),

    // name : String = "a" @key
    type_field: $ =>
      seq(
        field("name", $.identifier),
        ":",
        field("type", $._unannotated_type),
        optional(seq("=", field("value", $.expression))),
        repeat($._annotation),
        optional(";"),
      ),

    query_declaration: $ =>
      seq(
        "query",
        field("name", $._string_id),
        optional(field("parameters", $.parameters)),
        repeat($._annotation),
        repeat($._condition),
        "end",
      ),

    rule_declaration: $ =>
      seq(
        "rule",
        field("name", $._string_id),
        optional(seq("extends", field("parent", $._string_id))),
        repeat($._annotation),
        optional(seq("attributes", optional(":"))),
        repeat(seq($.attribute, optional(","))),
        optional($.conditions),
        $.consequence,
        repeat(alias($.named_consequence, $.consequence)),
        "end",
      ),

    _string_id: $ => choice($.identifier, $.string_literal),

    attribute: $ =>
      prec.right(
        choice(
          seq(field("name", choice("enabled", "salience")), field("value", $.expression)),
          seq(
            field("name", choice("auto-focus", "lock-on-active", "no-loop")),
            optional(field("value", choice($.false, $.true))),
          ),
          seq(
            field(
              "name",
              choice(
                "activation-group",
                "agenda-group",
                "date-effective",
                "date-expires",
                "dialect",
                "ruleflow-group",
              ),
            ),
            field("value", $.string_literal),
          ),
          seq(field("name", "calendars"), list1(field("value", $.string_literal))),
          seq(field("name", choice("duration", "timer")), field("value", choice($.decimal_integer_literal, $.timer))),
        ),
      ),

    // ( cron: 0/5 * * * * ? )
    timer: $ => seq("(", $._chunk, ")"),

    _chunk: $ => repeat1(choice(/[^()]+/, seq("(", optional($._chunk), ")"))),

    conditions: $ => seq("when", repeat($._condition)),

    // Conditions

    _condition: $ => seq($._logical, optional(";")),

    _logical: $ =>
      choice(
        $.and_condition,
        $.collection,
        $.conditional_branch,
        $.eval_condition,
        $.group_condition,
        $.or_condition,
        $.fact_pattern,
        $.quantified_condition,
      ),

    and_condition: $ => prec.left(2, seq($._logical, choice("and", "&&"), $._logical)),

    or_condition: $ => prec.left(1, seq($._logical, choice("or", "||"), $._logical)),

    // (A() or B()), and (or A() B())
    group_condition: $ =>
      prec.right(seq("(", optional(choice("and", "or")), repeat1($._condition), ")", optional($.named_branch))),

    // not A()
    quantified_condition: $ =>
      prec.right(3, choice(seq(choice("exists", "not"), $._logical), seq("forall", "(", repeat1($._condition), ")"))),

    eval_condition: $ => prec.right(seq("eval", "(", $.expression, ")", repeat(choice($.named_branch, $.conditional_branch)))),

    // if ( a ) do[b] else break[c]
    conditional_branch: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $.parenthesized_expression),
          $.named_branch,
          optional(seq("else", choice($.named_branch, $.conditional_branch))),
        ),
      ),

    named_branch: $ => seq(choice("break", "do"), "[", field("name", $.identifier), "]"),

    // $p : Person( age > 18 ) from $people
    fact_pattern: $ =>
      prec.right(
        seq(
          choice(
            seq(optional($._bound), choice($._fact, $.path)),
            seq($._bound, "(", list1($._logical, "or"), ")"),
          ),
          optional($.window),
          optional($.source),
          repeat($.named_branch),
        ),
      ),

    _bound: $ => seq(field("name", $.identifier), field("operator", choice(":", ":="))),

    _fact: $ =>
      seq(
        optional("?"),
        field("type", $._pattern_type),
        field("constraints", $.constraints),
        repeat($._annotation),
      ),

    _pattern_type: $ => choice(alias($.identifier, $.type_identifier), $.scoped_type_identifier),

    // ( "a", b; c > 1 )
    constraints: $ =>
      seq("(", optional(choice(seq(list1($._constraint), optional(seq(";", list($._constraint)))))), optional(","), ")"),

    _constraint: $ => choice($.binding, $.expression),

    // $a : age > 18
    binding: $ =>
      prec.right(1, seq($._bound, field("value", $.expression))),

    // over window:time( 1h )
    window: $ => seq("over", "window", ":", field("name", $.identifier), field("arguments", $.argument_list)),

    source: $ =>
      prec.right(
        seq(
          "from",
          choice(
            $.collection,
            $.expression,
            seq("entry-point", $._string_id),
            seq("window", field("window", $.identifier)),
            seq("collect", "(", $._condition, ")"),
          ),
        ),
      ),

    // accumulate( A( $b : c ); $d : sum( $b ); $d > 3 )
    collection: $ =>
      prec.right(
        seq(
          choice("acc", "accumulate", "groupby"),
          "(",
          $._logical,
          choice(",", ";"),
          choice(
            seq(repeat1(seq($.accumulate_block, optional(",")))),
            seq(list1($._constraint), optional(seq(";", list1($._constraint))), optional(seq(";", list1($._constraint)))),
          ),
          optional(";"),
          ")",
        ),
      ),

    // init( int a = 0; )
    accumulate_block: $ =>
      seq(field("name", choice("action", "init", "result", "reverse")), "(", optional($._statements), ")"),

    // Consequences

    consequence: $ => seq("then", optional($._statements)),

    named_consequence: $ => seq("then", "[", field("name", $.identifier), "]", optional($._statements)),

    _statements: $ => choice(seq(repeat1($.statement), optional($.expression)), $.expression),

    statement: ($, original) => choice(original, $.modify_statement),

    // modify( $a ) { setB( 1 ), c = 2 }
    modify_statement: $ =>
      prec.right(
        seq("modify", field("object", $.parenthesized_expression), "{", list($.expression, choice(",", ";")), optional(choice(",", ";")), "}", optional(";")),
      ),

    dimensions: $ => prec.right(repeat1(seq("[", "]"))),

    // Expressions

    _reserved_identifier: ($, original) =>
      choice(original, alias(prec(-3, choice(...operators, ...parametric)), $.identifier)),

    expression: ($, original) => choice(original, $.restriction, $.path, $.placeholder),

    primary_expression: ($, original) => choice(original, $.list, $.map),

    _literal: ($, original) =>
      choice(original, $.big_number_literal, $.duration_literal),

    big_number_literal: _ => /[0-9]+(\.[0-9]+)?[BI]/,

    duration_literal: _ => /([0-9]+d)?([0-9]+h)?([0-9]+m)?([0-9]+s)?[0-9]+(ms|[hms])/,

    character_literal: _ => token(prec(1, seq("'", choice(/[^\\'\n]/, /\\u[0-9a-fA-F]{4}/, /\\./), "'"))),

    string_literal: ($, original) =>
      choice(
        original,
        seq("'", repeat(choice(alias($._quoted_fragment, $.string_fragment), $.escape_sequence)), token.immediate("'")),
      ),

    _quoted_fragment: _ => token.immediate(prec(1, /[^'\\\n]+/)),

    // @{name}
    placeholder: $ => seq("@{", field("name", $._name), "}"),

    list: $ => seq("[", list($.expression), "]"),

    map: $ => seq("[", list1($.map_entry), "]"),

    map_entry: $ => seq(field("key", $.expression), ":", field("value", $.expression)),

    binary_expression: ($, original) =>
      choice(
        original,
        prec.left(REL, seq(field("left", $.expression), $._operator, field("right", $.expression))),
        // a in ( 1, 2 )
        prec.left(REL, seq(field("left", $.expression), field("operator", $._in), field("right", $.argument_list))),
      ),

    // age > 18 && < 65
    restriction: $ =>
      prec.left(
        REL,
        choice(
          seq(field("operator", choice("!=", "<", "<=", "==", ">", ">=")), field("right", $.expression)),
          seq($._operator, field("right", $.expression)),
        ),
      ),

    // after[ 1h, 2h ], ##mine
    _operator: $ =>
      choice(
        field("operator", choice(...operators, alias(negated(operators), $.negated_operator))),
        seq(
          field("operator", choice(...parametric, alias(negated(parametric), $.negated_operator), $.custom_operator)),
          optional(field("parameters", $.operator_parameters)),
        ),
      ),

    _in: $ => choice("in", alias(negated(["in"]), $.negated_operator)),

    custom_operator: _ => /##\w+/,

    operator_parameters: $ => seq("[", list1(choice("*", "-*", $.expression)), "]"),

    // /people[ age > 18 ]/addresses#Home
    path: $ => prec.right(repeat1(seq(choice("/", "?/"), $.path_step))),

    path_step: $ =>
      prec.right(
        seq(
          list1(field("name", $.identifier), "."),
          optional(seq("#", field("type", $._pattern_type))),
          repeat(seq("[", list1($._constraint), "]")),
        ),
      ),

    // a!.b, a#B.c, a.( b > 1, c )
    field_access: ($, original) =>
      choice(
        original,
        seq(field("object", $.primary_expression), "!.", field("field", $.identifier)),
        seq(field("object", $.primary_expression), "#", field("type", $._pattern_type)),
        seq(field("object", $.primary_expression), choice(".", "!."), field("constraints", $.constraints)),
      ),

    parenthesized_expression: $ => seq("(", $._constraint, ")"),

    // @watch( !*, a )
    annotation_argument_list: ($, original) =>
      choice(original, seq("(", list1(choice($._element_value, "*", seq("!", "*"))), ")")),
  },
});
