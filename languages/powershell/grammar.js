// https://learn.microsoft.com/en-us/powershell/scripting/lang-spec/chapter-08
// https://github.com/PowerShell/PowerShell/blob/master/src/System.Management.Automation/engine/parser/tokenizer.cs
//
// It reads in two ways: what starts with a name is a command, whose arguments are text until a sign says that
// they aren't, and anything else is an expression. Both have the same values and what goes after one with no
// blank between: a member, an index, or more of the text it is in.

const PREC = {
  array: -1,
  ternary: 1,
  logical: 2,
  bitwise: 3,
  comparison: 4,
  coalesce: 5,
  additive: 6,
  multiplicative: 7,
  format: 8,
  range: 9,
  unary: 10,
  postfix: 11,
};

const DASH = "[-\u2013\u2014\u2015]";
const DOUBLE = '"\u201c\u201d\u201e';
const SINGLE = "'\u2018\u2019\u201a\u201b";

const COMPARISONS = [
  "contains", "eq", "ge", "gt", "in", "join", "le", "like", "lt", "match", "ne", "notcontains", "notin", "notlike",
  "notmatch", "replace", "split",
];

const LETTER = "\\p{L}\\p{N}_";
const NAME = `[\\p{L}_][${LETTER}]*`;

// What a text with no quotes can't have as it is
const ENDS = `\\s{}();,|&<>$\`${DOUBLE}${SINGLE}`;
const ESCAPE = "`(u[{][0-9a-fA-F]+[}]|[^\\r\\n])";
const TEXT = `([^${ENDS}]|${ESCAPE})`;

const regex = text => new RegExp(text, "u");
const in_any_case = text => text.replace(/[a-z]/g, letter => `[${letter}${letter.toUpperCase()}]`);
const keyword = text => alias(new RegExp(in_any_case(text)), text);
const operator = (...names) => new RegExp(`${DASH}(${names.map(in_any_case).join("|")})`, "u");
const comparison = (...names) => new RegExp(`${DASH}[cCiI]?(${names.map(in_any_case).join("|")})`, "u");

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));
const list = rule => optional(seq(list1(rule), optional(",")));

// A member of a value, a call to it and what it has at an index. With no quotes, `[int]::x` is a text in an argument.
const after_a_value = (before, after, object, indexed) => ({
  [`${before}member_expression${after}`]: $ =>
    prec(
      PREC.postfix,
      seq(field("object", object($)), $._member_next, choice(".", "::", "?."), field("member", $._member)),
    ),

  [`${before}invocation_expression${after}`]: $ =>
    prec(
      PREC.postfix,
      seq(
        field("object", object($)),
        $._member_next,
        choice(".", "::", "?."),
        field("member", $._member),
        choice(
          seq(optional(seq($._index_next, $.type_arguments)), field("arguments", $.argument_list)),
          field("arguments", alias($._block_beside, $.block)),
        ),
      ),
    ),

  [`${before}index_expression${after}`]: $ =>
    prec(
      PREC.postfix,
      seq(field("object", indexed($)), $._index_next, choice("[", "?["), field("index", $._expression), "]"),
    ),
});

const BLOCKS = ["begin", "clean", "dynamicparam", "end", "process"];

module.exports = grammar({
  name: "powershell",

  externals: $ => [
    // The break of a line where a statement can end
    $._newline,
    // What goes after is of the same argument
    $._beside,
    // A `.`, a `::` or a `?.` go after, and a `[` or a `?[`
    $._member_next,
    $._index_next,
    // The one of `20.`, that isn't of `20..30`
    $._point,
    // Only an error makes it valid
    $._recovery,
  ],

  extras: $ => [/[\s\u{FEFF}]/u, /`\r?\n/, $.comment],

  supertypes: $ => [$._statement, $._expression],

  conflicts: $ => [
    // `$a.b[c](d)`
    [$.member_expression, $.invocation_expression],
    [$._member_expression_in_argument, $._invocation_expression_in_argument],
    // `a[b]` and `a[]`
    [$._type, $.generic_type],
  ],

  rules: {
    program: $ => optional($._statements),

    comment: _ => token(choice(/#[^\r\n]*/, /<#([^#]|#+[^#>])*#+>/)),

    // Statements

    _statements: $ =>
      choice(
        seq(repeat1(choice(seq($._line, choice(";", "&", $._newline)), $._block_statement, ";")), optional($._line)),
        $._line,
      ),

    _statement: $ => choice($._line, $._block_statement),

    _line: $ =>
      choice(
        $._pipeline_or_assignment,
        $._flow_statement,
        $.using_statement,
        alias($._property_of_a_resource, $.hash_entry),
      ),

    // `Ensure = "Present"`, in the configurations of DSC
    _property_of_a_resource: $ =>
      seq(field("key", alias($.command_name, $.identifier)), "=", field("value", $._statement)),

    _block_statement: $ =>
      choice(
        $.param_block,
        $.named_block,
        $.function_definition,
        $.class_definition,
        $.enum_definition,
        $.if_statement,
        $.switch_statement,
        $.foreach_statement,
        $.for_statement,
        $.while_statement,
        $.do_statement,
        $.try_statement,
        $.trap_statement,
      ),

    block: $ => seq("{", optional($._statements), "}"),

    using_statement: $ =>
      seq(
        keyword("using"),
        choice(keyword("assembly"), keyword("command"), keyword("module"), keyword("namespace"), keyword("type")),
        $._argument_value,
      ),

    // What goes before is beside it, so that an attribute of the first statement is told from these by what follows
    param_block: $ => $._param_block,

    _param_block: $ => choice(seq($.attribute, $._param_block), seq(keyword("param"), $.parameters)),

    named_block: $ => prec(1, seq(choice(...BLOCKS.map(keyword)), field("body", $.block))),

    function_definition: $ =>
      seq(
        choice(keyword("function"), keyword("filter"), keyword("workflow"), keyword("configuration")),
        field("name", $.function_name),
        optional(field("parameters", $.parameters)),
        field("body", $.block),
      ),

    function_name: _ => regex(`${TEXT}+`),

    parameters: $ => seq("(", list($.parameter), ")"),

    parameter: $ =>
      seq(
        repeat(choice($.attribute, $.type_literal)),
        field("name", $._variable),
        optional(seq("=", field("value", $._expression))),
      ),

    if_statement: $ =>
      seq(
        keyword("if"),
        field("condition", $.parenthesized_expression),
        field("consequence", $.block),
        repeat($.elseif_clause),
        optional($.else_clause),
      ),

    elseif_clause: $ =>
      seq(keyword("elseif"), field("condition", $.parenthesized_expression), field("consequence", $.block)),

    else_clause: $ => seq(keyword("else"), $.block),

    // The label is before what it names
    label: _ => regex(`:${NAME}`),

    switch_statement: $ =>
      seq(
        optional($.label),
        keyword("switch"),
        repeat($.command_parameter),
        field("value", $._argument_value),
        field("body", $.switch_body),
      ),

    switch_body: $ => seq("{", repeat(choice($.switch_clause, ";")), "}"),

    switch_clause: $ => seq(field("condition", $._argument_value), field("body", $.block)),

    foreach_statement: $ =>
      seq(
        optional($.label),
        keyword("foreach"),
        repeat(choice($.command_parameter, $._number)),
        "(",
        field("variable", $._variable),
        keyword("in"),
        field("value", $._pipeline_or_assignment),
        ")",
        field("body", $.block),
      ),

    for_statement: $ =>
      seq(
        optional($.label),
        keyword("for"),
        "(",
        optional(
          seq(
            $._for_part,
            optional(choice(seq($._for_part, optional($._pipeline_or_assignment)), $._pipeline_or_assignment)),
          ),
        ),
        ")",
        field("body", $.block),
      ),

    _for_part: $ => choice(seq($._pipeline_or_assignment, choice(";", $._newline)), ";"),

    while_statement: $ =>
      seq(
        optional($.label),
        keyword("while"),
        field("condition", $.parenthesized_expression),
        field("body", $.block),
      ),

    do_statement: $ =>
      seq(
        optional($.label),
        keyword("do"),
        field("body", $.block),
        choice(keyword("while"), keyword("until")),
        field("condition", $.parenthesized_expression),
      ),

    try_statement: $ =>
      seq(keyword("try"), field("body", $.block), repeat($.catch_clause), optional($.finally_clause)),

    catch_clause: $ => seq(keyword("catch"), optional(list1($.type_literal)), field("body", $.block)),

    finally_clause: $ => seq(keyword("finally"), field("body", $.block)),

    trap_statement: $ => seq(keyword("trap"), optional($.type_literal), field("body", $.block)),

    _flow_statement: $ =>
      choice(
        $.return_statement,
        $.throw_statement,
        $.exit_statement,
        $.break_statement,
        $.continue_statement,
      ),

    return_statement: $ => prec.right(seq(keyword("return"), optional($._pipeline_or_assignment))),

    throw_statement: $ => prec.right(seq(keyword("throw"), optional($._pipeline_or_assignment))),

    exit_statement: $ => prec.right(seq(keyword("exit"), optional($._pipeline_or_assignment))),

    break_statement: $ => seq(keyword("break"), optional($._label_name)),

    continue_statement: $ => seq(keyword("continue"), optional($._label_name)),

    _label_name: $ => choice(alias($.identifier, $.label), $._primary),

    // Classes

    class_definition: $ => $._class_definition,

    _class_definition: $ =>
      choice(
        seq($.attribute, $._class_definition),
        seq(
          keyword("class"),
          field("name", alias($.identifier, $.type_identifier)),
          optional(seq(":", list1($._type))),
          field("body", $.class_body),
        ),
      ),

    class_body: $ =>
      seq(
        "{",
        repeat(choice(seq($.property_definition, choice(";", $._newline)), $.method_definition, ";")),
        optional($.property_definition),
        "}",
      ),

    _modifiers: $ => repeat1(choice($.attribute, $.type_literal, keyword("static"), keyword("hidden"))),

    property_definition: $ =>
      seq(optional($._modifiers), field("name", $._variable), optional(seq("=", field("value", $._expression)))),

    method_definition: $ =>
      seq(
        optional($._modifiers),
        field("name", $.identifier),
        field("parameters", $.parameters),
        optional(seq(":", choice(keyword("base"), keyword("this")), alias($._arguments_apart, $.argument_list))),
        field("body", $.block),
      ),

    enum_definition: $ => $._enum_definition,

    _enum_definition: $ =>
      choice(
        seq($.attribute, $._enum_definition),
        seq(
          keyword("enum"),
          field("name", alias($.identifier, $.type_identifier)),
          optional(seq(":", $._type)),
          field("body", $.enum_body),
        ),
      ),

    enum_body: $ =>
      seq("{", repeat(choice(seq($.enum_member, choice(";", $._newline)), ";")), optional($.enum_member), "}"),

    enum_member: $ => seq(field("name", $.identifier), optional(seq("=", field("value", $._expression)))),

    // Numbers, before what they could be taken for: a name, the name of a command, the text of an argument

    _number: $ => choice($.integer, $.float),

    integer: $ => $._integer,

    _integer: _ => /(0[xX][0-9a-fA-F]+|0[bB][01]+|[0-9]+)([uU]?[lLsSyY]|[uUnNdD])?([kKmMgGtTpP][bB])?/,

    float: $ => choice($._float, seq($._integer, $._point)),

    _float: _ => /([0-9]+[.][0-9]+([eE][+-]?[0-9]+)?|[.][0-9]+([eE][+-]?[0-9]+)?|[0-9]+[eE][+-]?[0-9]+)[dDlL]?([kKmMgGtTpP][bB])?/,

    _negative_number: $ =>
      choice(alias(regex(`${DASH}[0-9]+`), $.integer), alias(regex(`${DASH}[0-9]*[.][0-9]+`), $.float)),

    // Pipelines

    _pipeline_or_assignment: $ => choice($._pipeline, $.pipeline_chain, $.assignment),

    assignment: $ =>
      seq(
        field("left", $._expression),
        field("operator", choice("=", "+=", "-=", "*=", "/=", "%=", "??=")),
        field("right", $._statement),
      ),

    pipeline_chain: $ =>
      prec.left(seq($._chained, repeat1(seq(field("operator", choice("&&", "||")), $._chained)))),

    _chained: $ => prec(1, choice($._pipeline, $._flow_statement)),

    _pipeline: $ => choice($._expression, $.command, $.pipeline),

    pipeline: $ =>
      choice(
        seq(choice($._expression, $.command), repeat1(seq("|", $.command))),
        seq($._expression, repeat1($.redirection), repeat(seq("|", $.command))),
      ),

    command: $ =>
      seq(
        choice(
          field("name", $._command_name),
          seq(field("operator", choice("&", ".")), field("name", $._argument_value)),
        ),
        repeat(choice($._argument, $.redirection)),
        optional($.verbatim_argument),
      ),

    _command_name: $ =>
      choice(
        $.command_name,
        ...BLOCKS.map(name => alias(new RegExp(in_any_case(name)), $.command_name)),
        alias($._command_name_with_more, $.concatenation),
      ),

    _command_name_with_more: $ => seq($.command_name, repeat1(seq($._beside, $._more))),

    // A number is an expression, and `7z` a command
    command_name: _ =>
      regex(`([^${ENDS}#@\\[\\]+!=:.0-9\u2013\u2014\u2015-]|${ESCAPE}|[.]${TEXT}|[0-9]+[\\p{L}_])${TEXT}*`),

    _argument: $ =>
      choice($._argument_values, seq($.command_parameter, optional(seq($._beside, $._argument_values)))),

    command_parameter: _ => regex(`${DASH}[\\p{L}_?]([^${ENDS}.:\\[]|${ESCAPE})*:?`),

    // --%, and the rest of the line goes as it is
    verbatim_argument: _ => /--%[^|\r\n]*/,

    _argument_values: $ => prec.right(choice($._argument_value, alias($._argument_array, $.array_literal))),

    _argument_array: $ => prec.right(seq($._argument_value, repeat1(seq(",", $._argument_value)))),

    _argument_array_of_one: $ => prec.right(seq(",", $._argument_value)),

    _argument_value: $ =>
      choice($._argument_start, $.concatenation, alias($._argument_array_of_one, $.array_literal)),

    _argument_start: $ => choice($._number, $._negative_number, $.word, $.splat, $._argument_primary),

    _argument_primary: $ =>
      choice(
        $._value,
        alias($._member_expression_in_argument, $.member_expression),
        alias($._invocation_expression_in_argument, $.invocation_expression),
        alias($._index_expression_in_argument, $.index_expression),
      ),

    ...after_a_value("_", "_in_argument", $ => $._argument_primary, $ => $._argument_primary),

    concatenation: $ => seq($._argument_start, repeat1(seq($._beside, $._more))),

    _more: $ =>
      choice(
        alias($._word_beside, $.word),
        $._variable,
        $._string,
        $.sub_expression,
      ),

    word: _ =>
      choice(
        regex(`([^${ENDS}#@\u2013\u2014\u2015-]|${ESCAPE})${TEXT}*`),
        regex(`@[${LETTER}]*[^${ENDS}${LETTER}]${TEXT}*`),
        regex(`${DASH}(${DASH}${TEXT}*|[0-9]${TEXT}*)?`),
        "$",
      ),

    _word_beside: _ => choice(token.immediate(regex(`${TEXT}+`)), token.immediate("$")),

    redirection: $ =>
      choice(
        alias(/[1-6*]?>&[12]/, $.redirection_operator),
        seq(alias(choice(/[1-6*]?>>?/, "<"), $.redirection_operator), field("target", $._argument_value)),
      ),

    // Expressions

    _expression: $ =>
      choice(
        $._element,
        $.array_literal,
        $.binary_expression,
        $.ternary_expression,
      ),

    _element: $ => choice($._operand, alias($._array_of_one, $.array_literal)),

    _operand: $ =>
      choice(
        $._number,
        $._primary,
        $.type_literal,
        $.cast_expression,
        $.unary_expression,
        $.update_expression,
      ),

    _primary: $ => choice($._value, $.member_expression, $.invocation_expression, $.index_expression),

    // What is the same in an argument
    _value: $ =>
      choice(
        $._variable,
        $._string,
        $.parenthesized_expression,
        $.sub_expression,
        $.array_expression,
        $.hash_literal,
        $.block,
      ),

    // Where a comma can go after what this is in, it is of that: the arguments of a method, the parameters
    array_literal: $ => prec(PREC.array, seq($._element, repeat1(seq(",", $._element)))),

    // `,$x`
    _array_of_one: $ => prec(PREC.unary, seq(",", $._element)),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.logical, operator("and", "or", "xor")],
          [PREC.bitwise, operator("band", "bor", "bxor", "shl", "shr")],
          [PREC.comparison, choice(comparison(...COMPARISONS), operator("as", "is", "isnot"))],
          [PREC.coalesce, "??"],
          [PREC.additive, choice("+", regex(DASH))],
          [PREC.multiplicative, choice("*", "/", "%")],
          [PREC.format, operator("f")],
          [PREC.range, ".."],
        ].map(([precedence, sign]) =>
          prec.left(
            precedence,
            seq(field("left", $._expression), field("operator", alias(sign, $.operator)), field("right", $._expression)),
          ),
        ),
      ),

    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          ":",
          field("alternative", $._expression),
        ),
      ),

    unary_expression: $ =>
      prec(
        PREC.unary,
        seq(
          field(
            "operator",
            alias(
              choice("!", "+", "++", "--", regex(DASH), operator("not", "bnot"), comparison(...COMPARISONS)),
              $.operator,
            ),
          ),
          field("operand", $._operand),
        ),
      ),

    update_expression: $ =>
      prec(PREC.postfix, seq(field("operand", $._primary), field("operator", alias(choice("++", "--"), $.operator)))),

    cast_expression: $ =>
      prec(PREC.unary, seq(field("type", choice($.type_literal, $.attribute)), field("value", $._operand))),

    ...after_a_value("", "", $ => choice($._primary, $._number, $.type_literal), $ => $._primary),

    _member: $ => choice($.identifier, $._variable, $._string, $.parenthesized_expression, $.sub_expression, $.block),

    argument_list: $ => seq(token.immediate("("), list($._expression), ")"),

    _arguments_apart: $ => seq("(", list($._expression), ")"),

    _block_beside: $ => seq(token.immediate("{"), optional($._statements), "}"),

    parenthesized_expression: $ => seq("(", $._pipeline_or_assignment, optional("&"), ")"),

    sub_expression: $ => seq("$(", optional($._statements), ")"),

    array_expression: $ => seq("@(", optional($._statements), ")"),

    hash_literal: $ =>
      seq("@{", repeat(choice(seq($.hash_entry, choice(";", $._newline)), ";")), optional($.hash_entry), "}"),

    hash_entry: $ =>
      seq(field("key", choice($.identifier, $._operand)), "=", field("value", $._statement)),

    // Types

    type_literal: $ => seq("[", $._type, optional(seq(",", $.assembly_name)), "]"),

    assembly_name: _ => /[^\s\[\]][^\[\]]*/,

    _type: $ => choice($.type_name, $.generic_type, $.array_type),

    type_name: $ => seq(repeat(seq(alias($.type_identifier, $.namespace), choice(".", "+"))), $.type_identifier),

    type_identifier: _ => regex(`${NAME}(\`+[0-9]+)?`),

    generic_type: $ => seq(field("name", $.type_name), $.type_arguments),

    type_arguments: $ => seq("[", list1(choice($._type, $.type_literal)), "]"),

    array_type: $ => seq(field("element", $._type), "[", repeat(","), "]"),

    attribute: $ =>
      seq("[", field("name", $.type_name), "(", list($.attribute_argument), ")", "]"),

    attribute_argument: $ =>
      choice(
        $._expression,
        seq(field("name", $.identifier), optional(seq("=", field("value", $._expression)))),
      ),

    identifier: _ => regex(`[${LETTER}]+`),

    // Values

    _variable: $ => choice($.variable, $.braced_variable),

    // `$a:b` has a scope, and in `$a::b` and `"$a: "` the name ends before the sign
    variable: _ => regex(`[$]([${LETTER}][${LETTER}?]*(:[${LETTER}?]+)?|[$^?])`),

    braced_variable: _ => regex(`[$][{]([^}\`]|${ESCAPE})+[}]`),

    splat: _ => regex(`@[${LETTER}]+(:[${LETTER}]+)?`),

    _string: $ => choice($.string, $.verbatim_string, $.here_string, $.verbatim_here_string),

    string: $ =>
      seq(
        alias(regex(`[${DOUBLE}]`), '"'),
        repeat(
          choice(
            alias(choice(token.immediate(prec(1, regex(`[^${DOUBLE}$\`]+`))), token.immediate("$")), $.string_content),
            alias(token.immediate(prec(1, regex(`[${DOUBLE}]{2}`))), $.escape_sequence),
            $._in_text,
          ),
        ),
        alias(token.immediate(regex(`[${DOUBLE}]`)), '"'),
      ),

    _in_text: $ => choice($.escape_sequence, $._variable, $.sub_expression),

    escape_sequence: _ => token.immediate(prec(1, /`(u[{][0-9a-fA-F]+[}]|\r?\n|[^\r\n])/)),

    verbatim_string: $ =>
      seq(
        alias(regex(`[${SINGLE}]`), "'"),
        repeat(
          choice(
            alias(token.immediate(prec(1, regex(`[^${SINGLE}]+`))), $.string_content),
            alias(token.immediate(prec(1, regex(`[${SINGLE}]{2}`))), $.escape_sequence),
          ),
        ),
        alias(token.immediate(regex(`[${SINGLE}]`)), "'"),
      ),

    here_string: $ =>
      seq(
        alias(regex(`@[${DOUBLE}][ \\t]*\\r?\\n`), '@"'),
        choice(
          alias(token.immediate(prec(3, regex(`[${DOUBLE}]@`))), '"@'),
          seq(
            repeat(choice(alias($._here_text, $.string_content), $._in_text)),
            alias(token.immediate(prec(2, regex(`\\r?\\n[${DOUBLE}]@`))), '"@'),
          ),
        ),
      ),

    _here_text: _ =>
      prec.right(repeat1(choice(token.immediate(prec(1, /[^$`\r\n]+/)), token.immediate(prec(1, /\r?\n/)), token.immediate("$")))),

    verbatim_here_string: $ =>
      seq(
        alias(regex(`@[${SINGLE}][ \\t]*\\r?\\n`), "@'"),
        choice(
          alias(token.immediate(prec(3, regex(`[${SINGLE}]@`))), "'@"),
          seq(
            optional(alias($._verbatim_here_text, $.string_content)),
            alias(token.immediate(prec(2, regex(`\\r?\\n[${SINGLE}]@`))), "'@"),
          ),
        ),
      ),

    _verbatim_here_text: _ =>
      repeat1(choice(token.immediate(prec(1, /[^\r\n]+/)), token.immediate(prec(1, /\r?\n/)))),
  },
});
