// inherits: _vim

// The scripts of Vim 9, https://vimhelp.org/vim9.txt.html: the commands are the ones of before, and the expressions, the
// blocks and the ends of the lines are other.

const typed = ($, name) => seq(field("name", name), optional($._type_of));

const signature = $ =>
  seq(
    optional($.bang),
    field("name", $._function_name),
    optional(field("type_parameters", $.type_parameters)),
    field("parameters", $.parameters),
    optional($._type_of),
  );

const supertypes = $ => repeat(choice($.extends_clause, $.implements_clause));

const definition = ($, name, head, end) =>
  seq(optional($._modifiers), name, head, $._body, choice(end, $._implicit_end));

const call_of = ($, value) =>
  seq(
    value,
    optional(field("type_arguments", $.type_arguments)),
    alias(token.immediate("("), "("),
    optional(seq(list_of($._expression), optional(","))),
    ")",
  );

module.exports = grammar(upstream, {
  name: "vim9",

  externals: ($, original) => [
    ...externals($, original),
    $._newline,
    $._line_join,
    $._name_signature,
    $._enum_value,
    $._block_open,
    $._block_close,
    $._parameters_open,
    $._types_open,
    $._ternary_colon,
    // It never comes: where it could, an operator can too.
    $._any_operator,
    $.legacy_function,
    $._scope,
  ],

  extras: $ => [/[ \t\r]/, $._line_join, $.line_continuation, $.line_continuation_comment, $.comment],

  rules: {
    ...both,

    script_file: $ => seq(repeat(choice(seq($._statement, $._end), $._end)), optional($._statement)),

    line_continuation_comment: _ => /\n[ \t]*#\\ [^\n]*/,

    _end: $ => choice($._newline, $._line_end, "|"),

    _statement: $ =>
      choice(
        $.command,
        $.let_statement,
        $.user_command,
        $.unknown_command,
        $.range_statement,
        $.if_statement,
        $.while_loop,
        $.for_loop,
        $.try_statement,
        $.function_definition,
        $.legacy_function,
        $.augroup_statement,
        $.highlight_statement,
        $.set_statement,
        $.syntax_statement,
        $.map_statement,
        $.menu_statement,
        $.autocmd_statement,
        $.command_statement,
        $.block,
        $.class_definition,
        $.interface_definition,
        $.enum_definition,
        $.type_definition,
        $.import_statement,
        $.export_statement,
        $.member_statement,
        $.function_signature,
        $.variable_declaration,
        $.assignment,
        $.increment_statement,
        $.expression_statement,
      ),

    // Blocks

    block: $ => seq(alias($._block_open, "{"), $._body, choice(alias($._block_close, "}"), $._implicit_end)),

    for_loop: $ =>
      seq(
        optional($._modifiers),
        alias($._name_for, "for"),
        optional(seq(field("variable", $._variable), "in", field("iterable", $._expression))),
        $._body,
        choice(alias($._name_endfor, "endfor"), $._implicit_end),
      ),

    function_definition: $ => definition($, alias($._name_def, "def"), signature($), alias($._name_enddef, "enddef")),

    // One with no body, of an interface or after `abstract`.
    function_signature: $ => seq(alias($._name_signature, "def"), signature($)),

    class_definition: $ =>
      definition(
        $,
        alias($._name_class, "class"),
        seq(field("name", $.identifier), supertypes($)),
        alias($._name_endclass, "endclass"),
      ),

    interface_definition: $ =>
      definition(
        $,
        alias($._name_interface, "interface"),
        seq(field("name", $.identifier), supertypes($)),
        alias($._name_endinterface, "endinterface"),
      ),

    enum_definition: $ =>
      seq(
        alias($._name_enum, "enum"),
        field("name", $.identifier),
        supertypes($),
        $._end,
        repeat(choice($._block_item, seq(list_of($.enum_value), $._end))),
        choice(alias($._name_endenum, "endenum"), $._implicit_end),
      ),

    enum_value: $ => {
      const name = field("name", alias($._enum_value, $.identifier));

      return choice(name, call_of($, name));
    },

    extends_clause: $ => seq("extends", list_of($._type)),

    implements_clause: $ => seq("implements", list_of($._type)),

    // Declarations

    export_statement: $ => seq(alias($._name_export, $.command_name), $._statement),

    member_statement: $ =>
      seq(
        repeat1(alias(choice($._name_member, $._name_abstract), $.command_name)),
        choice($.variable_declaration, $.class_definition, $.function_definition, $.function_signature),
      ),

    type_definition: $ =>
      seq(alias($._name_type, $.command_name), field("name", $.identifier), "=", field("type", $._type)),

    import_statement: $ =>
      seq(
        alias($._name_import, $.command_name),
        optional("autoload"),
        field("path", $._expression),
        optional(seq("as", field("name", $.identifier))),
      ),

    variable_declaration: $ =>
      seq(
        optional($._modifiers),
        alias($._name_var, $.command_name),
        optional(
          seq(field("left", $._variable), optional(choice(seq("=", field("right", $._expression)), $.heredoc))),
        ),
      ),

    _variable: $ => choice($._identifier, $.typed_variable, $.variable_list),

    typed_variable: $ => seq(field("name", $._identifier), $._type_of),

    variable_list: $ => {
      const one = choice($.identifier, $.typed_variable);

      return seq("[", list_of(one), optional(seq(";", one)), "]");
    },

    // Statements

    assignment: $ =>
      seq(
        optional($._modifiers),
        field("left", $._expression),
        choice(
          seq(
            field("operator", choice("=", "+=", "-=", "*=", "/=", "%=", ".=", "..=")),
            field("right", $._expression),
          ),
          $.heredoc,
        ),
      ),

    increment_statement: $ => seq(choice("++", "--"), $._expression),

    expression_statement: $ => seq(optional($._modifiers), $._expression),

    command: ($, original) =>
      prec.right(
        choice(
          original,
          command_of($, $._name_legacy, rest_of_line($)),
          command_of($, $._name_vim9, $._statement),
        ),
      ),

    command_statement: command_statement($ => $.block),

    heredoc: $ =>
      seq(
        $._heredoc_open,
        repeat(alias($._heredoc_parameter, $.parameter)),
        optional(alias($._heredoc_marker, $.marker_definition)),
        $._block_newline,
        optional(alias($._heredoc_body, $.body)),
        optional(alias($._heredoc_end, $.endmarker)),
      ),

    // Functions

    _function_name: $ =>
      choice(
        $._identifier,
        alias($._function_field, $.field_expression),
        alias($._function_index, $.index_expression),
      ),

    parameters: $ => seq("(", optional(seq(list_of(choice($.parameter, $.spread_parameter)), optional(","))), ")"),

    parameter: $ =>
      seq(
        typed($, choice($.identifier, alias($._function_field, $.field_expression))),
        optional(seq("=", field("value", $._expression))),
      ),

    spread_parameter: $ => seq("...", typed($, $.identifier)),

    lambda_expression: $ =>
      prec.right(
        seq(
          field("parameters", alias($._lambda_parameters, $.parameters)),
          optional($._type_of),
          "=>",
          field("body", choice($._expression, $.block)),
        ),
      ),

    _lambda_parameters: $ =>
      seq(
        alias($._parameters_open, "("),
        optional(seq(list_of(choice($.parameter, $.spread_parameter)), optional(","))),
        ")",
      ),

    // Types, https://vimhelp.org/vim9.txt.html#vim9-types

    _type_of: $ => seq(":", field("type", $._type)),

    _type: $ => choice($._type_name, $.scoped_type, $.generic_type, $.function_type),

    _type_name: $ => alias($.identifier, $.type_identifier),

    scoped_type: $ =>
      seq(
        field("scope", $.identifier),
        token.immediate("."),
        field("name", alias(token.immediate(/[a-zA-Z_][a-zA-Z0-9_]*/), $.type_identifier)),
      ),

    generic_type: $ => seq($._type_name, token.immediate("<"), list_of(choice($._type, $.spread_type)), ">"),

    spread_type: $ => seq("...", $._type),

    optional_type: $ => seq("?", $._type),

    function_type: $ =>
      prec.right(
        seq(
          "func",
          optional(
            seq(
              token.immediate("("),
              optional(seq(list_of(choice($._type, $.spread_type, $.optional_type)), optional(","))),
              ")",
            ),
          ),
          optional(seq(":", field("return_type", $._type))),
        ),
      ),

    type_parameters: $ => seq(alias($._types_open, "<"), optional(list_of($._type_name)), ">"),

    type_arguments: $ => seq(alias($._types_open, "<"), optional(list_of($._type)), ">"),

    // Expressions, https://vimhelp.org/eval.txt.html#expression-syntax

    _value: ($, original) =>
      choice(
        $.integer_literal,
        $.float_literal,
        $.blob_literal,
        $.string_literal,
        alias($._continued_string, $.string_literal),
        $.interpolated_string,
        $.list,
        $.tuple,
        $.dictionary,
        $.lambda_expression,
        $.option,
        $.env_variable,
        $.register,
        $.unary_operation,
        $.cast_expression,
        $.generic_expression,
        $.command_value,
        $.binary_operation,
        $.ternary_expression,
      ),

    _compound: $ =>
      choice(
        $.scoped_identifier,
        $.scope_dict,
        $.field_expression,
        $.index_expression,
        $.slice_expression,
        $.call_expression,
        $.method_expression,
        $.parenthesized_expression,
      ),

    _identifier: $ => choice($.identifier, $.scoped_identifier),

    scope_dict: $ => alias($._scope, $.scope),

    scoped_identifier: $ =>
      seq(alias(choice($._scope, /<[sS][iI][dD]>/), $.scope), alias($._immediate_name, $.identifier)),

    cast_expression: $ => prec(PREC.UNARY, seq("<", field("type", $._type), token.immediate(">"), $._expression)),

    // What `:command` puts in its text, https://vimhelp.org/map.txt.html#<args>
    command_value: _ => /<(([qf]-)?args|(q-)?mods|line[12]|range|count|bang|reg(ister)?)>[0-9]?/,

    // A generic function that is not called yet
    generic_expression: $ =>
      prec.right(PREC.POSTFIX, seq(field("function", $._dict_like), field("type_arguments", $.type_arguments))),

    binary_operation: $ =>
      choice(binary_operation([".."])($), prec.left(PREC.MULTI, operation($, $._any_operator))),

    ternary_expression: ternary_expression($ => alias($._ternary_colon, ":")),

    call_expression: $ =>
      prec(PREC.POSTFIX, call_of($, field("function", choice($._dict_like, $.lambda_expression)))),

    method_expression: $ =>
      prec(
        PREC.POSTFIX,
        call_of(
          $,
          seq(
            field("value", $._expression),
            "->",
            field("function", choice($._function_name, $.parenthesized_expression, $.lambda_expression)),
          ),
        ),
      ),

    dictionary: $ => seq("{", optional(seq(list_of($.dictionary_entry), optional(","))), "}"),

    dictionary_entry: $ =>
      seq(
        field("key", choice($.literal_key, $.string_literal, $.interpolated_string, $.computed_key)),
        ":",
        field("value", $._expression),
      ),

    computed_key: $ => seq("[", $._expression, "]"),
  },
});
