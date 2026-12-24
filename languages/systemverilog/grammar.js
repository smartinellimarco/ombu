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

module.exports = grammar(upstream, {
  name: "systemverilog",

  reserved: {
    global: ($, original) => original.filter(word => !NEW.has(word.value)),
  },

  // `localparam a = B[3:0] + 1;`, where `B[3:0]` alone can be a type: a conflict, below
  precedences: ($, original) =>
    original.filter(names => names.map(name => name.value).join() !== "packed_dimension,_constant_part_select_range"),

  conflicts: ($, original) => [
    ...original,
    [$.unpacked_dimension, $.packed_dimension, $._constant_part_select_range],
    [$.packed_dimension, $._constant_part_select_range],
    // `MEMORY • #(.WIDTH(1)) a (.b(c));
    [$.module_instantiation, $._directives],
  ],

  rules: {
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
      choice(
        original,
        seq(commas($.named_port_connection), ",", repeat($._directives)),
        repeat1($._directives),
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
        seq(
          optional($._many_directives),
          $.named_parameter_assignment,
          repeat(
            seq(optional($._many_directives), ",", optional($._many_directives), $.named_parameter_assignment),
          ),
          optional($._many_directives),
          optional(seq(",", optional($._many_directives))),
        ),
        $._many_directives,
      ),

    _many_directives: $ => prec.right(repeat1($._directives)),

    // `module a;`, and its ports in the body
    _non_port_module_item: ($, original) => choice(original, seq($.port_declaration, ";")),

    _module_item: $ => $._non_port_module_item,

    // `input a `ASSIGNMENT(1),`
    list_of_port_declarations: $ =>
      seq(
        "(",
        optional(
          commas(
            seq(
              optional($.conditional_compilation_directive),
              repeat($.attribute_instance),
              $.ansi_port_declaration,
              optional($.text_macro_usage),
            ),
          ),
        ),
        optional(","),
        ")",
      ),

    // `PORTS([1:0])` and `ASSERT(a, b |-> c)`
    actual_argument: ($, original) =>
      choice(
        original,
        seq("[", $._constant_range_expression, "]"),
        seq($.param_expression, choice("|->", "|=>"), $.property_expr),
      ),
  },
});

function commas(rule) {
  return seq(rule, repeat(seq(",", rule)));
}
