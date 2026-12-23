// https://www.puppet.com/docs/puppet/8/lang_summary.html
// https://github.com/puppetlabs/puppet/blob/main/lib/puppet/pops/parser/egrammar.ra

const PREC = {
  relation: 1,
  assignment: 2,
  or: 3,
  and: 4,
  comparison: 5,
  equality: 6,
  shift: 7,
  sum: 8,
  product: 9,
  match: 10,
  in: 11,
  minus: 12,
  splat: 13,
  not: 14,
  selector: 15,
  access: 16,
};

const list = (rule) => optional(list1(rule));

const list1 = (rule) => seq(rule, repeat(seq(",", rule)), optional(","));

module.exports = grammar({
  name: "puppet",

  externals: $ => [
    $.regex,
    "/",
    $._same_line,
    $.heredoc_start,
    $._heredoc_body_start,
    $.heredoc_content,
    $.heredoc_end,
    $._recovering,
  ],

  extras: $ => [/\s/, $.comment, $.heredoc_body],

  word: $ => $.identifier,

  rules: {
    source_file: $ => repeat($._statement),

    _statement: $ =>
      choice(
        $.class_definition,
        $.defined_resource_type,
        $.node_definition,
        $.function_declaration,
        $.type_declaration,
        $.include_statement,
        $._value,
      ),

    block: $ => seq("{", repeat($._statement), "}"),

    // class ntp::service (String $ensure = 'running') inherits ntp { }
    class_definition: $ =>
      seq(
        "class",
        field("name", $._name),
        optional($.parameter_list),
        optional($.class_inherits),
        field("body", $.block),
      ),

    class_inherits: $ => seq("inherits", choice($._name, $.default)),

    defined_resource_type: $ =>
      seq("define", field("name", $._name), optional($.parameter_list), field("body", $.block)),

    node_definition: $ =>
      seq("node", list1($.node_name), optional(seq("inherits", $.node_name)), field("body", $.block)),

    node_name: $ => choice($._name, $.string, $.regex, $.default),

    // A plan is a function of Bolt.
    function_declaration: $ =>
      seq(
        choice("function", "plan"),
        field("name", $._name),
        optional($.parameter_list),
        optional($._return_type),
        field("body", $.block),
      ),

    _return_type: $ => seq(">>", field("return_type", $._type)),

    type_declaration: $ => seq("type", field("name", $._name), "=", field("value", $._type)),

    parameter_list: $ => seq("(", list($.parameter), ")"),

    // Optional[String] $name = undef, and *$rest
    parameter: $ =>
      seq(
        optional(field("type", $._type)),
        optional("*"),
        field("name", $.variable),
        optional(seq("=", field("value", $._expression))),
      ),

    _type: $ => choice($._name, alias($._type_access, $.access_expression)),

    _type_access: $ => seq($._type, $._access),

    include_statement: $ =>
      prec.right(
        PREC.access,
        seq(
          choice("contain", "include", "realize", "require", "tag"),
          choice($._arguments, $._bare_arguments),
        ),
      ),

    _value: $ =>
      choice(
        $._expression,
        $.assignment,
        $.relation,
        $.resource_declaration,
        $.resource_default,
        $.resource_collector,
      ),

    assignment: $ =>
      prec.right(
        PREC.assignment,
        seq(field("left", $._expression), choice("=", "+=", "-="), field("right", $._value)),
      ),

    // Package['ntp'] -> File['/etc/ntp.conf'] ~> Service['ntpd']
    relation: $ => prec.left(PREC.relation, seq($._value, choice("->", "~>", "<-", "<~"), $._value)),

    resource_declaration: $ =>
      seq(
        optional(choice("@", "@@")),
        field("type", $._resource_type),
        "{",
        choice($.resource_body, seq(repeat1(alias($._ended_body, $.resource_body)), optional($.resource_body))),
        "}",
      ),

    // A `{` after a name is of the name.
    _resource_type: $ =>
      prec(PREC.access, choice($._name, alias("class", $.identifier), $.access_expression)),

    // Many can go in one, with a `;` after each.
    resource_body: $ => $._resource_body,

    _ended_body: $ => seq($._resource_body, ";"),

    _resource_body: $ => seq(field("title", $._expression), ":", optional($._attributes)),

    // File { mode => '0644' }, for all the ones with none, and File['a'] { mode => '0644' }
    resource_default: $ =>
      seq(optional(choice("@", "@@")), field("type", $._resource_type), "{", optional($._attributes), "}"),

    _attributes: $ => list1($.attribute),

    attribute: $ =>
      seq(field("name", choice($.identifier, "*")), choice("=>", "+>"), field("value", $._expression)),

    // User <| title == 'luke' |> { ensure => absent }
    resource_collector: $ =>
      prec.right(
        seq(
          field("type", $._resource_type),
          choice(
            seq("<|", optional($._expression), "|>"),
            seq("<<|", optional($._expression), "|>>"),
          ),
          optional(seq("{", optional($._attributes), "}")),
        ),
      ),

    _expression: $ =>
      choice(
        $._name,
        $.variable,
        $.number,
        $.float,
        $.string,
        $.heredoc_start,
        $.regex,
        $.boolean,
        $.undef,
        $.default,
        $.array,
        $.hash,
        $.parenthesized_expression,
        $.unary_expression,
        $.binary_expression,
        $.selector,
        $.access_expression,
        $.field_expression,
        $.function_call,
        $.if_statement,
        $.unless_statement,
        $.case_statement,
      ),

    parenthesized_expression: $ => seq("(", $._value, ")"),

    unary_expression: $ =>
      choice(
        prec(PREC.not, seq(field("operator", "!"), field("argument", $._expression))),
        prec(PREC.splat, seq(field("operator", "*"), field("argument", $._expression))),
        prec(PREC.minus, seq(field("operator", "-"), field("argument", $._expression))),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "or"],
          [PREC.and, "and"],
          [PREC.comparison, "<", "<=", ">", ">="],
          [PREC.equality, "==", "!="],
          [PREC.shift, "<<", ">>"],
          [PREC.sum, "+", "-"],
          [PREC.product, "*", "/", "%"],
          [PREC.match, "=~", "!~"],
          [PREC.in, "in"],
        ].map(([precedence, ...operators]) =>
          prec.left(
            precedence,
            seq(
              field("left", $._expression),
              field("operator", choice(...operators)),
              field("right", $._expression),
            ),
          ),
        ),
      ),

    // $facts['os']['family'] ? { 'Debian' => 'apache2', default => 'httpd' }
    selector: $ =>
      prec.left(PREC.selector, seq(field("value", $._expression), "?", "{", list(alias($.pair, $.attribute)), "}")),

    // Only a `[` with no blank before it is of what is on its left.
    access_expression: $ => prec.left(PREC.access, seq($._expression, $._access)),

    _access: $ => seq(alias(token.immediate(prec(1, "[")), "["), list1($._expression), "]"),

    field_expression: $ =>
      prec.left(PREC.access, seq(field("value", $._expression), ".", field("field", $._name))),

    function_call: $ =>
      prec.left(
        PREC.access,
        choice(
          seq(
            field("function", choice($._expression, $._statement_function)),
            $._arguments,
            optional($.lambda),
          ),
          seq(field("function", $.field_expression), $.lambda),
          seq(field("function", alias("apply", $.identifier)), $._arguments, $.block),
          seq(field("function", $._statement_function), $._bare_arguments),
        ),
      ),

    // What can go with no parentheses.
    _statement_function: $ =>
      choice(
        ...[
          "alert",
          "crit",
          "debug",
          "emerg",
          "err",
          "fail",
          "import",
          "info",
          "notice",
          "return",
          "warning",
        ].map((name) => alias(name, $.identifier)),
      ),

    _bare_arguments: $ => prec.right(seq($._expression, repeat(seq(",", $._expression)))),

    _arguments: $ => seq($._same_line, "(", list($._value), ")"),

    lambda: $ =>
      seq("|", list($.parameter), "|", optional($._return_type), field("body", $.block)),

    if_statement: $ =>
      seq(
        "if",
        field("condition", $._expression),
        $.block,
        repeat($.elsif_statement),
        optional($.else_statement),
      ),

    elsif_statement: $ => seq("elsif", field("condition", $._expression), $.block),

    else_statement: $ => seq("else", $.block),

    unless_statement: $ =>
      seq("unless", field("condition", $._expression), $.block, optional($.else_statement)),

    case_statement: $ => seq("case", field("value", $._expression), "{", repeat($.case_item), "}"),

    case_item: $ => seq(list1($._expression), ":", $.block),

    array: $ => seq("[", list($._value), "]"),

    hash: $ => seq("{", list(alias($.pair, $.attribute)), "}"),

    pair: $ => seq(field("name", $._expression), "=>", field("value", $._value)),

    _name: $ => choice($.identifier, $.class_identifier),

    // apache::mod, and ::apache::mod from the top
    class_identifier: $ =>
      choice(
        seq("::", alias($._part, $.identifier), repeat($._scoped)),
        seq($.identifier, repeat1($._scoped)),
      ),

    _scoped: $ => seq(alias(token.immediate(prec(1, "::")), "::"), alias($._part, $.identifier)),

    _part: _ => token.immediate(/[a-zA-Z_]\w*/),

    identifier: _ => /[a-zA-Z_]\w*(-+\w+)*/,

    // Its name is the part of an identifier with no `-`.
    variable: $ =>
      seq("$", choice(alias($._variable_name, $.identifier), alias($._variable_scoped, $.class_identifier))),

    _variable_name: _ => token.immediate(/\w+/),

    _variable_scoped: $ =>
      seq(
        optional(alias($._variable_name, $.identifier)),
        repeat1(seq(alias(token.immediate(prec(1, "::")), "::"), alias($._variable_name, $.identifier))),
      ),

    number: _ => /0[xX][0-9a-fA-F]+|\d+/,

    float: _ => /\d+(\.\d+([eE][+-]?\d+)?|[eE][+-]?\d+)/,

    string: $ =>
      choice(
        seq(
          "'",
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^'\\]+|\\/)), $.string_content),
              alias(token.immediate(prec(2, /\\['\\]/)), $.escape_sequence),
            ),
          ),
          token.immediate("'"),
        ),
        seq(
          '"',
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^"$\\]+|\\/)), $.string_content),
              alias($._dollar, $.string_content),
              alias(token.immediate(prec(2, /\\([nrts$"'\\]|u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|\r?\n)/)), $.escape_sequence),
              $._inside_text,
            ),
          ),
          token.immediate('"'),
        ),
      ),

    _inside_text: $ => choice($.interpolation, alias($._text_variable, $.variable)),

    _text_variable: $ =>
      seq(alias($._dollar, "$"), alias(token.immediate(prec(2, /(::)?\w+(::\w+)*/)), $.identifier)),

    _dollar: _ => token.immediate(prec(2, /\$/)),

    // ${name}, ${name['key']}, ${upcase($name)}
    interpolation: $ => seq(token.immediate(prec(2, "${")), repeat($._statement), "}"),

    // The text of a @(END) is in the lines that follow, up to one with only `| END`.
    heredoc_body: $ => seq($._heredoc_body_start, repeat(choice($.heredoc_content, $._inside_text)), $.heredoc_end),

    boolean: _ => choice("false", "true"),

    undef: _ => "undef",

    default: _ => "default",

    comment: _ => token(choice(/#[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),
  },
});
