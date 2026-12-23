// https://learn.microsoft.com/aspnet/core/mvc/views/razor
// Razor is C# with markup in it, so this is the grammar of C# where a block can have markup and a file
// starts as markup. The nodes of the markup are the ones of https://github.com/tree-sitter/tree-sitter-html
// and the ones that start with `razor_` are of https://github.com/tris203/tree-sitter-razor.
const VOID = [
  "area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "param", "source", "track", "wbr",
];

const markup = $ => [
  $.element,
  $.script_element,
  $.style_element,
  $.html_comment,
  $.razor_line,
  $.razor_escape,
  $.razor_block,
  $.razor_statement,
  $.razor_explicit_expression,
  $.razor_implicit_expression,
];

const quoted = ($, text, quote) =>
  seq(
    quote,
    repeat(
      choice(alias(text, $.attribute_value), $.razor_escape, $.razor_explicit_expression, $.razor_implicit_expression),
    ),
    quote,
  );

module.exports = grammar(upstream, {
  name: "razor",

  extras: ($, original) => original.concat([$.razor_comment]),

  externals: ($, original) =>
    original.concat([
      $.razor_comment,
      $._transition,
      $._directive_start,
      $._template_start,
      $._text,
      $._section_text,
      $._line_text,
      $.raw_text,
      $._double_quoted_text,
      $._single_quoted_text,
      $._directive_attribute_name,
      $._text_attribute_name,
      $._implicit_dot,
      $._implicit_question,
      $._implicit_bang,
      $._line_end,
      // The scanner doesn't take as text the ones that go on with a statement.
      "else",
      "catch",
      "finally",
      "while",
    ]),

  rules: {
    compilation_unit: $ =>
      seq(
        // They start no file of Razor, and the queries of C# have them.
        optional(choice($.shebang_directive, $.extern_alias_directive, $.global_attribute)),
        repeat(choice($._markup, $.doctype, $.erroneous_end_tag, $.razor_directive, $.razor_code, $.razor_section)),
      ),

    _markup: $ => choice(alias($._text, $.text), $.entity, ...markup($)),

    // C# with markup in it

    block: $ => seq("{", repeat(choice($.statement, ...markup($))), "}"),

    switch_section: ($, original) => {
      original.content.members[2] = repeat(choice($.statement, ...markup($)));

      return original;
    },

    // RenderFragment a = @<p>b</p>;
    non_lvalue_expression: ($, original) => choice(original, $.razor_template),

    razor_template: $ => seq(alias($._template_start, "@"), $.element),

    // From `@` to C#

    razor_block: $ => seq(alias($._transition, "@"), $.block),

    razor_code: $ => seq(alias($._directive_start, "@"), choice("code", "functions"), $.declaration_list),

    razor_statement: $ =>
      seq(
        alias($._transition, "@"),
        choice(
          $.if_statement,
          $.switch_statement,
          $.for_statement,
          $.foreach_statement,
          $.while_statement,
          $.do_statement,
          $.try_statement,
          $.using_statement,
          $.lock_statement,
        ),
      ),

    razor_explicit_expression: $ =>
      seq(
        alias($._transition, "@"),
        choice($.parenthesized_expression, alias($._parenthesized_lvalue_expression, $.parenthesized_expression)),
      ),

    // It ends where a space is, but for the ones in its brackets.
    razor_implicit_expression: $ =>
      prec.right(seq(alias($._transition, "@"), choice(alias($._implicit_await, $.await_expression), $._implicit))),

    _implicit_await: $ => prec.right(seq("await", $._implicit)),

    _implicit: $ =>
      choice(
        $.identifier,
        $.predefined_type,
        $.typeof_expression,
        "base",
        "this",
        alias($._implicit_member, $.member_access_expression),
        alias($._implicit_call, $.invocation_expression),
        alias($._implicit_element, $.element_access_expression),
        alias($._implicit_not_null, $.postfix_unary_expression),
        alias($._implicit_conditional, $.conditional_access_expression),
      ),

    _implicit_member: $ =>
      seq(field("expression", $._implicit), alias($._implicit_dot, "."), field("name", $.identifier)),

    _implicit_call: $ => seq(field("function", $._implicit), field("arguments", $.argument_list)),

    _implicit_element: $ => seq(field("expression", $._implicit), field("subscript", $.bracketed_argument_list)),

    _implicit_not_null: $ => seq($._implicit, alias($._implicit_bang, "!")),

    _implicit_conditional: $ =>
      prec.right(seq(field("condition", $._implicit), alias($._implicit_question, "?"), $._implicit_binding)),

    _implicit_binding: $ =>
      choice(
        alias($._implicit_binding_member, $.member_binding_expression),
        alias($.bracketed_argument_list, $.element_binding_expression),
        alias($._implicit_binding_access, $.member_access_expression),
        alias($._implicit_binding_call, $.invocation_expression),
        alias($._implicit_binding_element, $.element_access_expression),
        alias($._implicit_binding_conditional, $.conditional_access_expression),
      ),

    _implicit_binding_member: $ => seq(alias($._implicit_dot, "."), field("name", $.identifier)),

    _implicit_binding_access: $ =>
      seq(field("expression", $._implicit_binding), alias($._implicit_dot, "."), field("name", $.identifier)),

    _implicit_binding_call: $ => seq(field("function", $._implicit_binding), field("arguments", $.argument_list)),

    _implicit_binding_element: $ =>
      seq(field("expression", $._implicit_binding), field("subscript", $.bracketed_argument_list)),

    _implicit_binding_conditional: $ =>
      prec.right(seq(field("condition", $._implicit_binding), alias($._implicit_question, "?"), $._implicit_binding)),

    // Directives: one per line, but for a section

    razor_directive: $ =>
      seq(
        alias($._directive_start, "@"),
        choice(
          $.using_directive,
          alias($._namespace_directive, $.file_scoped_namespace_declaration),
          seq("page", optional($.string_literal), $._directive_end),
          seq(choice("model", "inherits", "implements", "layout"), field("type", $.type), $._directive_end),
          seq("inject", field("type", $.type), optional(field("name", $.identifier)), $._directive_end),
          seq("attribute", $.attribute_list, $._directive_end),
          seq("typeparam", $.type_parameter, optional($.type_parameter_constraints_clause), $._directive_end),
          seq("rendermode", choice($.expression, $.razor_explicit_expression), $._directive_end),
          seq("preservewhitespace", $.boolean_literal, $._directive_end),
          seq(choice("addTagHelper", "removeTagHelper", "tagHelperPrefix"), $.razor_tag_helper, $._directive_end),
        ),
      ),

    _directive_end: $ => seq(optional(";"), $._line_end),

    using_directive: ($, original) => {
      original.members[3] = choice(";", $._line_end);

      return original;
    },

    _namespace_directive: $ => seq("namespace", field("name", $._name), $._directive_end),

    razor_tag_helper: _ => token(prec(1, /[^\s;][^\r\n;]*/)),

    razor_section: $ =>
      seq(
        alias($._directive_start, "@"),
        "section",
        field("name", $.identifier),
        alias($._section_body, $.razor_section_body),
      ),

    // Its own text has its brackets in pairs.
    _section_body: $ =>
      seq(
        "{",
        repeat(choice(alias($._section_text, $.text), $.entity, $._section_braces, $.erroneous_end_tag, ...markup($))),
        "}",
      ),

    _section_braces: $ => seq("{", repeat(choice(alias($._section_text, $.text), $._section_braces)), "}"),

    // @: the rest of the line is markup, and its tags can be open
    razor_line: $ =>
      seq(
        "@:",
        repeat(
          choice(
            alias($._line_text, $.text),
            $.entity,
            $.start_tag,
            alias($._void_tag, $.start_tag),
            $.self_closing_tag,
            $.end_tag,
            $.razor_escape,
            $.razor_explicit_expression,
            $.razor_implicit_expression,
          ),
        ),
        $._line_end,
      ),

    razor_escape: _ => "@@",

    // Markup

    doctype: $ => seq("<!", alias(/[Dd][Oo][Cc][Tt][Yy][Pp][Ee]/, "doctype"), /[^>]+/, ">"),

    html_comment: _ => token(prec(1, /<!--([^-]|-[^-]|--+[^->])*--+>/)),

    entity: _ => /&(#([xX][0-9a-fA-F]{1,6}|[0-9]{1,5})|[A-Za-z]{1,30});?/,

    element: $ =>
      choice(
        seq($.start_tag, repeat($._markup), $.end_tag),
        alias($._void_tag, $.start_tag),
        $.self_closing_tag,
      ),

    script_element: $ => seq(alias($._script_tag, $.start_tag), repeat($._raw), $.end_tag),

    style_element: $ => seq(alias($._style_tag, $.start_tag), repeat($._raw), $.end_tag),

    _raw: $ =>
      choice(
        $.raw_text,
        $.razor_escape,
        $.razor_block,
        $.razor_statement,
        $.razor_explicit_expression,
        $.razor_implicit_expression,
      ),

    start_tag: $ => seq("<", $.tag_name, repeat($._attribute), ">"),

    _void_tag: $ => seq("<", alias($._void_tag_name, $.tag_name), repeat($._attribute), ">"),

    _script_tag: $ => seq("<", alias($._script_tag_name, $.tag_name), repeat($._attribute), ">"),

    _style_tag: $ => seq("<", alias($._style_tag_name, $.tag_name), repeat($._attribute), ">"),

    self_closing_tag: $ =>
      seq(
        "<",
        choice(
          $.tag_name,
          alias($._void_tag_name, $.tag_name),
          alias($._script_tag_name, $.tag_name),
          alias($._style_tag_name, $.tag_name),
        ),
        repeat($._attribute),
        "/>",
      ),

    end_tag: $ => seq("</", $.tag_name, ">"),

    erroneous_end_tag: $ => seq("</", alias($.tag_name, $.erroneous_end_tag_name), ">"),

    // Of two names as long, the first one here is the one it takes.
    _void_tag_name: _ => token.immediate(choice(...VOID)),

    _script_tag_name: _ => token.immediate("script"),

    _style_tag_name: _ => token.immediate("style"),

    tag_name: _ => token.immediate(/!?[A-Za-z][\w:.-]*/),

    _attribute: $ =>
      choice(alias($._markup_attribute, $.attribute), $.razor_explicit_expression, $.razor_implicit_expression, $.razor_statement),

    // `attribute` is also the one of C#.
    _markup_attribute: $ =>
      choice(
        seq(
          choice($.attribute_name, alias($._text_attribute_name, $.attribute_name)),
          optional(seq("=", choice($.quoted_attribute_value, $._unquoted_attribute_value))),
        ),
        // The value of a directive is C#: @onclick="() => Go(1)"
        seq(
          alias($._directive_attribute_name, $.attribute_name),
          optional(seq("=", choice($.razor_attribute_value, $._unquoted_attribute_value))),
        ),
      ),

    // Vue has names with an `@`, and here it is `@@`.
    attribute_name: _ => /(@@|[^<>"'\/=\s@(){}\[\]])[^<>"'\/=\s@]*/,

    quoted_attribute_value: $ => choice(quoted($, $._double_quoted_text, '"'), quoted($, $._single_quoted_text, "'")),

    _unquoted_attribute_value: $ =>
      choice(alias(/([^<>"'=\s@\/]|\/[^<>"'=\s@])+/, $.attribute_value), $.razor_explicit_expression, $.razor_implicit_expression),

    razor_attribute_value: $ =>
      choice(
        seq('"', optional(choice($.expression, $.razor_explicit_expression, $.razor_implicit_expression)), '"'),
        seq("'", optional(choice($.expression, $.razor_explicit_expression, $.razor_implicit_expression)), "'"),
      ),
  },
});
