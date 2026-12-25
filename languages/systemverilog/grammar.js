// Words that Verilog doesn't have, so there they are names: `.do(a)`, `mux ref (…)`, `task expect;`
const NEW = new Set([
  "alias", "before", "bit", "break", "byte", "context", "continue", "cover", "cross", "dist", "do",
  "enum", "expect", "final", "global", "implies", "inside", "int", "let", "local", "matches", "new",
  "null", "priority", "property", "ref", "restrict", "return", "sequence", "soft", "solve", "static",
  "string", "strong", "struct", "super", "tagged", "this", "throughout", "type", "union", "unique",
  "until", "var", "virtual", "void", "weak", "with", "within",
]);

// https://yosyshq.readthedocs.io/projects/yosys/en/latest/cell_index.html
const CELLS = [
  "add", "adff", "adffe", "adlatch", "aldff", "aldffe", "alu", "and", "bmux", "bweqx", "bwmux", "concat", "demux",
  "dff", "dffe", "dffsr", "dffsre", "div", "divfloor", "dlatch", "dlatchsr", "eq", "eqx", "fa", "ff", "fsm", "ge",
  "gt", "lcu", "le", "logic_and", "logic_not", "logic_or", "lt", "lut", "macc", "macc_v2", "mem", "mem_v2",
  "meminit", "meminit_v2", "memrd", "memrd_v2", "memwr", "memwr_v2", "mod", "modfloor", "mul", "mux", "ne", "neg",
  "nex", "not", "or", "pmux", "pos", "pow", "reduce_and", "reduce_bool", "reduce_or", "reduce_xnor", "reduce_xor",
  "sdff", "sdffce", "sdffe", "shift", "shiftx", "shl", "shr", "slice", "sop", "sr", "sshl", "sshr", "sub",
  "tribuf", "xnor", "xor",
];

// Applies `change` to a rule and to what it has inside, from the inside out
const change_inside = (rule, change) => {
  const { content, members } = rule;

  return change({
    ...rule,
    ...(content && { content: change_inside(content, change) }),
    ...(members && { members: members.map(it => change_inside(it, change)) }),
  });
};

// `a, b`, with an `` `ifdef `` or a macro in any place of it, that can have the comma
const with_directives = ($, item) => {
  const directives = optional($._many_directives);
  const between = choice(seq(directives, ",", directives), $._many_directives);

  return seq(directives, item, repeat(seq(between, item)), directives, optional(seq(",", directives)));
};

module.exports = grammar(upstream, {
  name: "systemverilog",

  // The lines of a macro
  extras: ($, original) => [...original, /\\\r?\n/],

  reserved: {
    global: ($, original) => original.filter(word => !NEW.has(word.value)),
  },

  // `localparam a = B[3:0] + 1;`, where `B[3:0]` alone can be a type: a conflict, below
  precedences: ($, original) =>
    original.filter(names => names.map(name => name.value).join() !== "packed_dimension,_constant_part_select_range"),

  conflicts: ($, original) => [
    ...original,
    [$._expression_or_cond_pattern, $._open],
    [$.sequence_instance, $.tf_call, $.net_lvalue, $.hierarchical_identifier],
    [$.sequence_instance, $.tf_call, $.primary, $.net_lvalue],
    [$.data_type, $.directed_port],
    [$.pragma_expression],
    [$.cycle_delay, $.mintypmax_expression],
    [$._expression_or_cond_pattern, $._last, $._open],
    [$.data_type, $.class_type, $.sequence_instance, $.tf_call, $.hierarchical_identifier],
    [$.cycle_delay, $.tf_call, $.hierarchical_identifier],
    [$._assignment_pattern_expression_type, $.cycle_delay, $.tf_call, $.constant_primary, $.hierarchical_identifier],
    [$.class_type, $.cycle_delay],
    [$.cycle_delay, $.tf_call, $.constant_primary, $.hierarchical_identifier],
    [$.cycle_delay, $._number],
    [$._description, $._non_port_module_item, $._package_or_generate_item_declaration, $.statement_item, $._many_directives],
    [$.clockvar, $.tf_call, $.primary, $.variable_lvalue],
    [$.ordered_port_connection, $.event_expression, $._last],
    [$.ordered_port_connection, $.event_expression],
    [$.blocking_assignment, $.expression],
    [$.event_control, $.clocked_property],
    [$.sequence_expr, $.event_control, $.clocked_property],
    [$.class_method, $._package_or_generate_item_declaration],
    [$.case_generate_construct, $.case_keyword],
    [$.port_direction, $.ref_declaration],
    [$.port_direction, $.inout_declaration],
    [$.port_direction, $.output_declaration],
    [$.port_direction, $.input_declaration],
    [$.unpacked_dimension, $.packed_dimension, $._constant_part_select_range],
    [$.packed_dimension, $._constant_part_select_range],
    // `MEMORY • #(.WIDTH(1)) a (.b(c));
    [$.module_instantiation, $._directives],
  ],

  rules: {
    // What a macro stands for is rarely a whole thing
    source_file: ($, original) => seq(repeat("end"), original, optional($._last)),

    _last: $ =>
      choice(
        $.expression,
        $.data_type,
        $.event_expression,
        repeat1($.attribute_instance),
        repeat1($.packed_dimension),
        // `.A(b), .C(d),`
        $.list_of_port_connections,
        // `= 0`, `<= a`
        seq(choice("=", "<="), $.expression),
        $.nonblocking_assignment,
        $.blocking_assignment,
        commas(alias($.directed_port, $.ansi_port_declaration)),
        alias($.clocked_property, $.property_spec),
        alias($.implication, $.property_expr),
        seq("if", "(", $.expression, ")", $.statement_or_null, "else"),
        $._open,
      ),

    // `if (a) begin`, with its `end` in another macro
    _open: $ => choice(seq("if", "(", $.expression, ")", $._open), alias($.open_block, $.seq_block)),
    open_block: $ => seq("begin", repeat($.statement_or_null), optional($._open)),

    // `input logic a`: with no direction it's a declaration
    directed_port: $ =>
      seq(
        $.port_direction,
        optional($.data_type_or_implicit),
        field("port_name", $.port_identifier),
        repeat(choice($.packed_dimension, $.unpacked_dimension)),
        optional(seq("=", $.constant_expression)),
      ),

    // ``typedef `FOO(a) b;``
    type_declaration: ($, original) =>
      choice(original, seq("typedef", $.text_macro_usage, field("type_name", $.type_identifier), ";")),

    // `` `FOO(a, .)``, `` `FOO(a, (b) |=> c)``
    list_of_actual_arguments: $ => {
      const argument = choice(
        $.actual_argument,
        ".",
        seq(".", $._identifier, "(", optional($.actual_argument), ")"),
      );

      return choice(
        seq(argument, repeat(seq(",", optional(argument)))),
        repeat1(seq(",", optional(argument))),
      );
    },
    // What a macro writes in a class
    _description: ($, original) => choice(original, $.class_method),

    // Yosys: a `casez` out of a process
    case_generate_construct: ($, original) =>
      change_inside(original, it => (it.value === "case" ? choice("case", "casez", "casex") : it)),

    // ``bins a = {b} `WITH(c);``
    bins_or_options: ($, original) =>
      change_inside(original, it => (it.members?.[0].value === "with" ? choice(it, $.text_macro_usage) : it)),
    select_expression: ($, original) =>
      choice(original, seq($.cross_identifier, $.text_macro_usage)),

    // The ones that don't start as an `always` of a module
    clocked_property: $ =>
      seq(
        choice($.clocking_event, seq(optional($.clocking_event), "disable", "iff", "(", $.expression_or_dist, ")")),
        $.property_expr,
      ),
    implication: $ => seq($.sequence_expr, choice("|->", "|=>"), $.property_expr),

    // ``a``b``
    simple_identifier: _ => /([a-zA-Z_][\w$]*)?(``[\w$]*)+|[a-zA-Z_][\w$]*/,

    escaped_identifier: _ => /\\[^\s]+/,

    // `` `"a`" ``
    string_literal: ($, original) => choice(original, alias($._macro_string, $.quoted_string)),
    _macro_string: _ => token(seq('`"', /([^`]|`[^"])*/, '`"')),

    // Yosys: `module a (...);`, with its ports in the body. And a comma after the last one, here and in the others.
    list_of_ports: $ =>
      seq("(", choice("...", seq(commas(alias($.port_reference, $.port)), optional(","))), ")"),

    specify_item: ($, original) => choice(original, $._directives),

    _directives: ($, original) => choice(original, $.error_directive),

    // Of Icarus and others
    error_directive: $ => seq("`error", $.quoted_string),

    // Yosys: `$_DFF_N_ a (.C(b));` and `$gt a (.A(b));`, the name of one of its cells
    module_identifier: ($, original) => choice(original, alias($._cell_name, $.simple_identifier)),

    _cell_name: _ => token(prec(1, new RegExp(`\\$(_[A-Za-z0-9_$]+|${CELLS.join("|")})`))),

    // `MEMORY #(.WIDTH(1)) a (.b(c));
    module_instantiation: ($, original) =>
      choice(
        original,
        prec.dynamic(
          -1,
          seq(
            field("instance_type", $.text_macro_usage),
            optional($.parameter_value_assignment),
            commas($.hierarchical_instance),
            ";",
          ),
        ),
      ),

    // Yosys: `_TECHMAP_REPLACE_.MUX4`
    instance_identifier: $ => seq($._identifier, optional(seq(".", $._identifier))),

    // Yosys: `restrict(a);`
    restrict_property_statement: ($, original) =>
      choice(original, seq("restrict", "(", $.expression, ")", ";")),

    _module_path_binary_expression: ($, original) =>
      choice(
        original,
        prec.left(30, seq($.module_path_expression, choice("===", "!=="), $.module_path_expression)),
      ),

    // One region inside of another, and ``if (a) … `ifdef B else if (b) … `endif``
    _generate_item: ($, original) =>
      choice(
        original,
        $.generate_region,
        $.specify_block,
        prec(1, seq($.conditional_compilation_directive, "else", $.generate_block)),
      ),

    // `generate begin … end endgenerate`, of Verilog 1995
    generate_region: $ => seq("generate", choice(repeat($._generate_item), $._block_of_items), "endgenerate"),

    _block_of_items: $ => seq("begin", repeat($._generate_item), "end"),

    // `0:1:2`
    timing_check_limit: ($, original) =>
      seq(original, optional(seq(":", $.expression, ":", $.expression))),

    // `.a(b), `PORTS`, `.a(b), )` and ``PORTS `MORE_PORTS`
    list_of_port_connections: ($, original) =>
      choice(original.members[0], with_directives($, $.named_port_connection), $._many_directives),
    named_port_connection: ($, original) =>
      change_inside(original, it => (it.type === "REPEAT" && it.content.name === "_directives" ? blank() : it)),

    list_of_port_declarations: $ =>
      seq(
        "(",
        optional(
          choice(with_directives($, seq(repeat($.attribute_instance), $.ansi_port_declaration)), $._many_directives),
        ),
        ")",
      ),

    _constant_part_select_range: $ => choice($.constant_range, $.constant_indexed_range),

    named_parameter_assignment: ($, original) => {
      original.members.shift();
      return original;
    },

    // And in any place of the parameters
    list_of_parameter_value_assignments: ($, original) =>
      choice(
        original.members[0],
        with_directives($, $.named_parameter_assignment),
        $._many_directives,
      ),

    _many_directives: $ => prec.right(repeat1($._directives)),

    // `module a;`, and its ports in the body
    _non_port_module_item: ($, original) => choice(original, seq($.port_declaration, ";")),

    _module_item: $ => $._non_port_module_item,

    // `PORTS([1:0])`, `ASSERT(a, b |-> c)` and `ASSERT(a, (b |-> c))`
    actual_argument: ($, original) =>
      choice(
        original,
        seq("[", $._constant_range_expression, "]"),
        seq($.param_expression, choice("|->", "|=>"), $.property_expr),
        seq("(", alias($.implication, $.property_expr), ")"),
        alias($.clocked_property, $.property_spec),
      ),
  },
});

function commas(rule) {
  return seq(rule, repeat(seq(",", rule)));
}
