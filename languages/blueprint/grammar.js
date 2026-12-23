// Blueprint, written from its reference:
// https://gnome.pages.gitlab.gnome.org/blueprint-compiler/reference/syntax.html

const sep1 = (separator, rule) => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "blueprint",

  word: $ => $.identifier,

  extras: $ => [/\s/, $.comment],

  rules: {
    source_file: $ =>
      repeat(
        choice(
          $.import_statement,
          $.domain_statement,
          $.template_definition,
          $.object_definition,
          $.menu_definition,
        ),
      ),

    // using Gtk 4.0;
    import_statement: $ => seq("using", alias($.identifier, $.namespace), $.version_number, ";"),

    version_number: _ => /\d+(\.\d+)*/,

    // translation-domain "app";
    domain_statement: $ => seq("translation-domain", $.string, ";"),

    // template $Window : Adw.ApplicationWindow { ... }
    template_definition: $ =>
      seq("template", field("name", $.object), optional(seq(":", field("parent", $.object))), $.block),

    // [titlebar] Gtk.HeaderBar header { ... }
    object_definition: $ => seq(optional($.decorator), $._object),

    _object: $ => seq(field("class", $.object), optional(field("id", $.object_id)), $.block),

    object_id: $ => $.identifier,

    // Box, Gtk.Box, $Custom
    object: $ =>
      choice(
        seq(optional(choice("$", ".")), alias($.identifier, $.type)),
        seq(alias($.identifier, $.namespace), ".", alias($.identifier, $.type)),
      ),

    // [action response=ok default]
    decorator: $ =>
      seq("[", repeat1(choice($.identifier, seq($.identifier, "=", choice($.identifier, $.number)))), "]"),

    block: $ =>
      seq(
        "{",
        repeat(
          choice(
            $.property_definition,
            $.signal_binding,
            $.list_definition,
            $.group_definition,
            $.condition,
            $.template_definition,
            $.object_definition,
          ),
        ),
        "}",
      ),

    // What a class adds to the language: styles ["flat"] and layout { column: 0; }

    list_definition: $ =>
      seq(choice("items", "marks", "mime-types", "patterns", "responses", "strings", "styles", "suffixes", "widgets"), $.array),

    group_definition: $ =>
      choice(
        seq(choice("accessibility", "layout"), "{", repeat($.property_definition), "}"),
        seq("setters", "{", repeat(alias($._setter, $.property_definition)), "}"),
      ),

    // setters { sidebar.collapsed: true; }
    _setter: $ => seq($.object_id, ".", $._property),

    condition: $ => seq("condition", "(", $.string, ")"),

    // Menus

    menu_definition: $ => seq("menu", optional($.object_id), $.menu_block),

    menu_block: $ =>
      seq("{", repeat(choice($.property_definition, $.menu_section, $.menu_item)), "}"),

    menu_section: $ => seq(choice("section", "submenu"), optional($.object_id), $.menu_block),

    menu_item: $ =>
      seq("item", choice(seq(optional($.object_id), $.menu_block), $.arguments)),

    // Properties and signals

    property_definition: $ => $._property,

    _property: $ =>
      seq(
        alias($.identifier, $.property_name),
        ":",
        choice($._value, $.flags, $.property_binding, alias($._object, $.object_definition), $.array),
        ";",
      ),

    // horizontal | vertical
    flags: $ => seq($.identifier, repeat1(seq("|", $.identifier))),

    property_binding: $ =>
      choice(
        seq("bind", $._expression, repeat(choice("bidirectional", "inverted", "no-sync-create", "sync-create"))),
        seq("bind-property", $._expression, repeat(choice("bidirectional", "inverted", "no-sync-create", "sync-create"))),
        seq("expr", $._expression),
      ),

    // notify::text => $on_text(other) swapped;
    signal_binding: $ =>
      seq(
        alias($.identifier, $.signal_name),
        optional(seq("::", alias($.identifier, $.signal_detail))),
        "=>",
        optional("$"),
        alias($.identifier, $.function_name),
        $.arguments,
        repeat(choice("swapped", "not-swapped", "after")),
        ";",
      ),

    // Values

    _value: $ => choice($.identifier, $._literal),

    _literal: $ => choice($.string, $.gettext_string, $.number, $.float, $.boolean, $.null, $.type_literal),

    boolean: _ => choice("true", "false"),

    null: _ => "null",

    // typeof<Gtk.Box>
    type_literal: $ => seq("typeof", choice(seq("<", $.object, ">"), seq("(", $.object, ")"))),

    // _("Hi"), C_("menu", "Open")
    gettext_string: $ => seq(alias(choice("_", "C_"), $.function_name), $.arguments),

    arguments: $ => seq("(", optional(seq(sep1(",", $._expression), optional(","))), ")"),

    array: $ => seq("[", optional(seq(sep1(",", $._element), optional(","))), "]"),

    // "flat", ok: _("Ok") suggested, mark (-1, bottom)
    _element: $ => choice($.pair, $._value, $.call),

    pair: $ =>
      seq(
        field("key", choice(alias($.identifier, $.property_name), $.string)),
        ":",
        field("value", $._value),
        repeat(choice("destructive", "disabled", "suggested")),
      ),

    call: $ => seq(alias("mark", $.function_name), $.arguments),

    // Expressions

    _expression: $ =>
      choice(
        $._value,
        alias("template", $.identifier),
        alias("item", $.identifier),
        $.member_expression,
        $.cast_expression,
        $.call_expression,
        $.try_expression,
        $.parenthesized_expression,
      ),

    member_expression: $ => prec.left(2, seq($._expression, ".", alias($.identifier, $.property_name))),

    // template.model as <Gio.ListModel>
    cast_expression: $ =>
      prec.left(1, seq($._expression, "as", choice(seq("<", $.object, ">"), seq("(", $.object, ")")))),

    // $format(template.name) as <string>
    call_expression: $ => seq("$", alias($.identifier, $.function_name), $.arguments),

    try_expression: $ => seq("try", "{", sep1(",", $._expression), optional(","), "}"),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    // Tokens

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_-]*/,

    number: _ => /[+-]?(0[xX][0-9a-fA-F_]+|\d[\d_]*)/,

    float: _ => /[+-]?\d[\d_]*\.\d[\d_]*/,

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),
        seq("'", repeat(choice(token.immediate(prec(1, /[^'\\\n]+/)), $.escape_sequence)), token.immediate("'")),
      ),

    escape_sequence: _ => token.immediate(/\\([0-7]{1,3}|x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|[^xu0-7])/),

    comment: _ => token(choice(seq("//", /.*/), seq("/*", /[^*]*\*+([^/*][^*]*\*+)*/, "/"))),
  },
});
