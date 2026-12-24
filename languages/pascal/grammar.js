// Object Pascal, as Delphi and Free Pascal have it:
// https://docwiki.embarcadero.com/RADStudio/en/Fundamental_Syntactic_Elements_(Delphi)
// https://www.freepascal.org/docs-html/ref/ref.html
const insensitive = word => word.replace(/[a-z]/g, c => `[${c}${c.toUpperCase()}]`);

// A keyword, in capitals or not
const kw = word => alias(token(new RegExp(insensitive(word))), word);

const any = (...words) => choice(...words.map(kw));

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));

const list = (rule, separator = ",") => optional(list1(rule, separator));

// With separators that can follow one another, or be the last
const loose = (rule, separator = ";") => repeat1(choice(rule, separator));

const PREC = { conditional: 1, compare: 2, add: 3, multiply: 4, unary: 5, postfix: 7 };

const KEYWORDS = [
  "and", "array", "as", "asm", "begin", "case", "class", "const", "constructor", "destructor", "div", "do", "downto",
  "else", "end", "except", "file", "finally", "for", "function", "goto", "if", "implementation", "in", "inherited",
  "interface", "is", "label", "mod", "nil", "not", "object", "of", "or", "packed", "procedure", "property", "raise",
  "record", "repeat", "set", "shl", "shr", "then", "threadvar", "to", "try", "type", "until", "uses", "var", "while",
  "with", "xor",
];

const SIGNS = [
  "+", "-", "*", "/", "=", "<", ">", "<>", "<=", ">=", ":=", "+=", "-=", "*=", "/=", "**", "><", "<<", "@", "^", ".", "..",
  ",", ";", ":", "(", ")", "[", "]",
];

module.exports = grammar({
  name: "pascal",

  externals: $ => [
    $._directive,
    // Of a conditional where every branch has a body of its own
    $._if,
    $._else,
    $._endif,
    // Around the branches that aren't read in their place
    $._rest_start,
    $._rest_end,
    // Never there: where they are valid tells the scanner where it is
    $._item_start,
    $._definition_start,
    $._arm_start,
    // Before the attributes of a procedure
    $._routine_attributes,
    // `virtual`, `cdecl`: what is said after a declaration
    $.modifier_name,
    $._forward_name,
    $._external_name,
    // {$I version.inc}, where a value goes
    $._included_value,
    // `>>`, but the end of `TList<TList<A>>`
    $._shift_right,
    $._no_body,
    $._asm_newline,
    $._string_content,
    $._recovering,
  ],

  extras: $ => [/\s/, "\ufeff", $.comment, $.preproc_directive, $.preproc_rest],

  word: $ => $.identifier,

  inline: $ => [$._name, $._type_word],

  conflicts: $ => [
    [$._heading],
    [$._bodyless_heading],
    [$._heading, $._bodyless_heading],
    [$._next_item, $.except_clause],
    [$._next_item],
    [$._statements],
    [$.finalization_section],
    [$.initialization_section],
    [$.const_declaration],
    [$.type_declaration],
    [$.property_declaration],
    [$.generic_type, $._expression, $.generic_expression],
    [$.var_declaration],
    [$._expression, $.generic_expression],
    [$.generic_type, $.generic_expression],
    [$.field_declaration],
    [$.attribute, $.guid],
    [$._initializer, $.parenthesized_expression],
    [$.enum_value, $._expression],
    [$.generic_expression],
    [$._type, $.sized_type],
    [$._type_name, $._expression],
    [$.attribute, $._expression],
    [$.dotted_name, $._expression],
    [$.attribute_list, $.set],
  ],

  rules: {
    // More than one, when a conditional chooses
    source_file: $ => seq(repeat($.unit_declaration), repeat($._top_level)),

    _top_level: $ =>
      choice(
        $.interface_section,
        $.implementation_section,
        $.initialization_section,
        $.finalization_section,
        $._definition,
        $._statement,
        // A file that is included can have some members of a class
        $.property_declaration,
        $._item_start,
        ";",
        seq(kw("end"), "."),
        ".",
      ),

    // unit A.B; program C(Input, Output);
    unit_declaration: $ =>
      seq(
        field("kind", any("unit", "program", "library", "package")),
        field("name", $.dotted_name),
        optional(seq("(", list($.identifier), ")")),
        repeat($._modifier),
        ";",
      ),

    interface_section: $ => prec.right(seq(kw("interface"), repeat(choice($._declaration, $._item_start, ";")))),

    implementation_section: $ => prec.right(seq(kw("implementation"), repeat(choice($._definition, $._item_start, ";")))),

    initialization_section: $ => seq(kw("initialization"), optional($._statements)),

    finalization_section: $ => seq(kw("finalization"), optional($._statements)),

    dotted_name: $ => prec.right(seq($._name, repeat(seq(".", $._name)))),

    // Declarations

    _section: $ =>
      choice(
        $.uses_clause,
        $.exports_clause,
        $.type_section,
        $.const_section,
        $.var_section,
        $.label_section,
      ),

    // Of an interface: its procedures have no body
    _declaration: $ => choice($._section, alias($._any_heading, $.procedure_declaration)),

    _definition: $ =>
      choice(
        $._section,
        $._definition_start,
        $.procedure_definition,
        alias($._bodyless, $.procedure_declaration),
      ),

    uses_clause: $ => seq(any("uses", "requires", "contains"), optional(loose($.used_unit, ",")), ";"),

    used_unit: $ => seq(field("name", $.dotted_name), optional(seq(kw("in"), field("path", $.string)))),

    exports_clause: $ => seq(kw("exports"), list($.export), ";"),

    export: $ =>
      seq(
        field("name", $.dotted_name),
        optional($.parameters),
        repeat(choice(seq(any("name", "index"), $._expression), kw("resident"))),
      ),

    label_section: $ => seq(kw("label"), list1(choice($.identifier, $.number)), ";"),

    type_section: $ => prec.right(seq(kw("type"), repeat($.type_declaration))),

    const_section: $ =>
      prec.right(seq(optional(kw("class")), any("const", "resourcestring"), repeat($.const_declaration))),

    var_section: $ => prec.right(seq(optional(kw("class")), any("var", "threadvar"), repeat($.var_declaration))),

    type_declaration: $ =>
      seq(
          repeat($.attribute_list),
          optional(kw("generic")),
          field("name", $._name),
          optional($.type_parameters),
          "=",
          field("type", choice($._type, $.distinct_type, $._structure)),
          repeat($._modifier),
          ";",
          // The name is a macro of Free Pascal
          repeat(choice($._modifier_line, seq(alias($.identifier, $.modifier_name), ";"))),
      ),

    const_declaration: $ =>
      seq(
          repeat($.attribute_list),
          field("name", $._name),
          optional(seq(":", field("type", choice($._type, $._structure)))),
          "=",
          field("value", $._initializer),
          repeat($._modifier),
          ";",
          repeat($._modifier_line),
      ),

    var_declaration: $ => seq(repeat($.attribute_list), $._variables, ";", repeat($._modifier_line)),

    _variables: $ =>
      seq(
        list1(field("name", $._name)),
        ":",
        field("type", choice($._type, $._structure)),
        repeat($._modifier),
        optional(
          seq(
            choice(seq("=", field("value", $._initializer)), seq(kw("absolute"), $._expression)),
            repeat($._modifier),
          ),
        ),
      ),

    // `[Weak]`, `[Test('a', 1)]`
    attribute_list: $ => seq("[", list(choice($.attribute, $._modifier)), "]"),

    attribute: $ => seq(optional(seq($.identifier, ":")), choice($.dotted_name, $.string, $.attribute_call)),

    attribute_call: $ => seq(field("name", $.dotted_name), $.arguments),

    // What goes after a declaration, with a `;` of its own or not

    _modifier_line: $ => prec.dynamic(1, seq(choice(seq(repeat1($._modifier), optional(seq("=", $._initializer))), $.attribute_list), ";")),

    _modifier: $ => choice($.modifier, alias($._last_modifier, $.modifier)),

    modifier: $ =>
      prec.right(
        seq($.modifier_name, optional(choice($.string, $.number, $.dotted_name, seq(":", $._expression), $._named))),
      ),

    // What a procedure that has it has no body
    _last_modifier: $ => choice(alias($._forward_name, $.modifier_name), $._external),

    _named: $ => seq(kw("name"), $._expression),

    // external 'x' name 'y' delayed
    _external: $ =>
      prec.right(
        seq(
          alias($._external_name, $.modifier_name),
          optional($._expression),
          repeat(choice(seq(any("name", "index", "dependency"), $._expression), any("delayed"))),
        ),
      ),

    // Procedures

    _any_heading: $ => choice($._heading, $._bodyless_heading),

    _heading: $ => seq($._heading_start, repeat($.modifier), ";", repeat($._heading_line)),

    // procedure A; forward;
    _bodyless_heading: $ =>
      seq(
        $._heading_start,
        repeat($.modifier),
        choice(
          seq($._final, ";"),
          seq(";", repeat($._heading_line), repeat($.modifier), $._final, ";"),
        ),
        repeat($._modifier_line),
      ),

    _heading_line: $ => seq(choice(repeat1($.modifier), $.attribute_list), ";"),

    _final: $ => seq(alias($._last_modifier, $.modifier), repeat($._modifier)),

    _heading_start: $ =>
      seq(
        optional(seq($._routine_attributes, repeat1($.attribute_list))),
        optional(kw("generic")),
        optional(kw("class")),
        choice($._procedure_start, $._operator_start),
      ),

    _procedure_start: $ =>
      seq(
        any("procedure", "function", "constructor", "destructor"),
        field("name", $._procedure_name),
        optional($._signature),
        // procedure IFoo.Bar = Baz;
        optional(seq("=", field("alias", $.dotted_name))),
      ),

    _operator_start: $ =>
      seq(
        kw("operator"),
        field("name", choice($._procedure_name, $.operator_name, $.qualified_operator)),
        optional($.parameters),
        optional(field("result_name", $.identifier)),
        optional(seq(":", field("result", $._type))),
      ),

    operator_name: _ =>
      choice(
        "+", "-", "*", "/", "=", "<", ">", "<>", "<=", ">=", ":=", "**", "><",
        any("and", "or", "xor", "not", "div", "mod", "shl", "shr", "in"),
      ),

    qualified_operator: $ => seq($._procedure_name, ".", $.operator_name),

    _procedure_name: $ => choice($._name, $.qualified_name, $.generic_name),

    // TFoo<T>.Bar
    qualified_name: $ => seq(field("scope", $._procedure_name), ".", field("name", choice($._name, $.generic_name))),

    generic_name: $ => seq(field("name", $._name), $.type_parameters),

    _signature: $ =>
      choice(seq($.parameters, optional($._result)), $._result),

    _result: $ => seq(":", field("result", $._type)),

    // One with no word that says it is in a file that others include
    _bodyless: $ => choice($._bodyless_heading, seq($._heading, $._no_body)),

    procedure_definition: $ =>
      seq(
        $._heading,
        $._any_body,
      ),

    _any_body: $ => choice($._procedure_body, $.conditional_body),

    _procedure_body: $ =>
      seq(repeat(choice($._definition, $._item_start)), field("body", choice($.block, $.asm_block)), ";"),

    conditional_body: $ =>
      seq(
        alias($._if, $.preproc_directive),
        $._branch,
        repeat(seq(alias($._else, $.preproc_directive), $._branch)),
        alias($._endif, $.preproc_directive),
      ),

    _branch: $ => seq(repeat($._heading_line), $._any_body),

    parameters: $ => seq("(", optional(loose($.parameter)), ")"),

    parameter: $ =>
      seq(
        repeat($.attribute_list),
        optional(seq(any("var", "const", "constref", "out"), repeat($.attribute_list))),
        list1(field("name", $._name)),
        optional(seq(":", field("type", $._type))),
        optional(seq("=", field("value", $._initializer))),
      ),

    // <T: class, constructor; U: IFoo>
    type_parameters: $ => seq("<", list1($.type_parameter, choice(",", ";")), ">"),

    type_parameter: $ =>
      prec.right(
      seq(
        repeat($.attribute_list),
        optional(kw("const")),
        field("name", $._name),
        optional(seq(":", list1($._constraint))),
      )),

    _constraint: $ => choice($._type_name, any("class", "record", "constructor", "interface")),

    // Types

    _type: $ =>
      choice(
        $._type_name,
        $.sized_type,
        $.array_type,
        $.set_type,
        $.file_type,
        $.pointer_type,
        $.enum_type,
        $.range,
        $.class_reference_type,
        $.procedure_type,
        $.packed_type,
      ),

    _type_name: $ => choice($._type_word, $.qualified_type, $.generic_type),

    _type_word: $ => alias($.identifier, $.type_identifier),

    qualified_type: $ =>
      prec.left(
        1,
        seq(field("scope", $._type_name), ".", field("name", choice($._type_word, $.generic_type))),
      ),

    generic_type: $ =>
      prec.dynamic(1, seq(optional(kw("specialize")), field("name", $._type_word), $.type_arguments)),

    type_arguments: $ => seq("<", list($._type), ">"),

    // string[20], AnsiString(CP_UTF8)
    sized_type: $ =>
      seq(field("name", $._type_name), choice(seq("[", $._expression, "]"), seq("(", $._expression, ")"))),

    array_type: $ =>
      prec.right(
        seq(
          kw("array"),
          optional(seq("[", list(choice($._expression, $.range)), "]")),
          kw("of"),
          field("element", choice($._type, $.record_type, kw("const"))),
        ),
      ),

    set_type: $ => seq(kw("set"), kw("of"), field("element", $._type)),

    file_type: $ => prec.right(seq(kw("file"), optional(seq(kw("of"), $._type)))),

    pointer_type: $ => seq("^", $._type),

    packed_type: $ => seq(any("packed", "bitpacked"), choice($.array_type, $.set_type, $.file_type)),

    class_reference_type: $ => seq(kw("class"), kw("of"), $._type_name),

    enum_type: $ => seq("(", list($.enum_value), optional(","), ")"),

    enum_value: $ =>
      seq(
        field("name", $._name),
        optional(seq(choice("=", ":="), field("value", $._expression))),
        optional($._modifier),
      ),

    range: $ => prec.dynamic(1, seq(field("from", $._expression), "..", field("to", $._expression))),

    // type Double
    distinct_type: $ => seq(kw("type"), $._type),

    procedure_type: $ =>
      prec.right(
        seq(
          optional(alias(token(/[rR][eE][fF][eE][rR][eE][nN][cC][eE]\s+[tT][oO]/), "reference to")),
          any("procedure", "function"),
          optional($._signature),
          repeat(choice(seq(kw("of"), kw("object")), seq(kw("is"), kw("nested")))),
        ),
      ),

    // Records, classes and interfaces

    _structure: $ => choice($.record_type, $.class_type, $.interface_type, $.helper_type),

    record_type: $ =>
      prec.right(
        seq(
          optional(any("packed", "bitpacked")),
          kw("record"),
          optional($._members),
          kw("end"),
          optional(seq(kw("align"), $._expression)),
        ),
      ),

    class_type: $ =>
      prec.right(
        seq(
          optional(any("packed", "bitpacked")),
          any("class", "object", "objcclass", "objccategory", "cppclass"),
          // The scanner takes the word as a modifier when what follows is a directive
          optional(choice(any("abstract", "sealed"), $.modifier_name)),
          optional(seq(alias($._external_name, $.modifier_name), optional(seq($.string, optional($._named))))),
          optional($.ancestors),
          optional(seq(optional($._members), kw("end"))),
        ),
      ),

    interface_type: $ =>
      prec.right(
        seq(
          any("interface", "dispinterface", "objcprotocol"),
          optional(seq(alias($._external_name, $.modifier_name), optional(seq($.string, optional($._named))))),
          optional($.ancestors),
          optional(seq(optional($.guid), optional($._members), kw("end"))),
        ),
      ),

    // class helper (TBase) for TFoo
    helper_type: $ =>
      seq(
        any("class", "record", "type", "interface"),
        kw("helper"),
        optional($.ancestors),
        kw("for"),
        field("for", $._type),
        optional($._members),
        kw("end"),
      ),

    ancestors: $ => seq("(", list($._type_name), ")"),

    guid: $ => prec.dynamic(1, seq("[", choice($.string, $.dotted_name), "]")),

    // The last field needs no `;`
    _members: $ =>
      choice(
        seq($._member, repeat(choice($._member, ";")), optional(alias($._last_field, $.field_declaration))),
        alias($._last_field, $.field_declaration),
      ),

    _last_field: $ => seq(repeat($.attribute_list), $._variables),

    _member: $ =>
      choice(
        $.visibility,
        $.field_declaration,
        $.property_declaration,
        alias($._any_heading, $.procedure_declaration),
        $.type_section,
        $.const_section,
        $.var_section,
        $.variant_part,
        $._item_start,
      ),

    visibility: _ => choice(seq(optional(kw("strict")), any("private", "protected")), any("public", "published")),

    field_declaration: $ => seq(repeat($.attribute_list), $._variables, ";", repeat($._modifier_line)),

    property_declaration: $ =>
      seq(
          repeat($.attribute_list),
          optional(kw("class")),
          kw("property"),
          field("name", $._name),
          optional(alias($._index_parameters, $.parameters)),
          optional(seq(":", field("type", $._type))),
          repeat($.accessor),
          repeat($._modifier),
          ";",
          repeat($._modifier_line),
      ),

    _index_parameters: $ => seq("[", loose($.parameter), "]"),

    accessor: $ =>
      prec.right(
        choice(
          seq(any("read", "write", "add", "remove", "stored", "index", "dispid", "default"), $._expression),
          seq(kw("implements"), list1($._type_name)),
          any("nodefault", "readonly", "writeonly"),
        ),
      ),

    // case Kind: Integer of 0: (A: Byte); 1: (B: Word)
    variant_part: $ =>
      prec.right(
        seq(
          kw("case"),
          optional(seq(field("name", $._name), ":")),
          field("type", $._type_name),
          kw("of"),
          loose($.variant),
        ),
      ),

    variant: $ =>
      seq(
        list1(field("label", choice($._expression, $.range))),
        ":",
        "(",
        optional(loose(choice(alias($._variables, $.field_declaration), $.variant_part))),
        ")",
      ),

    // Statements: the `;` is between them

    _statements: $ => choice($._item, seq(optional($._item), repeat1($._next_item))),

    // With a rule of its own the parser can try both when what follows is a `var`; inside of the `repeat` it
    // takes it as the end
    _next_item: $ => seq(";", optional($._item)),

    _item: $ => choice($._statement, $.var_statement, $._item_start),

    _statement: $ =>
      choice(
        $.assignment,
        $.expression_statement,
        $.block,
        $.asm_block,
        $.if_statement,
        $.case_statement,
        $.for_statement,
        $.while_statement,
        $.repeat_statement,
        $.try_statement,
        $.with_statement,
        $.raise_statement,
        $.goto_statement,
        $.labeled_statement,
      ),

    expression_statement: $ => $._expression,

    assignment: $ =>
      seq(field("left", $._expression), choice(":=", "+=", "-=", "*=", "/="), field("right", $._value)),

    // var A, B: Integer := 1
    // After `initialization` it could be a section too
    var_statement: $ =>
      prec.dynamic(
        1,
        prec.right(
          seq(
            any("var", "const"),
            list1(field("name", $._name)),
            optional(seq(":", field("type", $._type))),
            optional(seq(choice(":=", "="), field("value", $._initializer))),
          ),
        ),
      ),

    block: $ => seq(kw("begin"), optional($._statements), kw("end")),

    asm_block: $ =>
      prec.right(
        seq(kw("asm"), optional($.asm_body), kw("end"), optional(seq("[", list($.string), "]"))),
      ),

    // An instruction in each line, or with a `;` after it, for any processor
    asm_body: $ => choice($._asm_line, seq(optional($._asm_line), repeat1(seq(choice($._asm_newline, ";"), optional($._asm_line))))),

    _asm_line: $ => choice($.asm_instruction, seq(repeat1($.asm_label), optional($.asm_instruction))),

    // `@@loop:`, `.L1:`
    asm_label: $ => prec(1, seq(field("name", choice($.identifier, $.asm_name, $._asm_dotted, $._asm_number)), ":")),

    asm_instruction: $ =>
      choice(
        seq($.asm_prefix, optional($._asm_operation)),
        $._asm_operation,
      ),

    asm_prefix: _ => any("lock", "rep", "repe", "repz", "repne", "repnz"),

    _asm_operation: $ => seq(field("name", choice($.identifier, $.asm_name, $._asm_dotted)), repeat($._asm_operand)),

    _asm_operand: $ =>
      choice(
        $.identifier, $.asm_name, $.number, $._asm_number, $.string, alias(token(/"[^"\n]*"/), $.string),
        ...SIGNS.filter(it => it != ";"), "$", "%", "!", "#", "{", "}",
      ),

    asm_name: _ => /@[\w@$?.]+/,

    // `.noframe`, but the `.` of `TFoo.Bar` in an operand
    _asm_dotted: $ => alias(/\.[A-Za-z_][\w.$]*/, $.asm_name),

    _asm_number: $ => alias(token(choice(/[0-9][0-9a-fA-F_]*[hHoO]?/, /\$?0[xX][0-9a-fA-F]+/)), $.number),

    if_statement: $ =>
      prec.right(
        seq(
          kw("if"),
          field("condition", $._expression),
          kw("then"),
          optional(field("consequence", $._statement)),
          optional(seq(kw("else"), optional(field("alternative", $._statement)))),
        ),
      ),

    case_statement: $ =>
      seq(
        kw("case"),
        field("value", $._expression),
        kw("of"),
        optional(loose(choice($.case_arm, $._arm_start))),
        optional($.case_else),
        kw("end"),
      ),

    case_arm: $ =>
      prec.right(
        seq(
          list1(field("label", choice($._expression, $.range))),
          ":",
          optional(field("body", $._statement)),
        ),
      ),

    case_else: $ => seq(any("else", "otherwise"), optional(":"), optional($._statements)),

    for_statement: $ =>
      prec.right(
        seq(
          kw("for"),
          optional(kw("var")),
          field("variable", $._expression),
          optional(seq(":", field("type", $._type))),
          choice(
            seq(":=", field("from", $._expression), any("to", "downto"), field("to", $._expression)),
            seq(kw("in"), field("in", $._expression)),
          ),
          kw("do"),
          optional(field("body", $._statement)),
        ),
      ),

    while_statement: $ =>
      prec.right(
        seq(kw("while"), field("condition", $._expression), kw("do"), optional(field("body", $._statement))),
      ),

    repeat_statement: $ =>
      seq(kw("repeat"), optional($._statements), kw("until"), field("condition", $._expression)),

    with_statement: $ =>
      prec.right(seq(kw("with"), list1($._expression), kw("do"), optional(field("body", $._statement)))),

    try_statement: $ =>
      seq(
        kw("try"),
        optional($._statements),
        optional(choice($.except_clause, $.finally_clause)),
        kw("end"),
      ),

    finally_clause: $ => seq(kw("finally"), optional($._statements)),

    except_clause: $ =>
      seq(kw("except"), optional(choice($._statements, seq(loose($.exception_handler), optional($.except_else))))),

    except_else: $ => seq(kw("else"), optional($._statements)),

    // on E: Exception do
    exception_handler: $ =>
      prec.right(
        seq(
          kw("on"),
          optional(seq(field("name", $._name), ":")),
          field("type", $._type_name),
          kw("do"),
          optional(field("body", $._statement)),
        ),
      ),

    raise_statement: $ =>
      prec.right(seq(kw("raise"), optional(seq($._expression, optional(seq(kw("at"), list1($._expression))))))),

    goto_statement: $ => seq(kw("goto"), field("label", choice($.identifier, $.number))),

    labeled_statement: $ =>
      prec.right(seq(field("label", choice($.identifier, $.number)), ":", optional($._statement))),

    // Expressions

    _value: $ => choice($._expression, $.conditional_expression, $.anonymous_procedure),

    _initializer: $ => choice($._value, $.record_constant, $.array_constant),

    record_constant: $ => seq("(", optional(loose($.field_constant)), ")"),

    field_constant: $ => seq(field("name", $._name), ":", field("value", $._initializer)),

    array_constant: $ => prec.dynamic(-1, seq("(", list1($._initializer), optional(","), ")")),

    _expression: $ =>
      choice(
        $._name,
        $.string,
        $.number,
        $.boolean,
        $.nil,
        $.binary_expression,
        $.unary_expression,
        $.call_expression,
        $.member_expression,
        $.index_expression,
        $.dereference,
        $.parenthesized_expression,
        $.set,
        $.inherited,
        $.generic_expression,
        alias($._included_value, $.preproc_directive),
      ),

    parenthesized_expression: $ => seq("(", $._value, ")"),

    // `inherited`, `inherited Create`
    inherited: $ => prec.right(PREC.postfix + 1, seq(kw("inherited"), optional(field("name", $._name)))),

    member_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(field("object", $._expression), ".", field("member", choice($._name, alias(kw("class"), $.identifier)))),
      ),

    index_expression: $ =>
      prec.left(PREC.postfix, seq(field("object", $._expression), "[", list1(choice($._expression, $.range)), "]")),

    call_expression: $ => prec.left(PREC.postfix, seq(field("function", $._expression), $.arguments)),

    dereference: $ => prec.left(PREC.postfix, seq($._expression, "^")),

    // TList<Integer>.Create
    generic_expression: $ =>
      prec.dynamic(
        1,
        seq(optional(kw("specialize")), field("name", choice($._name, $.member_expression)), $.type_arguments),
      ),

    arguments: $ => seq("(", list($._argument), optional(","), ")"),

    _argument: $ => choice($._initializer, $.formatted, $.named_argument),

    // WriteLn(X:8:2)
    formatted: $ => seq($._expression, repeat1(seq(":", $._expression))),

    named_argument: $ => seq(field("name", $._name), ":=", field("value", $._value)),

    unary_expression: $ =>
      prec.right(
        PREC.unary,
        seq(field("operator", choice("+", "-", "@", kw("not"))), field("operand", $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.compare, choice("=", "<>", "<", ">", "<=", ">=", "><", kw("in"), kw("is"), seq(kw("not"), kw("in")), seq(kw("is"), kw("not")))],
          [PREC.add, choice("+", "-", any("or", "xor"))],
          [PREC.multiply, choice("*", "/", "**", "<<", alias($._shift_right, ">>"), any("div", "mod", "and", "shl", "shr", "as"))],
        ].map(([level, operator]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", operator), field("right", $._expression)),
          ),
        ),
      ),

    // if A then B else C, where a value goes
    conditional_expression: $ =>
      prec.right(
        PREC.conditional,
        seq(
          kw("if"),
          field("condition", $._expression),
          kw("then"),
          field("consequence", $._value),
          kw("else"),
          field("alternative", $._value),
        ),
      ),

    set: $ => seq("[", list(choice($._expression, $.range)), optional(","), "]"),

    // procedure (A: Integer) begin … end, where a value goes
    anonymous_procedure: $ =>
      seq(
        any("procedure", "function"),
        optional($._signature),
        repeat($._modifier_line),
        repeat($._definition),
        field("body", choice($.block, $.asm_block)),
      ),

    // Words

    _name: $ => $.identifier,

    boolean: _ => any("true", "false"),

    nil: _ => kw("nil"),

    identifier: _ => /&?[A-Za-z_\u0080-\ufefe\u{10000}-\u{10ffff}][A-Za-z0-9_\u0080-\ufefe\u{10000}-\u{10ffff}]*/u,

    number: _ =>
      token(
        choice(
          /[0-9][0-9_]*(\.[0-9][0-9_]*)?([eE][+-]?[0-9]+)?/,
          /\$[0-9a-fA-F_]+/,
          /%[01_]+/,
          /&[0-7]+/,
        ),
      ),

    // 'It''s'#13#10'b'
    string: $ => prec.right(repeat1(choice($._quoted, $._multiline, $.character))),

    _quoted: $ => seq("'", repeat(choice($._string_content, $.escape_sequence)), token.immediate("'")),

    escape_sequence: _ => token.immediate(prec(2, "''")),

    // Three quotes and nothing else in their line
    _multiline: _ => token(prec(3, /'''[ \t]*\r?\n([^']|'[^']|''[^'])*'''/)),

    character: _ => choice(token(/#(\$[0-9a-fA-F]+|%[01]+|&[0-7]+|[0-9]+)/), token(prec(-1, /\^[A-Za-z]/))),

    comment: _ => token(choice(/\/\/[^\n]*/, /\{([^$}][^}]*)?\}/, /\(\*([^*$]|\*+[^*)])([^*]|\*+[^*)])*\*+\)/, /\(\*\*+\)/)),

    // {$mode objfpc}
    preproc_directive: $ => $._directive,

    // {$else} … {$endif}, when only the first branch can be read
    preproc_rest: $ => seq($._rest_start, repeat($._rest_token), alias($._rest_end, $.preproc_directive)),

    _rest_token: $ =>
      choice($.identifier, $.number, $.string, $.boolean, $.nil, ...KEYWORDS.filter(it => it != "nil").map(kw), ...SIGNS),
  },
});
