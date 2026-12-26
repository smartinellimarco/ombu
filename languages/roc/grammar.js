// Roc is two languages: the one of the first compiler, with its blocks by indentation, `when`, `\a ->` and
// `f a`, and the one of now, with braces, `match`, `|a|` and `f(a)`. The grammar of `git` is of the second:
// https://www.roc-lang.org/tutorial

const list = (rule) => seq(rule, repeat(seq(",", rule)), optional(","));

const SUFFIXED = /[0-9][0-9_]*(\.[0-9][0-9_]*)?([iu](8|16|32|64|128)|f32|f64|dec|nat)/;

// Each of the two languages uses the word of the other as a name
const named = ($, rule) => choice(rule, $._word_of_the_other);

module.exports = grammar(upstream, {
  name: "roc",

  externals: $ => [
    $._newline,
    $._indent,
    $._dedent,
    $._apply,
    $._apply_type,
    $._constraint,
    $._header_end,
    $._else_if_start,
    $._record_function_param_comma,
    $._tight_binary_minus,
    $._recovering,
  ],

  extras: $ => [/[\s\ufeff\u2060\u200b]/, $.line_comment, $.doc_comment],

  conflicts: ($, original) => original.concat([
    [$.spread_pattern, $.long_identifier],
    [$._tuple_body, $.line],
    [$.function_type, $.static_dispatch],
    [$.record_field_expr, $.long_identifier],
    [$.disjunct_pattern, $._pattern_args],
    [$.record_field_expr, $.record_field_pattern, $.long_identifier],
    [$.import_ident],
  ]),

  rules: {
    _header: ($, original) => choice(original, $.interface_header, $.old_app_header, $.old_package_header),

    interface_header: $ => seq("interface", $.import_ident, "exposes", $.module_exposes, optional($.imports)),

    // app "hello" packages { pf: "main.roc" } imports [pf.Stdout] provides [main] to pf
    old_app_header: $ =>
      seq("app", alias($.string, $.name), optional(seq("packages", $.packages_list)), optional($.imports), $.provides),

    // package "hello" exposes [Greeting] packages {}
    old_package_header: $ =>
      seq("package", alias($.string, $.name), "exposes", $.module_exposes, "packages", $.packages_list),

    imports: $ => seq("imports", "[", optional(list(seq($.import_ident, optional(seq(".", $.imported_names))))), "]"),

    imported_names: $ => seq("{", list($.ident), "}"),

    _module_elem: ($, original) => {
      original.members[original.members.findIndex((it) => it.name === "expr_body")] = alias($.line, $.expr_body);
      return choice(original, $.constraint_def);
    },

    line: $ => $._expr_inner,

    parenthesized_expr: $ => seq("(", field("expression", alias($.line, $.expr_body)), optional(","), ")"),

    // A body in the lines below is a block, and one in the same line an expression.
    expr_body: $ => $._body,

    expr_body_terminal: $ => $._body,

    _body: $ => choice($._expr_inner, $._block),

    _block: $ => seq($._indent, repeat1($._block_element), $._dedent),

    _block_element: $ =>
      choice(
        $.value_declaration,
        $.var_declaration,
        $.alias_type_def,
        $.nominal_type_def,
        $.opaque_type_def,
        $.expect,
        $.import_expr,
        $._expr_inner,
      ),

    body_expression: $ => seq("{", repeat1($._block_element), "}"),

    // x <- f a
    _module_value_declaration: ($, original) => {
      original.members[1] = choice("=", "<-");
      return original;
    },

    _atom_expr: ($, original) => choice(original, $.apply_expr),

    apply_expr: $ => prec.left(5, seq(field("caller", $._postfix_expr), repeat1(seq($._apply, field("args", $._postfix_expr))))),

    _primary_expr: ($, original) => choice(original, $.when_expr, $.accessor_function),

    _word_of_the_other: $ => choice(alias("match", $.identifier), alias("when", $.identifier)),

    // List.map a .name
    accessor_function: $ => seq(".", alias(token.immediate(/[\p{Ll}][\p{XID_Continue}]*!?/), $.identifier)),

    // (-1, a)
    tuple_expr: ($, original) =>
      choice(
        original,
        seq(
          "(",
          field("expr", alias($._parenthesized_negative_value, $.prefixed_expression)),
          ",",
          list(field("expr", $._expr_inner)),
          ")",
        ),
      ),

    anon_fun_expr: ($, original) =>
      choice(
        original,
        prec.left(seq("||", field("body", $.expr_body))),
        prec.right(seq("\\", field("args", $.argument_patterns), $.arrow, field("body", $.expr_body))),
      ),

    // The end of a header is never there: it tells `if a b` from `if f a then b`.
    if_expr: ($, original) => {
      original.content.members[1] = seq(original.content.members[1], optional($._header_end));
      return original;
    },

    else_if: ($, original) => {
      original.content.members[1] = seq(original.content.members[1], optional($._header_end));
      return original;
    },

    _match_start: ($, original) => seq(original, optional($._header_end)),

    for_expr: ($, original) => {
      original.members[0] = choice("for", alias(token(prec(102, "for!")), "for!"));
      original.members[3] = seq(original.members[3], optional($._header_end));
      return original;
    },

    while_expr: ($, original) => {
      original.members[1] = seq(original.members[1], optional($._header_end));
      return original;
    },

    then: ($, original) => choice(original, seq("then", field("then", $._body))),

    else: $ => seq("else", $._body),

    when_expr: $ =>
      seq(
        "when",
        $._expr_inner,
        optional($._header_end),
        "is",
        $._indent,
        repeat1(field("branch", alias($.when_branch, $.match_branch))),
        $._dedent,
      ),

    when_branch: $ =>
      seq(
        field("pattern", $._pattern),
        optional(seq("if", alias($._guard, $.if))),
        $.arrow,
        field("expr", $.expr_body),
      ),

    // An arrow ends it, so it can't have one.
    _guard: $ => choice($._atom_expr, alias($._guard_operation, $.bin_op_expr)),

    _guard_operation: $ => prec.right(1, seq($._atom_expr, repeat1(seq(alias($._guard_operator, $.operator), $._atom_expr)))),

    _guard_operator: _ => choice("and", "or", "&&", "||", "+", "*", "-", "//", "/", "<=", "<", ">=", ">", "%", "==", "!=", "|>"),

    // Ok a
    tag_pattern: $ =>
      prec.left(
        seq(
          $.tag,
          optional(
            choice(
              seq(token.immediate("("), optional(field("args", $._tag_arguments)), ")"),
              repeat1(seq($._apply, field("args", $._pattern_argument))),
            ),
          ),
        ),
      ),

    _tag_arguments: $ => list($._pattern),

    _pattern_argument: $ =>
      choice(
        alias("_", $.wildcard_pattern),
        alias($.const, $.const_pattern),
        $.identifier_pattern,
        $.list_pattern,
        $.record_pattern,
        $.tuple_pattern,
        $.paren_pattern,
        alias($.tag, $.tag_pattern),
      ),

    // List a
    _apply_type_args: ($, original) =>
      choice(original, prec.right(repeat1(seq($._apply_type, field("type_args", $._type_argument))))),

    _type_argument: $ =>
      choice(
        $.parenthesized_type,
        $.record_type,
        $.concrete_type,
        $.tags_type,
        $.bound_variable,
        $.inferred,
        "*",
        $.tuple_type,
      ),

    // where [a.Json.Parseable(b)], where [a.b : C]
    static_dispatch: $ =>
      choice(seq($.static_dispatch_target, ":", $._non_atomic_type), seq($.bound_variable, ".", $.apply_type)),

    // a.Showable : where [a.to_str : a -> Str]
    constraint_def: $ =>
      seq(
        $._constraint,
        alias($._lower_identifier, $.bound_variable),
        ".",
        $.apply_type,
        ":",
        alias("where", $.where),
        $.static_dispatch_list,
      ),

    // [A]b, { a : B }*
    tags_type: ($, original) => seq(original, optional($._extension)),

    record_type: ($, original) => seq(original, optional($._extension)),

    _extension: $ =>
      choice(token.immediate("*"), alias(token.immediate(/_*[\p{Ll}][\p{XID_Continue}]*/), $.bound_variable)),

    // when : A, B -> C
    annotation_pre_colon: ($, original) => seq(optional("var"), named($, original)),

    _assignment_pattern: ($, original) =>
      choice(original, alias($._word_of_the_other, $.identifier_pattern)),

    ident: ($, original) => named($, original),

    // package [A.B] {}
    provides_list: $ => seq("[", optional(list(choice($.identifier, $._module_path))), "]"),

    _module_path: $ => seq($.module, repeat(seq(token.immediate("."), $.module))),

    // |{ a } as b|
    _pattern_args: $ => list(choice($._atomic_pattern, $.as_pattern)),

    // for (var $a) in b
    paren_pattern: $ => seq("(", choice($._pattern, $.mutable_pattern), ")"),

    // { a } = b, { a ?? "" }
    record_field_pattern: $ =>
      choice(
        prec.right(3, $.field_name),
        seq($.field_name, ":", choice($._atomic_pattern, $.as_pattern)),
        seq($.field_name, alias(choice("??", "?"), $.default_value), $._expr_inner),
      ),

    // { a, b }, and `{ a }` is a block. The targets of a platform have files for names
    record_field_expr: $ =>
      choice(
        prec.dynamic(-1, prec.right(3, $.field_name)),
        prec.right(seq(choice($.field_name, $.string), ":", choice($.expr_body, alias("_", $.unset_record_field)))),
      ),

    spread_pattern: $ => prec.right(3, seq("..", optional(choice(seq("as", $.identifier), $.identifier)))),

    // requires { a : B, C -> D, e : F }
    typed_ident: ($, original) =>
      choice(original, seq($.identifier, ":", alias($.record_function_type, $.function_type))),

    // a, () -> b
    function_type: $ =>
      seq(
        choice(
          $._unit_type,
          seq(
            field("param", $._atomic_type),
            repeat(seq(",", field("param", choice($._atomic_type, alias($._unit_type, $.tuple_type))))),
          ),
        ),
        $._function_type_result,
      ),

    record_function_type: ($, original) => {
      const [params, result] = original.members;

      return seq(choice($._unit_type, params.members[1]), result);
    },

    // a -> ()
    _function_type_result: ($, original) =>
      choice(original, seq(choice($.arrow, $.fat_arrow), alias($._unit_type, $.tuple_type))),

    _unit_type: _ => seq("(", ")"),

    // { a ?? Str }, { a? : Str }
    record_field_type: ($, original) =>
      choice(
        original,
        seq($._record_type_field_name, alias(choice("??", "?"), $.default_value), $._type_annotation),
        seq($._record_type_field_name, alias(token.immediate("?"), $.optional_field), ":", $._type_annotation),
      ),

    import_path: $ =>
      seq(
        choice(
          seq(
            field("root", choice("/", "./", token(/(\.\.\/)+/))),
            repeat(seq($._import_folder, token.immediate("/"))),
            $._import_folder,
          ),
          seq($._import_folder, repeat1(seq(token.immediate("/"), $._import_folder))),
        ),
        repeat(seq(token.immediate("."), $.module)),
      ),

    _import_folder: $ => choice($.identifier, $.module),

    platform_ref: ($, original) => choice(original, seq($.identifier, ":", "platform", $.identifier)),

    // Token := U64 implements [Eq, Encoding { encode: toBytes }]
    nominal_type_def: ($, original) => seq(original, optional($.implements_clause)),

    implements_clause: $ => seq("implements", $.implements_list),

    implements_list: $ => seq("[", optional(list(seq($.concrete_type, optional($.record_expr)))), "]"),

    // a -> b where a implements Eq & Hash
    where_implements: ($, original) =>
      choice(
        original,
        prec.right(
          seq(
            field("type", choice($._atomic_type, $.function_type)),
            alias("where", $.where),
            $.ability,
            repeat(seq(",", $.ability)),
          ),
        ),
      ),

    ability: $ => seq($.bound_variable, "implements", $.concrete_type, repeat(seq("&", $.concrete_type))),

    // { a & b: 1 }, { a <- b: 1 }
    _record_expr_fields: ($, original) => seq(optional(seq($._variable_expr, choice("&", "<-"))), original),

    // @Token
    _upper_identifier: _ => /@?[\p{Lu}][\p{XID_Continue}]*/,

    // 1.5dec, and 5u8 of the first language
    number_with_suffix: ($, original) => choice(original, SUFFIXED),

    negative_number: ($, original) => choice(original, alias(token(seq("-", SUFFIXED)), $.number_with_suffix)),

    // Ui.when(a, b)
    function_call_pnc_expr: ($, original) =>
      choice(
        original,
        seq(
          field("caller", alias("when", $.identifier)),
          token.immediate("("),
          optional(field("args", $._expression_args)),
          ")",
        ),
      ),

    // """a"""
    string: $ =>
      choice(
        seq(
          '"',
          repeat(
            choice(
              token.immediate(prec(0, /[^\n\\"]/)),
              token.immediate("$"),
              $.interpolation_char,
              $.escape_char,
            ),
          ),
          '"',
        ),
        seq(
          '"""',
          repeat(
            choice(
              token.immediate(prec(1, /[^"\\$]+/)),
              token.immediate("$"),
              token.immediate(/""?/),
              $.interpolation_char,
              $.escape_char,
            ),
          ),
          token.immediate('"""'),
        ),
      ),

    escape_char: _ => token.immediate(/\\([\\"'ntbrafv]|\$\{?|u\([0-9A-Fa-f]{1,8}\))/),

    interpolation_char: ($, original) =>
      choice(original, seq(choice(token.immediate("$("), token.immediate("\\(")), $._expr_inner, ")")),
  },
});
