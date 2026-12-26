// inherits: _typescript

// Flow is JavaScript with types that are mostly the ones of TypeScript, and is read as it:
// https://flow.org/en/docs/lang/

const tsx = grammar(typescript("tsx"), { name: "tsx", rules: jsx });

const several = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));
const list = rule => optional(seq(several(rule), optional(",")));

const variance = field => field("variance", choice("+", "-"));

// `<T>(a: T)`, and `=> T`
const taken = $ => [
  field("type_parameters", optional($.type_parameters)),
  field("parameters", alias($._type_list, $.formal_parameters)),
];
const returned = $ => ["=>", field("return_type", choice($.type, $.asserts, $.type_predicate))];

// What isn't known until later: whether something is an expression or a type, a pattern or a type, which member of a
// type or a class, and which type
const ONE_OR_OTHER = [
  "_destructuring_pattern _rest_parameter",
  "_match_pattern or_pattern",
  "_parameter renders_type",
  "_parameter_name _named_type",
  "_property_name _parameter",
  "_property_name _type_key",
  "_property_name accessibility_modifier _parameter",
  "_property_name override_modifier _parameter",
  "_property_name property_signature index_signature _parameter _type_call _type_method",
  "accessibility_modifier _parameter",
  "arrow_function predefined_type",
  "arrow_function primary_type",
  "conditional_type _declared_extends",
  "conditional_type mixins_clause",
  "construct_signature _parameter",
  "enum_body",
  "flow_maybe_type function_type",
  "formal_parameters _type_list",
  "implements_clause conditional_type",
  "index_type_query function_type",
  "labeled_statement _property_name _parameter",
  "literal_type _computed_key",
  "method_definition public_field_definition method_signature abstract_method_signature index_signature",
  "nested_identifier nested_type_identifier _parameter",
  "override_modifier _parameter",
  "parenthesized_type _type_parameter",
  "pattern _parameter renders_type",
  "pattern _parameter",
  "pattern renders_type",
  "predefined_type _parameter",
  "primary_expression _computed_key",
  "primary_expression _function_type",
  "primary_expression _match",
  "primary_expression _object_method _type_method",
  "primary_expression _parameter renders_type",
  "primary_expression _parameter",
  "primary_expression _parameter_name _named_type",
  "primary_expression _property_name _match",
  "primary_expression _property_name _parameter _match",
  "primary_expression _property_name _parameter record_expression",
  "primary_expression _property_name _parameter",
  "primary_expression _property_name _type_key",
  "primary_expression _property_name accessibility_modifier _parameter",
  "primary_expression _property_name override_modifier _parameter",
  "primary_expression _property_name property_signature index_signature _parameter _type_call _type_method",
  "primary_expression _property_name record_expression",
  "primary_expression arrow_function _property_name _parameter",
  "primary_expression component_type",
  "primary_expression function_type",
  "primary_expression generic_type record_expression",
  "primary_expression literal_type _computed_key",
  "primary_expression nested_identifier nested_type_identifier _parameter",
  "primary_expression pattern _parameter",
  "primary_expression pattern internal_slot",
  "primary_expression pattern predefined_type _parameter",
  "primary_expression pattern primary_type _parameter",
  "primary_expression pattern primary_type internal_slot",
  "primary_expression predefined_type _parameter",
  "primary_expression primary_type _parameter",
  "primary_expression property_signature index_signature _type_call _type_method",
  "primary_expression record_expression",
  "primary_expression renders_type",
  "primary_type _parameter",
  "primary_type internal_slot",
  "property_signature construct_signature index_signature _type_call _type_method",
  "property_signature index_signature _parameter _type_call _type_method",
  "public_field_definition abstract_method_signature index_signature",
  "public_field_definition index_signature",
  "readonly_type _parameter",
  "rest_pattern _parameter renders_type",
  "rest_pattern _parameter",
  "rest_pattern literal_type",
  "rest_pattern predefined_type",
  "rest_pattern primary_type",
  "rest_pattern readonly_type _parameter",
  "spread_element rest_type",
  "type function_type",
  "type renders_type",
  "undefined _type_key",
];

module.exports = grammar(tsx, {
  name: "flow",

  // `?A => B` is `(?A) => B`
  precedences: ($, original) =>
    original.concat([
      [$.flow_maybe_type, $.function_type],
      [$.intersection_type, $.union_type, $.conditional_type, $._function_type, $.function_type],
    ]),

  conflicts: ($, original) => [
    ...original,
    ...ONE_OR_OTHER.map(names => names.split(" ").map(name => $[name])),
  ],

  rules: {
    // `a /*: T */` has its type in a comment, which is alone there
    program: ($, original) => choice(original, $.type_annotation),

    _reserved_identifier: ($, original) =>
      choice(original, "component", "hook", "match", "opaque", "record", "renders", "writeonly", "mixins", "proto"),

    // Types

    // `(string, a: T, b?: T, ...Array<T>) => T` and `string => T`
    function_type: $ =>
      prec.left(seq(choice(seq(optional("hook"), ...taken($)), field("parameter", $.primary_type)), ...returned($))),
    _function_type: $ => prec.left(seq(optional("hook"), ...taken($), ...returned($))),
    _type_list: $ => seq("(", list($._type_parameter), ")"),
    _type_parameter: $ =>
      choice(
        $.type,
        $.rest_type,
        alias($._named_type, $.required_parameter),
        alias($._optional_type, $.optional_parameter),
      ),
    _named_type: $ =>
      seq(
        field("pattern", choice($._parameter, $.this, alias($._rest_parameter, $.rest_pattern))),
        field("type", $.type_annotation),
      ),
    _optional_type: $ =>
      seq(
        field("pattern", choice($._parameter, alias($._rest_parameter, $.rest_pattern))),
        "?",
        field("type", $.type_annotation),
      ),
    _parameter: $ => choice($.identifier, alias($._reserved_identifier, $.identifier)),
    _rest_parameter: $ => seq("...", choice($._parameter, $.array_pattern)),
    _signature: $ =>
      seq(
        ...taken($),
        field("return_type", optional($._return_type)),
      ),
    _return_type: $ => choice($.type_annotation, $.asserts_annotation, $.type_predicate_annotation),

    // `component(a: T, ...Props) renders T`
    component_type: $ =>
      prec.right(
        seq(
          "component",
          field("type_parameters", optional($.type_parameters)),
          field("parameters", alias($._component_types, $.formal_parameters)),
          optional($.renders_type),
        ),
      ),
    _component_types: $ => seq("(", list($._component_type), ")"),
    _component_type: $ =>
      choice(
        $.rest_type,
        alias($._property_type, $.required_parameter),
        alias($._optional_property_type, $.optional_parameter),
      ),
    _property_type: $ =>
      seq(
        $._property_type_name,
        field("type", $.type_annotation),
      ),
    _optional_property_type: $ =>
      seq(
        $._property_type_name,
        "?",
        field("type", $.type_annotation),
      ),
    _property_type_name: $ =>
      seq(
        field("name", choice($._parameter, $.string, alias($._rest_parameter, $.rest_pattern))),
        optional(seq("as", field("pattern", $._parameter))),
      ),
    renders_type: $ =>
      prec.right(seq(choice("renders", "renders?", "renders*"), choice($.primary_type, $.infer_type))),

    interface_type: $ =>
      seq("interface", optional($.extends_type_clause), field("body", alias($.object_type, $.interface_body))),

    type: ($, original) => choice(original, $.component_type, $.renders_type),
    primary_type: ($, original) => choice(original, $.interface_type),
    // `?(A) => B` can be missing whole, and in `?A => B` only what it takes
    flow_maybe_type: $ =>
      prec.right(
        seq(
          "?",
          choice($.primary_type, $.component_type, $.infer_type, alias($._function_type, $.function_type)),
        ),
      ),
    lookup_type: $ => seq($.primary_type, optional("?."), "[", $.type, "]"),
    type_predicate: ($, original) => seq(optional("implies"), original),
    tuple_parameter: ($, original) => seq(optional(choice(variance(field), "readonly", "writeonly")), original),
    optional_tuple_parameter: ($, original) =>
      seq(optional(choice(variance(field), "readonly", "writeonly")), original),
    type_query: ($, original) => choice(original, prec.right(seq("typeof", $.parenthesized_type))),
    mapped_type_clause: ($, original) =>
      either(original, "_type_identifier", alias($._reserved_identifier, $.type_identifier)),
    rest_type: $ => seq("...", optional($.type)),
    type_arguments: $ => seq("<", list($.type), ">"),
    type_parameter: ($, original) =>
      change(original, it => (it.name === "name" ? seq(optional(variance(field)), it) : it)),

    // `{+a: T, b?: T, [string]: T, (T): T, m(T): T, ...T, ...}`
    object_type: $ =>
      choice(seq("{", optional($._type_members), "}"), seq("{|", optional($._type_members), "|}")),
    _type_members: $ => seq(several($._type_member, choice(",", $._semicolon)), optional(choice(",", $._semicolon))),
    _type_member: $ =>
      choice(
        $.property_signature,
        $.index_signature,
        $.rest_type,
        $.construct_signature,
        alias($._type_call, $.call_signature),
        alias($._type_method, $.method_signature),
      ),
    _type_words: $ =>
      repeat1(
        choice("static", "proto", "readonly", "writeonly", "abstract", $.accessibility_modifier, $.override_modifier),
      ),
    _type_key: $ =>
      choice(
        alias($._parameter, $.property_identifier),
        alias(choice(/@@\w+/, "undefined"), $.property_identifier),
        $.internal_slot,
        $.string,
        $.number,
      ),
    _computed_key: $ => seq("[", choice($.string, $.number, $._matched_name), "]"),
    internal_slot: $ => seq("[", "[", $._parameter, "]", "]"),
    property_signature: $ =>
      seq(
        optional($._type_words),
        optional(variance(field)),
        field("name", $._type_key),
        optional("?"),
        field("type", $.type_annotation),
      ),
    _type_call: $ => seq(optional($._type_words), $._signature),
    _type_method: $ =>
      seq(
        optional($._type_words),
        optional("async"),
        optional(choice("get", "set")),
        field("name", choice($._type_key, alias($._computed_key, $.computed_property_name))),
        optional("?"),
        $._signature,
      ),
    index_signature: $ =>
      seq(
        optional($._type_words),
        optional(choice(variance(field), seq(field("sign", choice("-", "+")), "readonly"))),
        "[",
        choice(
          seq(field("name", $._parameter), ":", field("index_type", $.type)),
          field("index_type", $.type),
          $.mapped_type_clause,
        ),
        "]",
        field(
          "type",
          choice(
            $.type_annotation,
            $.omitting_type_annotation,
            $.adding_type_annotation,
            $.opting_type_annotation,
          ),
        ),
      ),

    // Declarations

    declaration: ($, original) =>
      choice(
        original,
        $.opaque_type_declaration,
        $.component_declaration,
        $.hook_declaration,
        $.record_declaration,
      ),

    // `opaque type A: B = C;`
    opaque_type_declaration: $ =>
      seq(
        "opaque",
        "type",
        field("name", $._type_identifier),
        field("type_parameters", optional($.type_parameters)),
        optional(seq("super", field("lower", $.type))),
        field("constraint", optional($.constraint)),
        optional(seq("=", field("value", $.type))),
        $._semicolon,
      ),

    // `enum A of string {B = "b", ...}`
    enum_declaration: ($, original) =>
      change(original, it => (it.name === "body" ? seq(optional(seq("of", field("type", $.type))), it) : it)),
    enum_body: ($, original) =>
      choice(
        original,
        seq("{", repeat(seq(choice(field("name", $._property_name), $.enum_assignment), ",")), "...", "}"),
      ),

    // `component A(a: T, "b" as c: T = 1, ...d: T) renders T {}`
    component_declaration: $ =>
      seq(
        optional("async"),
        "component",
        field("name", $.identifier),
        field("type_parameters", optional($.type_parameters)),
        field("parameters", alias($._component_parameters, $.formal_parameters)),
        optional($.renders_type),
        choice(field("body", $.statement_block), ";"),
      ),
    _component_parameters: $ => seq("(", list($._component_parameter), ")"),
    _component_parameter: $ =>
      choice(
        alias($._property, $.required_parameter),
        alias($._optional_property, $.optional_parameter),
      ),
    _property: $ =>
      seq(
        $._property_names,
        field("type", optional($.type_annotation)),
        optional($._initializer),
      ),
    _optional_property: $ =>
      seq(
        $._property_names,
        "?",
        field("type", optional($.type_annotation)),
        optional($._initializer),
      ),
    _property_names: $ =>
      choice(
        field("pattern", choice($._parameter, $.rest_pattern)),
        seq(field("name", choice($._parameter, $.string)), "as", field("pattern", $.pattern)),
      ),

    hook_declaration: $ =>
      seq(
        optional("async"),
        "hook",
        field("name", $.identifier),
        $._call_signature,
        choice(field("body", $.statement_block), ";"),
      ),

    // `record A<T> implements B {a: T = 1, b() {}}` and `A<T> {a: 1}`
    record_declaration: $ =>
      seq(
        "record",
        field("name", $._type_identifier),
        field("type_parameters", optional($.type_parameters)),
        optional($.implements_clause),
        field("body", $.class_body),
      ),
    record_expression: $ =>
      prec(
        "call",
        seq(
          field("constructor", choice($.identifier, $.member_expression)),
          field("type_arguments", optional($.type_arguments)),
          field("arguments", $.object),
        ),
      ),

    // `function a(b: T): boolean %checks {}`
    _call_signature: ($, original) =>
      choice(
        seq(original, optional($.predicate)),
        seq(
          field("type_parameters", optional($.type_parameters)),
          field("parameters", $.formal_parameters),
          ":",
          $.predicate,
        ),
      ),
    predicate: $ => prec.right(seq("%checks", optional(seq("(", $.expression, ")")))),

    // What is somewhere else
    ambient_declaration: $ =>
      seq(
        "declare",
        choice(
          $._declared,
          alias($._declared_export, $.export_statement),
          seq("global", $.statement_block),
          seq("module", ".", alias($.identifier, $.property_identifier), $.type_annotation, $._semicolon),
        ),
      ),
    _declared: $ =>
      choice(
        $.variable_declaration,
        $.lexical_declaration,
        $.type_alias_declaration,
        $.opaque_type_declaration,
        $.interface_declaration,
        $.enum_declaration,
        $.module,
        $.internal_module,
        $._declared_value,
      ),
    _declared_value: $ =>
      choice(
        alias($._declared_function, $.function_signature),
        alias($._declared_class, $.class_declaration),
        alias($._declared_component, $.component_declaration),
        alias($._declared_hook, $.hook_declaration),
      ),
    _declared_export: $ =>
      seq(
        "export",
        choice(
          field("declaration", $._declared),
          seq("default", field("declaration", $._declared_value)),
          seq("default", field("value", $.type), $._semicolon),
          seq("*", $._from_clause, $._semicolon),
          seq($.namespace_export, $._from_clause, $._semicolon),
          seq($.export_clause, optional($._from_clause), $._semicolon),
        ),
      ),
    _declared_function: $ =>
      seq(
        optional("async"),
        "function",
        field("name", $._parameter),
        $._signature,
        optional($.predicate),
        $._semicolon,
      ),
    _declared_class: $ =>
      seq(
        optional("abstract"),
        "class",
        field("name", $._type_identifier),
        field("type_parameters", optional($.type_parameters)),
        optional(alias($._declared_heritage, $.class_heritage)),
        field("body", alias($.object_type, $.class_body)),
      ),
    _declared_heritage: $ =>
      repeat1(choice(alias($._declared_extends, $.extends_type_clause), $.mixins_clause, $.implements_clause)),
    // `declare class A extends mixin(B) {}`
    _declared_extends: $ => seq("extends", several(seq(field("type", $.type), optional($.parenthesized_type)))),
    mixins_clause: $ => seq("mixins", several($.type)),
    _declared_component: $ =>
      seq(
        optional("async"),
        "component",
        field("name", $.identifier),
        field("type_parameters", optional($.type_parameters)),
        field("parameters", alias($._component_types, $.formal_parameters)),
        optional($.renders_type),
        ";",
      ),
    _declared_hook: $ => seq(optional("async"), "hook", field("name", $.identifier), $._signature, $._semicolon),

    // `+a: T;` of a class
    _modifiers: ($, original) => repeat1(choice(original.content, "writeonly")),
    public_field_definition: ($, original) =>
      change(original, it => (it.name === "name" ? seq(optional(variance(field)), it) : it)),

    // Statements and expressions

    // `for (const a: T of b) {}`
    _for_header: ($, original) =>
      change(original, it => (it.name === "left" ? seq(it, optional(field("type", $.type_annotation))) : it)),

    expression: ($, original) => choice(original, $.match_expression),
    primary_expression: ($, original) => choice(original, $.record_expression),
    statement: ($, original) => choice(original, $.match_statement),

    // `match (a) {{b: 1, const c} if (c) => c, _ => 0}`
    match_expression: $ => prec("literal", $._match),
    match_statement: $ => prec("declaration", $._match),
    _match: $ => seq("match", field("value", $.arguments), field("body", $.match_body)),
    match_body: $ => seq("{", repeat($.match_case), optional(alias($._last_case, $.match_case)), "}"),
    match_case: $ =>
      seq(
        $._match_head,
        choice(
          seq(field("value", $.expression), ","),
          seq(field("value", $.statement_block), optional(",")),
        ),
      ),
    _last_case: $ => seq($._match_head, field("value", $.expression)),
    _match_head: $ =>
      seq(field("pattern", $._match_pattern), optional(field("guard", $.match_guard)), "=>"),
    match_guard: $ => seq("if", $.parenthesized_expression),

    _match_pattern: $ => choice($._one_pattern, $.as_pattern, $.or_pattern),
    _one_pattern: $ =>
      choice(
        $._matched_name,
        $.literal_type,
        $.binding_pattern,
        $.instance_pattern,
        alias($._matched_object, $.object_pattern),
        alias($._matched_array, $.array_pattern),
        seq("(", $._match_pattern, ")"),
      ),
    _matched_name: $ =>
      choice(
        $._parameter,
        alias($._matched_member, $.member_expression),
        alias($._matched_subscript, $.subscript_expression),
      ),
    _matched_member: $ =>
      seq(field("object", $._matched_name), ".", field("property", alias($.identifier, $.property_identifier))),
    _matched_subscript: $ =>
      seq(field("object", $._matched_name), "[", field("index", choice($.string, $.number)), "]"),
    as_pattern: $ =>
      prec(-1, seq(choice($._one_pattern, $.or_pattern), "as", choice($._parameter, $.binding_pattern))),
    or_pattern: $ => prec.right(seq(optional("|"), several($._one_pattern, "|"))),
    binding_pattern: $ => seq(field("kind", choice("const", "let", "var")), field("name", $._parameter)),
    instance_pattern: $ =>
      seq(field("constructor", $._matched_name), field("fields", alias($._matched_object, $.object_pattern))),
    _matched_object: $ =>
      seq(
        "{",
        list(
          choice(
            alias($._matched_pair, $.pair_pattern),
            alias($._parameter, $.shorthand_property_identifier_pattern),
            $.binding_pattern,
            alias($._matched_rest, $.rest_pattern),
          ),
        ),
        "}",
      ),
    _matched_pair: $ =>
      seq(
        field("key", choice(alias($._parameter, $.property_identifier), $.string, $.number)),
        ":",
        field("value", $._match_pattern),
      ),
    _matched_array: $ => seq("[", list(choice($._match_pattern, alias($._matched_rest, $.rest_pattern))), "]"),
    _matched_rest: $ => seq("...", optional($.binding_pattern)),
  },
});
