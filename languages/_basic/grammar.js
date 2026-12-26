// What the BASICs of Microsoft and FreeBASIC share.
//
// https://robhagemans.github.io/pcbasic/doc/2.0/#reference
// https://www.freebasic.net/wiki/DocToc

const insensitive = word => word.replace(/[a-z]/g, c => `[${c}${c.toUpperCase()}]`);

// A keyword, in capitals or not
const ci = word => alias(token(new RegExp(insensitive(word))), word);

// The `to` of `1TO8`. A keyword is a whole word, and what has a string that is no word is no keyword
const squeezed = word => alias(token(prec(1, choice(new RegExp(insensitive(word)), "\u0001"))), word);

const any = (...words) => choice(...words.map(ci));

const list = (rule, separator = ",") => optional(list1(rule, separator));

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));

const POSTFIX = 20;
const PREFIX = 19;
const POWER = 18;
const SIGN = 17;
const NOT = 7;

const BINARY = [
  [16, ["*", "/"]],
  [15, ["\\"]],
  [14, [ci("mod")]],
  [13, [ci("shl"), ci("shr")]],
  [12, ["+", "-"]],
  [11, ["&"]],
  [10, [ci("is")]],
  [8, ["=", alias(token(choice(/<[ \t]*>/, "><")), "<>"), "<", ">", alias(/<[ \t]*=/, "<="), alias(/>[ \t]*=/, ">=")]],
  [6, [ci("and")]],
  [5, [ci("or")]],
  [4, [ci("eqv")]],
  [3, [ci("imp")]],
  [2, [ci("xor")]],
  [1, [ci("andalso"), ci("orelse")]],
];

const basic_externals = $ => [
  $._end_of_line,
  $._blank_line,
  $._colon,
  $._label_name,
  $._access_name,
  $._macro_body,
  $._end_of_directive,
  $._recovery,
];

const basic_extras = $ => [/[ \t\f\r\ufeff\u001a]/, $.line_continuation, $.comment];

const basic_inline = $ => [$._callee, $._field_name, $._postfix, $._target];

// `end if` is one token: at an `end` alone the block goes on
const end_of = word => alias(token(new RegExp(`${insensitive("end")}[ \\t]+${insensitive(word)}`)), `end ${word}`);

// What a dialect adds:
//
// - `suffix`: what can end a name, besides `$` and `%`
// - `procedures`: what is written as a `sub`
// - `records`: what is written as a `type`
// - `assignments`: the signs that assign, besides `=`
// - `data`: what is in a `data`
// - `tops`: what is only out of any block
// - `statements`, `blocks`, `ends`, `postfixes`, `expressions`, `arguments`, `members`: the names of its own rules
const basic = ({
  suffix,
  procedures = ["sub", "function"],
  records = ["type"],
  assignments = [],
  relations = [],
  data,
  tops = [],
  numbered = true,
  statements = [],
  blocks = [],
  postfixes = [],
  expressions = [],
  arguments: own_arguments = [],
  members = [],
  modifiers = ["private", "public", "static"],
  attributes = ["cdecl", "static"],
  ends = [],
  declarations = ["common", "const", "dim", "redim", "shared", "static"],
  continuation = /_[ \t]*('[^\r\n]*)?\r?\n/,
}) => {
  const rules = ($, names) => names.map(name => $[name]);

  const signature = ($, kind) => {
    if (kind === "operator") return seq(ci(kind), field("name", $.operator_name), $._interface);

    const named = seq(field("name", choice($._name, $.qualified_name)), optional($._interface));

    // `declare constructor()`, inside of its type
    if (kind === "constructor" || kind === "destructor")
      return seq(ci(kind), choice(named, seq(repeat($.attribute), optional($._parameters))));

    return seq(ci(kind), named);
  };

  const closings = ["def", "if", "select", ...procedures, ...records, ...ends];

  return {
    program: $ => repeat(choice($._item, seq($._tail, $._end), ...rules($, tops))),

    // Lines

    line_continuation: _ => continuation,

    _end: $ => choice($._end_of_line, $._colon),

    _item: $ => choice($._blank_line, $._colon, ...(numbered ? [$.numbered_line] : []), $.label, seq($._statement, $._end)),

    block: $ => repeat1($._item),

    label: $ => seq(field("name", alias($._label_name, $.identifier)), $._colon),

    // 10 FOR I = 1 TO 3: PRINT I: NEXT
    //
    // What is after a number goes line by line, since there a loop can start and end anywhere
    numbered_line: $ => seq(field("number", $.line_number), repeat($._colon), optional($._line), $._end_of_line),

    line_number: _ => /\d+/,

    _line: $ =>
      prec.right(seq($._line_statement, repeat(seq(repeat1($._colon), $._line_statement)), repeat($._colon))),

    _line_statement: $ => choice($._simple_statement, $._head, $._tail),

    _head: $ =>
      choice(
        $.do_clause,
        $.for_clause,
        $.if_clause,
        $.select_clause,
        $.type_clause,
        $.while_clause,
        alias($._procedure_head, $.procedure_clause),
      ),

    _tail: $ =>
      choice(
        $.case_clause,
        $.else_clause,
        $.elseif_clause,
        $.loop_clause,
        $.next_clause,
        $.wend_clause,
        $.end_clause,
      ),

    end_clause: _ => choice(ci("endif"), ...closings.map(end_of)),

    _end_if: _ => choice(ci("endif"), end_of("if")),

    _statement: $ =>
      choice(
        $._simple_statement,
        $.do_statement,
        $.for_statement,
        $.if_statement,
        $.procedure,
        $.select_statement,
        $.type_definition,
        $.while_statement,
        ...rules($, blocks),
      ),

    _simple_statement: $ =>
      choice(
        $.assignment,
        $.call_statement,
        alias($._remark, $.comment),
        $.data_statement,
        $.declaration,
        $.define_function,
        $.end_statement,
        $.event_statement,
        $.exit_statement,
        $.goto_statement,
        $.inline_if,
        $.metacommand,
        $.on_statement,
        $.open_statement,
        $.option_statement,
        $.print_statement,
        $.procedure_declaration,
        $.resume_statement,
        $.return_statement,
        ...rules($, statements),
      ),

    comment: _ => /'[^\r\n]*/,

    // REM a
    _remark: _ => seq(ci("rem"), optional(token.immediate(/[^\w\r\n][^\r\n]*/))),

    // Of QB64: $CONSOLE:ONLY
    metacommand: _ => /\$[a-zA-Z]\w*(:[^\r\n]*)?/,

    // Procedures

    procedure: $ =>
      choice(
        ...procedures.map(kind =>
          seq(
            repeat($.modifier),
            signature($, kind),
            $._end,
            field("body", optional($.block)),
            alias(end_of(kind), $.end_clause),
          ),
        ),
      ),

    _procedure_head: $ => seq(repeat($.modifier), choice(...procedures.map(kind => signature($, kind)))),

    procedure_declaration: $ =>
      seq(ci("declare"), repeat($.modifier), choice(...procedures.map(kind => signature($, kind)))),

    modifier: _ => any(...modifiers),

    // point.move
    qualified_name: $ =>
      seq($.identifier, repeat(seq(token.immediate("."), $.identifier)), token.immediate("."), field("name", $.identifier)),

    // cdecl alias "a" (byval a as integer) as integer static
    _interface: $ =>
      choice(
        seq(repeat1($._attribute), optional($._parameters), optional($._result)),
        seq($._parameters, optional($._result)),
        $._result,
      ),

    _parameters: $ => seq(field("parameters", $.parameters), repeat($._attribute)),

    _result: $ => seq(optional(ci("byref")), $._as_type, repeat($._attribute)),

    attribute: $ => choice(any(...attributes), seq(any("alias", "lib"), $._expression)),

    // It can be a macro
    _attribute: $ => choice($.attribute, alias($.identifier, $.attribute)),

    parameters: $ => seq("(", list(choice($.parameter, "...")), ")"),

    parameter: $ =>
      seq(
        repeat(any("byref", "byval", "seg")),
        choice(
          seq(
            // It can be a macro: `PASSED a as integer`
            optional(alias($.identifier, $.modifier)),
            field("name", $._name),
            optional($.arguments),
            optional($._as_type),
          ),
          $._as_type,
        ),
        optional(seq("=", field("value", $._expression))),
      ),

    _as_type: $ => prec.right(seq(ci("as"), field("type", $.type), optional(seq(ci("alias"), $.string)))),

    // const zstring ptr, string * 10
    type: $ =>
      prec.right(
        choice(
          seq($._plain_type, optional(seq("*", $._length))),
          ...(procedures.includes("operator") ? [$.procedure_type] : []),
        ),
      ),

    _plain_type: $ =>
      prec.right(
        seq(repeat(any("const", "signed", "unsigned")), optional("."), $._type_name, repeat(any("const", "pointer", "ptr"))),
      ),

    _length: $ =>
      prec.left(seq($._length_term, repeat(seq(choice("*", "+", "-"), $._length_term)))),

    _length_term: $ => choice($._name, $.call_expression, $.number, $.parenthesized),

    _type_name: $ =>
      choice(
        alias($.identifier, $.type_identifier),
        $.qualified_type,
        ...(procedures.includes("operator") ? [$.typeof_type, $.sized_type] : []),
      ),

    qualified_type: $ =>
      seq(
        alias($.identifier, $.type_identifier),
        repeat1(seq(token.immediate("."), alias($.identifier, $.type_identifier))),
      ),

    // Records

    type_clause: $ => choice(...records.map(word => seq(ci(word), optional($._type_header)))),

    _type_header: $ => field("name", $._name),

    type_definition: $ =>
      choice(
        ...records.map(word =>
          seq(
            ci(word),
            optional($._type_header),
            $._end,
            field("body", optional($.type_body)),
            alias(end_of(word), $.end_clause),
          ),
        ),
      ),

    type_body: $ =>
      repeat1(
        choice(
          $._blank_line,
          $._colon,
          seq(choice($.field_declaration, alias($._remark, $.comment), ...rules($, members)), $._end),
        ),
      ),

    // a as integer, as integer b, c
    field_declaration: $ =>
      choice(
        list1(seq($._field_name, $._as_type, optional($._value))),
        seq($._as_type, list1(seq($._field_name, optional($._value)))),
      ),

    _field_name: $ =>
      seq(
        field("name", choice($._name, ...records.map(word => alias(token(new RegExp(insensitive(word))), $.identifier)))),
        optional($.arguments),
        optional(seq(":", field("bits", $._expression))),
      ),

    _value: $ => seq(choice("=", "=>"), field("value", $._expression)),

    // Variables

    // dim shared as integer a(1 to 3), b
    declaration: $ =>
      seq(
        any(...declarations),
        repeat(any("byref", "import", "preserve", "shared")),
        optional(seq("/", $.identifier, "/")),
        optional($._as_type),
        list1($.declarator),
      ),

    declarator: $ =>
      seq(
        field("name", $._postfix),
        optional(seq(ci("alias"), $._expression)),
        optional($._as_type),
        optional($._value),
      ),

    // def fna(x) = x * 2, def seg = 0
    define_function: $ => seq(ci("def"), $._postfix, optional(seq("=", field("value", $._expression)))),

    data_statement: $ => seq(ci("data"), list(optional(data($)))),

    // Blocks

    if_statement: $ =>
      seq(
        $.if_clause,
        // if a then : end if
        numbered ? $._end_of_line : $._end,
        field("consequence", optional($.block)),
        repeat($.elseif_branch),
        optional($.else_branch),
        alias($._end_if, $.end_clause),
      ),

    if_clause: $ => prec(-1, seq(ci("if"), field("condition", $._expression), ci("then"))),

    elseif_branch: $ => seq($.elseif_clause, field("consequence", optional($.block))),

    elseif_clause: $ => seq(ci("elseif"), field("condition", $._expression), optional(ci("then"))),

    else_branch: $ => seq($.else_clause, field("consequence", optional($.block))),

    else_clause: _ => prec(-1, ci("else")),

    // if a then b: c else 100
    inline_if: $ =>
      prec.right(
        seq(
          ci("if"),
          field("condition", $._expression),
          choice(seq(ci("then"), $._branch), $.goto_statement),
          optional(seq(ci("else"), $._branch)),
        ),
      ),

    _branch: $ => prec.right(choice($.line_number, $._line)),

    for_statement: $ => seq($.for_clause, $._end, field("body", optional($.block)), $.next_clause),

    for_clause: $ =>
      seq(
        ci("for"),
        field("variable", $._postfix),
        optional($._as_type),
        "=",
        field("from", $._expression),
        $._to,
        field("to", $._expression),
        optional(seq(squeezed("step"), field("step", $._expression))),
      ),

    next_clause: $ => seq(ci("next"), list($._postfix)),

    while_statement: $ => seq($.while_clause, $._end, field("body", optional($.block)), $.wend_clause),

    while_clause: $ => seq(ci("while"), field("condition", $._expression)),

    wend_clause: _ => ci("wend"),

    do_statement: $ => seq($.do_clause, $._end, field("body", optional($.block)), $.loop_clause),

    do_clause: $ => seq(ci("do"), optional($._until)),

    loop_clause: $ => seq(ci("loop"), optional($._until)),

    _until: $ => seq(any("until", "while"), field("condition", $._expression)),

    select_statement: $ =>
      seq(
        $.select_clause,
        $._end,
        repeat(choice($._blank_line, $._colon)),
        repeat($.case_branch),
        alias(end_of("select"), $.end_clause),
      ),

    select_clause: $ =>
      seq(ci("select"), ci("case"), optional(seq(ci("as"), ci("const"))), field("value", $._expression)),

    case_branch: $ => seq($.case_clause, field("body", optional($.block))),

    case_clause: $ => seq(ci("case"), choice(ci("else"), list1($._case))),

    // case 1, 2 to 5, is > 10
    _case: $ => choice($._expression, $.range, $.comparison),

    range: $ => seq($._expression, $._to, choice($._expression, "...")),

    _to: _ => squeezed("to"),

    comparison: $ =>
      seq(ci("is"), field("operator", choice(...BINARY.find(([level]) => level === 8)[1])), $._expression),

    // Statements

    assignment: $ =>
      prec(
        1,
        seq(
          optional(any("let", "lset", "rset")),
          field("left", $._target),
          field("operator", choice("=", ...assignments)),
          field("right", $._expression),
        ),
      ),

    _target: $ =>
      choice($._postfix, alias($._dereferenced, $.unary_expression), ...procedures.filter(kind => kind !== "sub").map(ci)),

    _dereferenced: $ =>
      prec(1, seq(field("operator", "*"), choice($._postfix, alias($._dereferenced, $.unary_expression)))),

    // a(1), a 1, 2, locate , 5, call a(1)
    call_statement: $ =>
      prec(
        1,
        choice(
          $._postfix,
          seq(field("function", $._callee), alias($._arguments, $.arguments)),
          $._callee_of_file,
          seq(ci("call"), $._postfix),
        ),
      ),

    _callee: $ => choice($._name, $.member_expression, ...(postfixes.includes("pointer_expression") ? [$.pointer_expression] : [])),

    // `close#1`: that `#` is no suffix
    _callee_of_file: $ =>
      seq(
        field(
          "function",
          choice(
            ...["close", "field", "get", "line", "lock", "put", "seek", "unlock"].map(word =>
              alias(token(new RegExp(insensitive(word))), $.identifier),
            ),
          ),
        ),
        optional(alias($._arguments, $.arguments)),
      ),

    // key on, key(1) stop
    event_statement: $ => seq(choice($._name, $.call_expression), any("off", "on", "stop")),

    print_statement: $ =>
      seq(
        choice("?", any("input", "lprint", "print", "write"), alias(/[lL][iI][nN][eE][ \t]+[iI][nN][pP][uU][tT]/, "line input")),
        repeat(choice($._expression, ",", ";", ci("using"))),
      ),

    end_statement: $ => seq(ci("end"), optional($._expression)),

    exit_statement: _ =>
      seq(
        any("continue", "exit"),
        list1(any("def", "do", "for", "if", "select", "while", ...procedures)),
      ),

    goto_statement: $ => seq($._goto, $._label),

    _goto: _ => choice(any("gosub", "goto"), alias(/[gG][oO][ \t]+[tT][oO]/, "goto"), alias(/[gG][oO][ \t]+[sS][uU][bB]/, "gosub")),

    _label: $ => field("label", choice($.line_number, $.identifier)),

    return_statement: $ => seq(ci("return"), optional($._expression)),

    resume_statement: $ => seq(ci("resume"), optional(choice(ci("next"), $._label))),

    // on error goto 0, on x gosub 100, 200
    on_statement: $ =>
      seq(
        ci("on"),
        optional(ci("local")),
        $._expression,
        choice(seq($._goto, list1($._label)), $.resume_statement),
      ),

    // open "a" for input as #1, open "i", #1, "a"
    open_statement: $ => seq(ci("open"), choice($._open, seq($._expression, repeat1(seq(",", optional($._expression)))))),

    _open: $ =>
      seq(
        optional(any("com", "lpt", "pipe")),
        $._expression,
        optional(seq(optional(","), ci("for"), any("append", "binary", "input", "output", "random"))),
        repeat(
          seq(
            optional(","),
            choice(any("access", "lock", "read", "shared", "write"), seq(ci("encoding"), $._expression)),
          ),
        ),
        optional(","),
        ci("as"),
        $._expression,
        optional(seq(ci("len"), "=", $._expression)),
      ),

    option_statement: $ => seq(ci("option"), $.identifier, optional($._expression)),

    // Expressions

    _arguments: $ =>
      choice(
        seq($._argument, repeat(seq(",", optional($._argument)))),
        repeat1(seq(",", optional($._argument))),
      ),

    _argument: $ =>
      choice(
        $._expression,
        $.range,
        $.binding,
        "...",
        // put (0, 0), a, xor
        any("and", "or", "xor"),
        // view print 1 to 24
        prec.right(seq(ci("print"), optional($.range))),
        ...rules($, own_arguments),
      ),

    // field #1, 20 as a$
    binding: $ => seq($._expression, ci("as"), $._expression),

    arguments: $ => prec(POSTFIX, seq("(", optional($._arguments), ")")),

    // (x, y)
    parenthesized: $ => seq("(", $._arguments, ")"),

    _expression: $ =>
      choice(
        $._postfix,
        $.binary_expression,
        $.file_number,
        $.number,
        $.relative,
        $.string,
        $.unary_expression,
        ...rules($, expressions),
      ),

    _postfix: $ =>
      choice($._name, $.call_expression, $.index_expression, $.member_expression, $.parenthesized, ...rules($, postfixes)),

    _name: $ => seq($.identifier, optional($.suffix)),

    suffix: _ => token.immediate(prec(1, suffix)),

    call_expression: $ => prec(POSTFIX, seq(field("function", $._postfix), field("arguments", $.arguments))),

    index_expression: $ =>
      prec(POSTFIX, seq(field("object", $._postfix), "[", field("index", $._arguments), "]")),

    member_expression: $ =>
      prec(
        POSTFIX,
        seq(
          field("object", $._postfix),
          token.immediate("."),
          field("member", seq(alias($.identifier, $.member_identifier), optional($.suffix))),
        ),
      ),

    unary_expression: $ =>
      choice(
        prec(SIGN, seq(field("operator", choice("+", "-")), field("operand", $._expression))),
        prec(NOT, seq(field("operator", ci("not")), field("operand", $._expression))),
        ...(postfixes.includes("pointer_expression")
          ? [prec(PREFIX, seq(field("operator", choice("*", "@")), field("operand", $._expression)))]
          : []),
      ),

    binary_expression: $ =>
      choice(
        prec.right(POWER, seq(field("left", $._expression), field("operator", "^"), field("right", $._expression))),
        ...[...BINARY, [8, relations]].filter(([, operators]) => operators.length).map(([level, operators]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", choice(...operators)), field("right", $._expression)),
          ),
        ),
      ),

    // #1
    file_number: $ => prec(PREFIX, seq("#", $._expression)),

    // line step (1, 2)-step (3, 4)
    relative: $ => prec(PREFIX, seq(ci("step"), $.parenthesized)),
  };
};
