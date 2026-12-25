// inherits: _python
// https://cython.readthedocs.io/en/latest/src/userguide/language_basics.html
// https://github.com/cython/cython/blob/master/Cython/Compiler/Parsing.py
//
// Python, and the declarations, the types and the operators of C that Cython adds to it.

const CAST = 20;

const WORDS_OF_INTEGERS = ["__signed", "char", "double", "int", "long", "short", "signed", "unsigned"];

const MODIFIERS = ["api", "extern", "inline", "packed", "public", "readonly"];

const CONVENTIONS = ["__cdecl", "__fastcall", "__stdcall"];

const OPERATORS = [
  "!", "!=", "%", "%=", "&", "&&", "&=", "*", "*=", "+", "++", "+=", ",", "-", "--", "-=", "->", "->*", "/",
  "/=", "<", "<<", "<<=", "<=", "<=>", "=", "==", ">", ">=", ">>", ">>=", "^", "^=", "|", "|=", "||", "~",
];

// What is after the `:` of a declaration: lines, or something in the same one
const body = ($, block, line) =>
  field(
    "body",
    choice(seq($._indent, alias(block, $.block)), alias(line, $.block), alias($._no_block, $.block)),
  );

const body_or_end = ($, block, line) => choice(seq(":", body($, block, line)), $._newline);

module.exports = grammar(with_python(upstream), {
  name: "cython",

  conflicts: ($, original) => [
    ...original,
    [$.operator_name],
    [$.operator_name, $._name],
    [$.typed_parameter, $.constrained_type],
    [$.parameter, $.typed_default_parameter, $.typed_parameter],
    [$.constrained_type, $.c_typed_parameter],
    [$.primary_expression, $._name],
    [$.pattern, $.primary_expression, $._named_type],
    [$.c_typed_parameter],
    [$.pattern, $._named_type],
    [$.primary_expression, $._named_type],
    [$._named_type, $._name],
  ],

  reserved: {
    global: ($, original) => [...original, "DEF", "ELIF", "ELSE", "IF", "cdef", "cimport", "cpdef", "ctypedef"],
  },

  rules: {
    keyword_identifier: ($, original) =>
      choice(
        original,
        alias("complex", $.identifier),
        prec(
          -3,
          alias(
            choice(
              ...WORDS_OF_INTEGERS, ...MODIFIERS, "by", "const", "cppclass", "enum", "fused", "gil",
              "include", "namespace", "new", "noexcept", "nogil", "operator", "property", "sizeof", "struct", "union",
              "volatile",
            ),
            $.identifier,
          ),
        ),
      ),

    _simple_statement: ($, original) => choice(original, $.include_statement, $.DEF_statement),
    _compound_statement: ($, original) =>
      choice(original, $.cdef_statement, $.ctypedef_statement, $.property_definition, $.IF_statement),

    // Statements

    import_statement: ($, original) => choice(original, seq("cimport", $._import_list)),
    import_from_statement: ($, original) =>
      choice(
        original,
        seq(
          "from",
          field("module_name", choice($.relative_import, $.dotted_name)),
          "cimport",
          choice($.wildcard_import, $._import_list, seq("(", $._import_list, ")")),
        ),
      ),

    include_statement: $ => seq("include", $.string),

    // What is known when it is compiled
    DEF_statement: $ => seq("DEF", field("name", $._name), "=", field("value", $._expressions)),
    IF_statement: $ =>
      prec.right(
        seq(
          "IF",
          field("condition", $.expression),
          ":",
          field("consequence", $._suite),
          repeat(field("alternative", $.ELIF_clause)),
          optional(field("alternative", $.ELSE_clause)),
        ),
      ),
    ELIF_clause: $ => seq("ELIF", field("condition", $.expression), ":", field("consequence", $._suite)),
    ELSE_clause: $ => seq("ELSE", ":", field("body", $._suite)),

    decorated_definition: ($, original) =>
      choice(original, seq(repeat1($.decorator), field("definition", $.cdef_statement))),

    // for i from 0 <= i < n by 2:
    for_statement: ($, original) =>
      prec.right(
        choice(
          original,
          seq(
            "for",
            optional(seq(field("left", $._left_hand_side), "from")),
            field("right", $.range),
            ":",
            field("body", $._suite),
            optional(field("alternative", $.else_clause)),
          ),
        ),
      ),
    for_in_clause: ($, original) =>
      choice(original, seq("for", field("left", $._left_hand_side), "from", field("right", $.range))),
    range: $ =>
      seq(
        $.primary_expression,
        choice("<", "<=", ">", ">="),
        $._name,
        choice("<", "<=", ">", ">="),
        $.primary_expression,
        optional(seq("by", field("step", $.primary_expression))),
      ),

    property_definition: $ => seq("property", field("name", $._name), ":", field("body", $._suite)),

    // Declarations

    cdef_statement: $ =>
      seq(
        choice("cdef", "cpdef"),
        choice(
          $._declaration,
          $.extern_block,
          seq(repeat($._modifier), ":", body($, $._declarations, $._one_declaration)),
        ),
      ),

    ctypedef_statement: $ => seq("ctypedef", choice($._declaration, $.extern_block)),

    // extern from "a.h" namespace "b" nogil:
    extern_block: $ =>
      seq(
        "extern",
        "from",
        field("path", choice($.string, alias("*", $.wildcard_import))),
        optional(seq("namespace", field("namespace", $.string))),
        optional($.gil_spec),
        ":",
        body($, $._declarations, $._one_declaration),
      ),

    _declarations: $ => seq(repeat($._line_of_declarations), $._dedent),
    _line_of_declarations: $ =>
      choice(
        $._one_declaration,
        $.cdef_statement,
        $.ctypedef_statement,
        $.property_definition,
        alias($._decorated_declaration, $.decorated_definition),
        alias($._IF_declarations, $.IF_statement),
        seq($._stray_indent, alias($._declarations, $.block)),
      ),
    _one_declaration: $ =>
      choice($._declaration, seq(choice($.pass_statement, $.ellipsis, $.string, $.DEF_statement), $._newline)),

    _decorated_declaration: $ =>
      seq(repeat1($.decorator), field("definition", choice($._declaration, $.cdef_statement, $._line_start))),

    _IF_declarations: $ =>
      prec.right(
        seq(
          "IF",
          field("condition", $.expression),
          ":",
          body($, $._declarations, $._one_declaration),
          repeat(field("alternative", alias($._ELIF_declarations, $.ELIF_clause))),
          optional(field("alternative", alias($._ELSE_declarations, $.ELSE_clause))),
        ),
      ),
    _ELIF_declarations: $ =>
      seq("ELIF", field("condition", $.expression), ":", body($, $._declarations, $._one_declaration)),
    _ELSE_declarations: $ => seq("ELSE", ":", body($, $._declarations, $._one_declaration)),

    _declaration: $ =>
      choice(
        $.c_declaration,
        $.c_function_definition,
        $.struct_definition,
        $.enum_definition,
        $.cppclass_definition,
        $.fused_definition,
        alias($._cdef_class, $.class_definition),
      ),

    // int *a = b, c[3] "d"
    c_declaration: $ =>
      seq(
        repeat($._modifier),
        optional(field("type", $.c_type)),
        field("declarator", $._init_declarator),
        repeat(seq(",", field("declarator", $._init_declarator))),
        optional(","),
        optional(";"),
        $._newline,
      ),
    _init_declarator: $ => choice($._declarator, $.init_declarator),
    init_declarator: $ => seq(field("declarator", $._declarator), "=", field("value", $.expression)),

    c_function_definition: $ =>
      seq(
        repeat($._modifier),
        optional(field("type", $.c_type)),
        field("declarator", $._declarator),
        ":",
        field("body", $._suite),
      ),

    _modifier: $ => alias(choice(...MODIFIERS), $.storageclass),

    struct_definition: $ =>
      seq(
        repeat($._modifier),
        choice("struct", "union"),
        field("name", $._name),
        optional($._alias),
        body_or_end($, $._declarations, $._one_declaration),
      ),

    enum_definition: $ =>
      seq(
        repeat($._modifier),
        "enum",
        optional(choice("class", "struct")),
        optional(seq(field("name", $._name), optional($._alias))),
        optional(seq("(", field("type", $.c_type), ")")),
        body_or_end($, $._enumerators, $._line_of_enumerators),
      ),
    _enumerators: $ => seq(repeat($._line_of_enumerators), $._dedent),
    _line_of_enumerators: $ =>
      seq(choice(python_list($.enumerator), $.pass_statement, $.string), $._newline),
    enumerator: $ =>
      seq(field("name", $._name), optional($._alias), optional(seq("=", field("value", $.expression)))),

    // cppclass vector[T, A=*](Base[T]) nogil:
    cppclass_definition: $ =>
      seq(
        repeat($._modifier),
        "cppclass",
        field("name", $._name),
        optional($._alias),
        optional(field("type_parameters", $.template_parameters)),
        optional(field("superclasses", $.base_classes)),
        optional($.gil_spec),
        body_or_end($, $._declarations, $._one_declaration),
      ),
    template_parameters: $ => seq("[", python_list($.template_parameter), "]"),
    template_parameter: $ => seq(field("name", $._name), optional(seq("=", "*"))),
    base_classes: $ => seq("(", optional(python_list($.c_type)), ")"),

    fused_definition: $ =>
      seq(
        repeat($._modifier),
        "fused",
        field("name", $._name),
        ":",
        body($, $._fused_types, $._fused_type),
      ),
    _fused_types: $ => seq(repeat($._fused_type), $._dedent),
    _fused_type: $ => seq(choice($._abstract_type, $.pass_statement, $.string), $._newline),

    // class a.B(C) [object D, type E]:
    _cdef_class: $ =>
      seq(
        repeat($._modifier),
        "class",
        field("name", choice($._name, alias($._name_in_module, $.dotted_name))),
        optional(seq("as", field("alias", $._name))),
        optional(field("superclasses", $.argument_list)),
        optional($.object_specification),
        choice(seq(":", field("body", $._suite)), $._newline),
      ),
    _name_in_module: $ => seq($.identifier, repeat1(seq(".", $.identifier))),
    object_specification: $ =>
      seq("[", python_list(seq(choice("object", "type", "check_size"), $._name)), "]"),

    // Declarators

    _declarator: $ =>
      choice(
        $._name,
        $.operator_name,
        $.pointer_declarator,
        $.array_declarator,
        $.function_declarator,
        $.parenthesized_declarator,
        $.aliased_declarator,
      ),
    pointer_declarator: $ => prec.right(seq($._pointer, field("declarator", $._declarator))),
    array_declarator: $ =>
      prec(CALL, seq(field("declarator", $._declarator), "[", optional(field("size", $.expression)), "]")),
    function_declarator: $ =>
      prec.right(
        CALL,
        seq(
          field("declarator", $._declarator),
          optional(field("type_parameters", $.template_parameters)),
          field("parameters", $.c_parameters),
          repeat(choice($.gil_spec, $.exception_value, "const")),
        ),
      ),
    parenthesized_declarator: $ => seq("(", repeat($.type_qualifier), $.pointer_declarator, ")"),
    // a "b"
    aliased_declarator: $ => seq($._name, $._alias),
    _alias: $ => field("alias", $.string),
    _pointer: $ => prec.right(seq(choice("*", "**", "&", "&&"), repeat($.type_qualifier))),

    operator_name: $ =>
      seq(
        "operator",
        choice(
          ...OPERATORS,
          seq("(", ")"),
          seq("[", "]"),
          seq(choice("new", "delete"), optional(seq("[", "]"))),
          $._name,
        ),
      ),

    c_parameters: $ => seq("(", optional(python_list(choice($.c_parameter, alias("...", $.variadic_parameter)))), ")"),
    c_parameter: $ =>
      seq(
        choice(
          $._name,
          seq(field("type", $.c_type), optional(field("declarator", choice($._declarator, $._abstract_declarator)))),
        ),
        optional($._none),
        optional(seq(":", field("annotation", $.type))),
        optional(seq("=", field("value", choice($.expression, "*", "?")))),
      ),
    _none: $ => seq(choice("not", "or"), $.none),

    exception_value: $ =>
      prec.right(
        choice(
          "noexcept",
          seq(
            "except",
            choice(seq(optional("?"), $.primary_expression), "*", seq("+", optional(choice("*", $.dotted_name)))),
          ),
        ),
      ),
    gil_spec: _ => choice(seq("with", choice("gil", "nogil")), "nogil"),

    // Types

    c_type: $ =>
      prec.right(
        seq(
          repeat($.type_qualifier),
          choice(seq($.int_type, repeat($.type_index)), $._named_type, $.tuple_type),
          optional(seq("complex", repeat($.type_index))),
          repeat($.type_qualifier),
        ),
      ),
    type_qualifier: _ => choice("const", "restrict", "volatile", ...CONVENTIONS),
    int_type: _ => prec.right(repeat1(choice(...WORDS_OF_INTEGERS))),
    _named_type: $ => 
      prec.right(
        seq(
          choice($.identifier, alias(choice("complex", "type"), $.identifier)),
          repeat(choice(seq(".", $.identifier), $.type_index)),
        ),
      ),
    // (int, char *), and `(char *)`, which is only the type
    tuple_type: $ => seq("(", python_list($._abstract_type), ")"),

    // [int, char*], [:, ::1], [3], [double, ndim=2]
    type_index: $ =>
      seq(
        "[",
        optional(python_list(choice($._abstract_type, $.memory_view_index, $.keyword_argument, $.ellipsis, $._size))),
        "]",
      ),
    _size: $ => choice($.integer, $.string, $.binary_operator, $.call),
    memory_view_index: $ =>
      prec.right(
        seq(
          optional($.primary_expression),
          ":",
          optional($.primary_expression),
          optional(seq(":", optional($.primary_expression))),
        ),
      ),

    // char *, int (*)(int)
    _abstract_type: $ => prec.right(seq($.c_type, optional($._abstract_declarator))),
    _abstract_declarator: $ =>
      choice($.abstract_pointer_declarator, $.abstract_function_declarator, $.abstract_array_declarator),
    abstract_pointer_declarator: $ => prec.right(seq($._pointer, optional($._abstract_declarator))),
    abstract_array_declarator: $ => seq("[", optional($.expression), "]"),
    abstract_function_declarator: $ =>
      prec.right(
        seq(
          optional(seq("(", repeat($.type_qualifier), $.abstract_pointer_declarator, ")")),
          $.c_parameters,
          repeat(choice($.gil_spec, $.exception_value)),
        ),
      ),

    // Of a `def`. A word that starts a type is a name too.

    parameter: ($, original) => choice(original, $.keyword_identifier, $.c_typed_parameter),
    typed_parameter: ($, original) => choice(original, seq($.keyword_identifier, ":", field("type", $.type))),
    default_parameter: ($, original) =>
      choice(original, seq(field("name", $.keyword_identifier), "=", field("value", $.expression))),
    typed_default_parameter: ($, original) =>
      choice(
        original,
        seq(field("name", $.keyword_identifier), ":", field("type", $.type), "=", field("value", $.expression)),
      ),
    c_typed_parameter: $ =>
      seq(
        choice(
          seq(field("type", $.c_type), field("declarator", $._declarator), optional($._none)),
          seq(field("declarator", $.identifier), $._none),
        ),
        optional(seq(":", field("annotation", $.type))),
        optional(seq("=", field("value", choice($.expression, "*", "?")))),
      ),

    // Expressions

    integer: (_, original) => choice(original, /([0-9][0-9_]*|0[xX][0-9a-fA-F_]+)([uU][lL]{0,2}|[lL]{1,2}[uU]?)/),
    primary_expression: ($, original) =>
      choice(original, $.cast_expression, $.sizeof_expression, $.new_expression),
    unary_operator: ($, original) =>
      choice(original, prec(CAST, seq(field("operator", "&"), field("argument", $.primary_expression)))),
    cast_expression: $ =>
      prec(CAST, seq("<", field("type", $._abstract_type), optional("?"), ">", field("value", $.primary_expression))),
    sizeof_expression: $ => prec(CALL, seq("sizeof", "(", choice($._abstract_type, $.expression), ")")),
    new_expression: $ => prec(CALL, seq("new", field("type", $.c_type), field("arguments", $.argument_list))),

    _name: $ => choice($.identifier, $.keyword_identifier),
  },
});
