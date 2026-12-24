// What Ripple was before TSRX: what is in an element of a component are statements, and `@name` is
// what a tracked value has.
//
// https://github.com/Ripple-TS/ripple/tree/49762f0a63de0d1845fcd2e6632639c095995336/website/docs
const MEMBER = 15;

const list = (...rules) => seq(optional(seq(choice(...rules), repeat(seq(",", choice(...rules))))), optional(","));

module.exports = grammar(upstream, {
  name: "ripple",

  conflicts: ($, original) =>
    original.concat([
      [$.statement_block, $.object, $.jsx_expression, $.object_type],
      [$.property_name, $.component_expression],
      [$.component_declaration, $.component_expression],
      [$.jsx_expression, $._contextual_identifier],
    ]),

  rules: {
    component_declaration: $ =>
      seq(
        "component",
        field("name", $.identifier),
        optional(field("type_parameters", $.type_parameters)),
        field("parameters", $.formal_parameters),
        field("body", $.component_body),
      ),

    // A component as a value, or as what an object has
    component_expression: $ =>
      seq(
        "component",
        optional(field("name", $.identifier)),
        optional(field("type_parameters", $.type_parameters)),
        field("parameters", $.formal_parameters),
        field("body", $.component_body),
      ),

    primary_expression: ($, original) =>
      choice(
        original,
        $.component_expression,
        $.private_property_identifier,
        $.reactive_array,
        $.reactive_object,
        $.unbox_expression,
      ),

    _expression_statement_primary_expression: ($, original) =>
      choice(original, $.private_property_identifier, $.unbox_expression),

    // An element is a statement by itself, also in the body of an `if` or a `for`
    statement: ($, original) => choice(original, $._element_statement),
    component_statement: ($, original) => choice(original, $.declaration, $._element_statement),
    _element_statement: $ =>
      prec(1, choice($.jsx_element, $.jsx_expression, $.jsx_fragment, $.jsx_self_closing_element)),

    // { @count }
    object: $ =>
      seq(
        "{",
        list(
          $._reserved_identifier,
          $.method_definition,
          $.pair,
          $.shorthand_property_identifier,
          $.spread_element,
          $.unbox_expression,
          $.component_expression,
        ),
        "}",
      ),

    // @count, @(count)
    unbox_expression: $ => prec(MEMBER, seq("@", choice($.identifier, $.parenthesized_expression))),

    // a.@count
    member_expression: ($, original) =>
      choice(
        original,
        prec(
          MEMBER,
          seq(field("object", choice($.expression, $.primary_expression)), choice(".", "?."), field("property", $.unbox_expression)),
        ),
      ),

    // a.@[b]
    subscript_expression: ($, original) =>
      choice(
        original,
        prec.right(
          MEMBER,
          seq(field("object", choice($.expression, $.primary_expression)), choice(".", "?."), "@", "[", field("index", $.expression), "]"),
        ),
      ),

    assignment_expression: ($, original) =>
      choice(original, prec.right(seq(field("left", $.unbox_expression), "=", field("right", $.expression)))),

    augmented_assignment_expression: ($, original) =>
      choice(
        original,
        prec.right(
          seq(
            field("left", $.unbox_expression),
            field("operator", choice("+=", "-=", "*=", "/=", "%=", "**=", "&&=", "||=", "??=")),
            field("right", $.expression),
          ),
        ),
      ),

    // #[1, 2]
    reactive_array: $ => seq("#[", list($.expression, $.spread_element), "]"),

    // #{ a: 1 }
    reactive_object: $ =>
      seq(
        "#{",
        list(
          $.method_definition,
          $.pair,
          $.shorthand_property_identifier,
          $.spread_element,
          $.unbox_expression,
        ),
        "}",
      ),

    // Elements

    jsx_element: $ =>
      choice(
        seq(
          field("open_tag", $.jsx_opening_element),
          repeat(field("children", $.component_statement)),
          field("close_tag", $.jsx_closing_element),
        ),
        $._compat_element,
      ),

    // <tsx:react> What is in it is of React, with its text </tsx:react>
    _compat_element: $ =>
      seq(
        field("open_tag", alias($._compat_opening, $.jsx_opening_element)),
        repeat(field("children", $._compat_child)),
        field("close_tag", alias($._compat_closing, $.jsx_closing_element)),
      ),
    _compat_opening: $ =>
      seq("<", field("name", alias($._compat_name, $.jsx_element_name)), repeat(field("attribute", $._jsx_attribute)), ">"),
    _compat_closing: $ => seq("</", field("name", alias($._compat_name, $.jsx_element_name)), ">"),
    _compat_name: $ => choice(alias("tsx", $.identifier), alias($._compat_namespace, $.jsx_namespace_name)),
    _compat_namespace: $ => seq(alias("tsx", $.identifier), ":", $.identifier),

    _compat_child: $ =>
      choice(
        $.jsx_expression,
        $.jsx_fragment,
        $.jsx_self_closing_element,
        $.jsx_text,
        alias($._react_element, $.jsx_element),
      ),
    _react_element: $ =>
      seq(
        field("open_tag", $.jsx_opening_element),
        repeat(field("children", $._compat_child)),
        field("close_tag", $.jsx_closing_element),
      ),

    jsx_fragment: $ =>
      seq(
        field("open_tag", $.jsx_opening_fragment),
        repeat(field("children", $._compat_child)),
        field("close_tag", $.jsx_closing_fragment),
      ),

    // <@Tag>, <a.@Tag>
    jsx_element_name: ($, original) => choice(original, $.unbox_expression),
    jsx_non_namespaced_element_name: ($, original) => choice(original, $.unbox_expression),
    jsx_member_name: $ => seq(choice($.identifier, $.unbox_expression), repeat1(seq(".", choice($.identifier, $.unbox_expression)))),

    // {ref a}, {html b}
    jsx_expression: ($, original) =>
      choice(original, seq("{", field("directive", choice("html", "ref", "text")), $.expression, "}")),

    property_name: ($, original) => choice(original, alias("component", $.identifier)),

    _contextual_identifier: ($, original) =>
      choice(original, ...["html", "ref", "text"].map(word => alias(word, $.identifier))),
  },
});
