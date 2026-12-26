// The text of WebAssembly and of its scripts, written from the specification:
// https://webassembly.github.io/spec/core/text/index.html
// https://github.com/WebAssembly/spec/tree/main/interpreter#scripts
// https://github.com/WebAssembly/component-model/blob/main/design/mvp/Text.md

const list = (...items) => seq("(", ...items, ")");

const digits = /[0-9](_?[0-9])*/;

const hex = /[0-9a-fA-F](_?[0-9a-fA-F])*/;

const integer = choice(digits, seq("0x", hex));

// The label and the type of a block
const type = $ => [
  optional(field("label", $.identifier)),
  repeat(choice($.reference, $.parameters, $.results)),
];

module.exports = grammar({
  name: "wat",

  word: $ => $.opcode,

  extras: $ => [/\s/, $.comment_line, $.comment_block, $.annotation],

  // After `block` or `select`, a `(` can be of its type or of the next instruction
  // `(func $a)` in a component says which one, and what it is with more after the name
  conflicts: $ => [
    [$.instruction],
    [$._index, $._component_function],
    [$._index, $._component_type],
    [$._index, $._module_type],
    [$._index, $.component],
    [$._index, $.instance],
    [$._index, $.value],
    [$._index, $._core_declaration],
    [$._sort_reference, $._value_type],
  ],

  inline: $ => [$._sort],

  rules: {
    source_file: $ => repeat(choice($.module, $.component, $._field, $.command)),

    module: $ =>
      list(
        "module",
        optional(choice("definition", "instance")),
        optional(seq(field("name", $.identifier), optional($.identifier))),
        choice(repeat($._field), seq(choice("binary", "quote"), repeat($.string))),
      ),

    _field: $ =>
      choice(
        $.type_definition,
        $.recursive_types,
        $.import,
        $.export,
        $.function,
        $.table,
        $.memory,
        $.global,
        $.tag,
        $.start,
        $.elements,
        $.data,
      ),

    // Types

    type_definition: $ => list("type", optional(field("name", $.identifier)), $._composite),

    recursive_types: $ => list("rec", repeat($.type_definition)),

    _composite: $ => choice($.subtype, $.function_type, $.struct_type, $.array_type, $.continuation_type),

    subtype: $ => list("sub", optional("final"), repeat($._index), $._composite),

    function_type: $ => list("func", repeat(choice($.parameters, $.results))),

    struct_type: $ => list("struct", repeat($.struct_field)),

    struct_field: $ => list("field", optional(field("name", $.identifier)), repeat($._type)),

    array_type: $ => list("array", $._type),

    continuation_type: $ => list("cont", $._index),

    parameters: $ => list("param", optional(field("name", $.identifier)), repeat($._type)),

    results: $ => list("result", repeat($._type)),

    _type: $ => choice($.number_type, $.reference_type, $.mutable_type),

    mutable_type: $ => list("mut", $._type),

    number_type: _ => choice("i32", "i64", "f32", "f64", "v128", "i8", "i16"),

    // funcref, (ref null $a)
    reference_type: $ =>
      choice(
        "anyref",
        "arrayref",
        "contref",
        "eqref",
        "exnref",
        "externref",
        "funcref",
        "i31ref",
        "nullcontref",
        "nullexnref",
        "nullexternref",
        "nullfuncref",
        "nullref",
        "structref",
        list("ref", optional("null"), choice($.heap_type, $._index, $.exact_type)),
      ),

    exact_type: $ => list("exact", $._index),

    heap_type: _ =>
      choice(
        "any",
        "array",
        "cont",
        "eq",
        "exn",
        "extern",
        "func",
        "i31",
        "nocont",
        "noexn",
        "noextern",
        "nofunc",
        "none",
        "struct",
      ),

    // Fields

    // (import "env" "memory" (memory 1)), and inside of what it imports with no more than its names
    import: $ =>
      list("import", $.string, choice($.string, repeat1($.import_item)), optional($._import_type)),

    // https://github.com/WebAssembly/compact-import-section
    import_item: $ => list("item", $.string, optional($._import_type)),

    _import_type: $ => choice($.function, $.table, $.memory, $.global, $.tag),

    export: $ => list("export", $.string, optional($.reference)),

    // (func $a), (type 0), (memory $b)
    reference: $ => list(choice("func", "global", "memory", "table", "tag", "type"), $._index),

    function: $ =>
      list(
        "func",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.reference, $.parameters, $.results, $.locals)),
        optional($.body),
      ),

    body: $ => repeat1($._instruction),

    locals: $ => list("local", optional(field("name", $.identifier)), repeat($._type)),

    table: $ =>
      list(
        "table",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.number_type, $.integer, "shared", $.reference_type, $.elements, $._instruction)),
      ),

    memory: $ =>
      list(
        "memory",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.number_type, $.integer, "shared", $.data, $.page_size)),
      ),

    page_size: $ => list("pagesize", $.integer),

    global: $ =>
      list(
        "global",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import)),
        $._type,
        repeat($._instruction),
      ),

    tag: $ =>
      list(
        "tag",
        optional(field("name", $.identifier)),
        repeat(choice($.export, $.import, $.reference, $.parameters, $.results)),
      ),

    start: $ => list("start", $._index),

    // (elem $a (table 0) (offset i32.const 0) funcref (ref.func 1))
    elements: $ =>
      list(
        "elem",
        repeat(choice($._index, $.reference, "declare", "func", $.reference_type, $.offset, $.item, $._folded)),
      ),

    item: $ => list("item", repeat($._instruction)),

    offset: $ => list("offset", repeat($._instruction)),

    data: $ => list("data", repeat(choice($._index, $.reference, $.offset, $._folded, $.string))),

    // Components

    component: $ =>
      list(
        "component",
        optional(choice("definition", "instance")),
        optional(seq(field("name", $.identifier), optional($.identifier))),
        choice(repeat(choice($._definition, $.reference)), seq(choice("binary", "quote"), repeat($.string))),
      ),

    _definition: $ =>
      choice(
        $.component,
        $.instance,
        $.alias,
        $.canon,
        $.value,
        alias($._core_module, $.module),
        alias($._core_type, $.type_definition),
        alias($._core_recursive_types, $.recursive_types),
        alias($._core_declaration, $.declaration),
        alias($._component_type, $.type_definition),
        alias($._component_function, $.function),
        alias($._component_import, $.import),
        alias($._component_export, $.export),
        alias($._component_start, $.start),
      ),

    _core_module: $ =>
      list(
        "core",
        "module",
        optional(field("name", $.identifier)),
        choice(repeat($._field), seq(choice("binary", "quote"), repeat($.string))),
      ),

    _core_type: $ =>
      list(
        "core",
        "type",
        optional(field("name", $.identifier)),
        choice($._composite, alias($._bare_module_type, $.module)),
      ),

    _core_recursive_types: $ => list("core", "rec", repeat($.type_definition)),

    // (core memory $a (alias core export $b "c"))
    _core_declaration: $ =>
      list(
        "core",
        choice("global", "memory", "table", "tag"),
        optional(field("name", $.identifier)),
        optional($.alias),
      ),

    // What a module imports and exports, with no code: (core module $a (export "b" (func)))
    _module_type: $ => list("core", "module", optional(field("name", $.identifier)), repeat($._module_declaration)),

    _bare_module_type: $ => list("module", repeat($._module_declaration)),

    _module_declaration: $ =>
      choice(
        $.import,
        $.type_definition,
        $.recursive_types,
        $.reference,
        $.alias,
        alias($._core_type, $.type_definition),
        alias($._module_export, $.export),
      ),

    _module_export: $ => list("export", $.string, $._import_type),

    // (instance $a (instantiate $b (with "c" (func $d)))), or with what it exports
    instance: $ =>
      list(
        optional("core"),
        "instance",
        optional(field("name", $.identifier)),
        choice($.instantiation, repeat(choice($._definition, $.reference))),
      ),

    instantiation: $ => list("instantiate", choice($._index, $._component_reference), repeat($.argument)),

    argument: $ =>
      list("with", $.string, choice($._component_reference, alias($._bare_instance, $.instance))),

    _bare_instance: $ => list("instance", repeat(alias($._component_export, $.export))),

    // (alias export $a "b" (func $c))
    alias: $ =>
      list(
        "alias",
        choice(
          seq("export", $._index, repeat1($.string)),
          seq("core", "export", $._index, $.string),
          seq("outer", $._index, $._index),
        ),
        optional($.declaration),
      ),

    declaration: $ => list(optional("core"), $._sort, optional(field("name", $.identifier))),

    _sort: _ =>
      choice("component", "func", "global", "instance", "memory", "module", "table", "tag", "type", "value"),

    // (func $a), (core func $b "c")
    _component_reference: $ => alias($._sort_reference, $.reference),

    _sort_reference: $ => prec.dynamic(1, list(optional("core"), $._sort, $._index, repeat($.string))),

    _component_import: $ => list("import", $._extern_name, repeat($.attribute), optional($._extern)),

    _component_export: $ =>
      list(
        "export",
        optional(field("name", $.identifier)),
        $._extern_name,
        repeat($.attribute),
        repeat(choice($._component_reference, $._extern)),
      ),

    _extern_name: $ => choice($.string, $.interface_name),

    // (interface "a:b/c"), of the first versions
    interface_name: $ => list("interface", $.string),

    attribute: $ => list(choice("external-id", "implements", "version-suffix"), $.string),

    _extern: $ =>
      choice(
        $.component,
        $.instance,
        $.value,
        alias($._module_type, $.module),
        alias($._core_declaration, $.declaration),
        alias($._component_type, $.type_definition),
        alias($._component_function, $.function),
      ),

    // (func $a (param "b" string) (result u32) (canon lift (core func $c "d")))
    _component_function: $ =>
      list(
        optional("core"),
        "func",
        optional(field("name", $.identifier)),
        repeat(
          choice(
            "async",
            $.reference,
            alias($._component_import, $.import),
            alias($._component_export, $.export),
            alias($._component_parameters, $.parameters),
            alias($._component_results, $.results),
          ),
        ),
        optional(choice($.canon, $.alias)),
      ),

    _component_parameters: $ => list("param", optional($.string), $._value_type),

    _component_results: $ => list("result", optional($.string), optional($._value_type)),

    _component_start: $ =>
      list("start", $._index, repeat($._component_reference), repeat(list("result", $.declaration))),

    // (canon lower (func $a) (memory $b "c"))
    canon: $ =>
      list(
        "canon",
        $.builtin,
        repeat(
          choice(
            $._index,
            $._component_reference,
            $.number_type,
            $.canon_option,
            $.string_encoding,
            "async",
            "cancellable",
            "gc",
            "shared",
            alias($._component_function, $.function),
            alias($._component_results, $.results),
          ),
        ),
      ),

    builtin: _ => /[a-z][a-z-]*(\.[a-z-]+)?/,

    canon_option: $ =>
      list(
        choice(
          seq(
            choice("callback", "core-type", "post-return", "realloc"),
            choice(seq($._index, repeat($.string)), $._component_reference),
          ),
          seq("memory", $._component_reference),
        ),
      ),

    string_encoding: $ => seq("string-encoding", token.immediate("="), $.encoding),

    encoding: _ => token.immediate(choice("latin1+utf16", "utf16", "utf8")),

    // The types of a component

    _component_type: $ =>
      list(
        "type",
        optional(field("name", $.identifier)),
        repeat(choice(alias($._component_import, $.import), alias($._component_export, $.export))),
        choice(
          $.primitive_type,
          $.composite_type,
          $.resource_type,
          $.type_bound,
          $.component,
          $.instance,
          alias($._component_function_type, $.function_type),
        ),
      ),

    _component_function_type: $ =>
      list(
        "func",
        optional("async"),
        repeat(choice(alias($._component_parameters, $.parameters), alias($._component_results, $.results))),
      ),

    _value_type: $ => choice($._index, $.primitive_type, $.composite_type),

    primitive_type: _ =>
      choice(
        "bool",
        "char",
        "error-context",
        "f32",
        "f64",
        "float32",
        "float64",
        "s16",
        "s32",
        "s64",
        "s8",
        "string",
        "u16",
        "u32",
        "u64",
        "u8",
      ),

    // (record (field "a" u8)), (result string (error u32)), (own $a)
    composite_type: $ =>
      list(
        choice(
          "borrow",
          "enum",
          "flags",
          "future",
          "list",
          "map",
          "option",
          "own",
          "record",
          "result",
          "stream",
          "tuple",
          "variant",
        ),
        repeat(choice($._value_type, $.string, $.type_member)),
      ),

    type_member: $ =>
      list(choice("case", "error", "field"), optional($.string), optional($._value_type)),

    resource_type: $ =>
      list(
        "resource",
        list("rep", $.number_type),
        optional(list("dtor", optional("async"), choice($._index, $._component_reference), repeat($.canon_option))),
      ),

    // (sub resource), (eq $a)
    type_bound: $ => list(choice("eq", "sub"), choice("resource", $._index)),

    // (value $a string "b")
    value: $ =>
      list(
        "value",
        optional(field("name", $.identifier)),
        choice($.type_bound, seq($._value_type, optional($._literal))),
      ),

    _literal: $ => choice($.integer, $.float, $.string, $.boolean, $.composite_value, "none", "ok", "error"),

    boolean: _ => choice("true", "false"),

    composite_value: $ =>
      list(
        choice(
          "binary",
          "entry",
          "enum",
          "error",
          "flags",
          "list",
          "map",
          "ok",
          "record",
          "some",
          "tuple",
          "variant",
        ),
        repeat($._literal),
      ),

    // Instructions: one after another, or folded inside of parentheses

    _instruction: $ =>
      choice($.instruction, $._folded, $.block, $.loop, $.if, $.try),

    _folded: $ =>
      choice(
        $.expression,
        alias($._folded_block, $.block),
        alias($._folded_loop, $.loop),
        alias($._folded_if, $.if),
        alias($._folded_try, $.try),
      ),

    instruction: $ => seq($.opcode, repeat($._immediate)),

    expression: $ => list($.opcode, repeat($._immediate), repeat($._instruction)),

    _immediate: $ =>
      choice(
        $._index,
        $.float,
        $.string,
        $.boolean,
        $.memory_argument,
        $.shape,
        $.heap_type,
        $.reference,
        $.parameters,
        $.results,
        $.reference_type,
        $.handler,
      ),

    // offset=4
    memory_argument: $ =>
      seq(choice("align", "offset"), token.immediate("="), alias(token.immediate(integer), $.integer)),

    // v128.const i32x4 1 2 3 4
    shape: _ => choice("i8x16", "i16x8", "i32x4", "i64x2", "f32x4", "f64x2"),

    _end: $ => prec.right(seq("end", optional($.identifier))),

    block: $ => seq("block", ...type($), optional($.body), $._end),

    _folded_block: $ => list("block", ...type($), optional($.body)),

    loop: $ => seq("loop", ...type($), optional($.body), $._end),

    _folded_loop: $ => list("loop", ...type($), optional($.body)),

    if: $ =>
      seq(
        "if",
        ...type($),
        optional($.body),
        optional(seq("else", optional($.identifier), optional($.body))),
        $._end,
      ),

    _folded_if: $ => list("if", ...type($), repeat($._folded), $.then, optional($.else)),

    then: $ => list("then", optional($.body)),

    else: $ => list("else", optional($.body)),

    // The first proposal of exceptions had `try`, and the one of today has `try_table`
    try: $ =>
      choice(
        seq("try_table", ...type($), repeat($.handler), optional($.body), $._end),
        seq(
          "try",
          ...type($),
          optional($.body),
          repeat(seq(choice(seq("catch", $._index), "catch_all"), optional($.body))),
          choice($._end, seq("delegate", $._index)),
        ),
      ),

    _folded_try: $ =>
      list(
        choice("try_table", "try"),
        ...type($),
        repeat($.handler),
        optional($.body),
      ),

    // (catch $exception $label), (on $tag $label)
    handler: $ =>
      list(choice("catch", "catch_all", "catch_all_ref", "catch_ref", "delegate", "do", "on"), repeat(choice($._index, "switch", $._instruction))),

    // Scripts

    command: $ =>
      list(
        choice(
          "assert_exception",
          "assert_exhaustion",
          "assert_invalid",
          "assert_invalid_custom",
          "assert_malformed",
          "assert_malformed_custom",
          "assert_return",
          "assert_return_arithmetic_nan",
          "assert_return_canonical_nan",
          "assert_suspension",
          "assert_trap",
          "assert_unlinkable",
          "either",
          "get",
          "input",
          "invoke",
          "output",
          "register",
          "script",
          "shared",
          "thread",
          "wait",
        ),
        repeat(choice($.identifier, $.string, $.module, $.component, $.command, $.expression)),
      ),

    // Tokens

    _index: $ => choice($.identifier, $.integer),

    identifier: $ => choice(/\$[0-9A-Za-z!#$%&'*+\-./:<=>?@\\^_`|~]+/, seq("$", $.string)),

    opcode: _ => /[a-z][a-z0-9_.]*/,

    integer: _ => token(seq(optional(/[+-]/), integer)),

    float: _ =>
      token(
        prec(
          1,
          seq(
            optional(/[+-]/),
            choice(
              seq(digits, ".", optional(digits), optional(seq(/[eE][+-]?/, digits))),
              seq(digits, /[eE][+-]?/, digits),
              seq("0x", hex, ".", optional(hex), optional(seq(/[pP][+-]?/, digits))),
              seq("0x", hex, /[pP][+-]?/, digits),
              "inf",
              seq("nan", optional(choice(":canonical", ":arithmetic", seq(":0x", hex)))),
            ),
          ),
        ),
      ),

    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(4, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(/\\([0-9a-fA-F]{2}|u\{[0-9a-fA-F_]+\}|[^0-9a-fu])/),

    // (@name "x")
    annotation: $ =>
      seq("(@", choice(token.immediate(/[0-9A-Za-z!#$%&'*+\-./:<=>?@\\^_`|~]+/), $.string), repeat($._annotated), ")"),

    _annotated: $ => choice($.string, /[^\s()"]+/, seq(choice("(", "(@"), repeat($._annotated), ")")),

    comment_line: _ => token(seq(";;", /.*/)),

    comment_block: $ => seq(token(prec(3, "(;")), repeat(choice(token(prec(2, /[^(;]+|[(;]/)), $.comment_block)), token(prec(3, ";)"))),
  },
});
