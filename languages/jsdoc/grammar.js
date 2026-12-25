// The comments of JavaScript that document, with the types of TypeScript and of Closure:
//
// https://jsdoc.app
// https://tsdoc.org
// https://www.typescriptlang.org/docs/handbook/jsdoc-supported-types.html
// https://github.com/google/closure-compiler/wiki/Types-in-the-Closure-Type-System
//
// What a line has depends on where it starts, so the scanner reads the stars, the text and the code.
const list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

const name_of = names => token.immediate(prec(1, new RegExp(names)));

// One of the names of a tag, with its `@`
const named = names => $ => seq($._at, name_of(names));

const IDENTIFIER = "[\\p{L}_$][\\p{L}\\p{N}_$]*";

module.exports = grammar({
  name: "jsdoc",

  externals: $ => [
    $._margin,
    $._at,
    $._fence,
    $.text,
    $._fenced_line,
    $._example_line,
    $._is_code,
    $._is_prose,
    $._is_titled,
    $.path,
    $.reference,
    $._type_ahead,
    $._name_ahead,
    $._name_here,
    $._comma_ahead,
    $._recovery,
  ],

  extras: $ => [/[ \t\r]/, $._margin],

  word: $ => $._name,

  conflicts: $ => [
    [$._type, $.optional_type, $.conditional_type],
    [$.named_type, $.parameter],
    [$.named_type, $.predicate],
    [$.named_type, $._key],
    [$.named_type, $.tuple_element],
    [$._simple_type, $.parameter],
  ],

  rules: {
    document: $ => seq("/**", optional($.description), repeat($.tag), alias(/\*+\//, "*/")),

    description: $ => prec.right(repeat1(choice($.text, $.inline_tag, $.code_block))),

    // {@link Foo#bar the bar}, {@link https://a.b|a site}

    inline_tag: $ =>
      seq(
        "{",
        alias(token.immediate(/@[A-Za-z][\w-]*/), $.tag_name),
        optional(alias($._target, $.path)),
        optional("|"),
        optional(alias($._label, $.text)),
        "}",
      ),

    _label: $ => repeat1(choice($._word, seq("{", optional($._label), "}"))),

    _word: _ => token(prec(-1, /([^\s|{}*]|\*[^\s{}\/])([^{}\n*]|\*[^{}\n\/])*/)),

    _target: _ => /[^\s|{}]+/,

    // ```js

    code_block: $ =>
      prec.right(
        seq(
          alias($._fence, "```"),
          optional(seq(alias(/[^\s`{,]+/, $.language), optional(alias(/[^\s`][^\n`]*/, $.info)))),
          repeat(alias($._fenced_line, $.code)),
          optional(alias($._fence, "```")),
        ),
      ),

    tag: $ =>
      choice($._param, $._alias, $._template, $._typed, $._pathed, $._see, $._example, $._import, $._other),

    _braces: $ => seq("{", $._top_type, "}"),

    // A name can be in the line after its type, and what is in the line after a tag alone is its text.
    _before_name: $ => choice($._type_ahead, $._name_here, seq($._braces, optional($._name_ahead))),

    // @param {string} [a.b=1] - the b

    _param: $ =>
      seq(
        alias($._param_name, $.tag_name),
        optional($._before_name),
        optional(choice($.name, $.optional_name, seq("...", optional($.name)))),
        optional($.description),
      ),

    _param_name: named("arg|argument|attr|attribute|const|constant|member|param|prop|property|var"),

    // `a.b`, `a[].b`
    name: $ => seq($._name, repeat(choice(token.immediate("[]"), token.immediate(/\.[\w$]+/)))),

    optional_name: $ => seq("[", $.name, optional(seq("=", $.default_value)), "]"),

    default_value: _ => /[^\s\[\]]([^\[\]\n]|\[[^\[\]\n]*\])*/,

    // @typedef {A | B} C

    _alias: $ =>
      seq(
        alias($._alias_name, $.tag_name),
        optional($._before_name),
        optional(alias($._name, $.type_name)),
        optional($.description),
      ),

    _alias_name: named("callback|class|constructor|enum|interface|record|typedef"),

    // @template {A} [B=C]

    _template: $ =>
      seq(
        alias($._template_name, $.tag_name),
        optional($._before_name),
        optional(seq($._template_parameter, repeat(seq(optional($._comma_ahead), ",", $._template_parameter)))),
        optional($.description),
      ),

    _template_name: named("template|templateCovariant|templateContravariant|typeParam"),

    _template_parameter: $ =>
      choice($.type_parameter, seq("[", $.type_parameter, optional(seq("=", $._type)), "]")),

    type_parameter: $ => $._name,

    // @returns {A} the a

    _typed: $ =>
      seq(
        alias($._typed_name, $.tag_name),
        optional(choice($._type_ahead, $._braces)),
        optional($.description),
      ),

    _typed_name: named(
      "augments|define|exception|export|extends|final|implements|lends|package|private|protected|public|" +
        "returns?|satisfies|suppress|this|throws|type|yields?",
    ),

    // @fires {A} b#c - when it ends

    _pathed: $ =>
      seq(
        alias($._pathed_name, $.tag_name),
        optional(choice($._type_ahead, $._braces)),
        optional($.path),
        optional($.description),
      ),

    _pathed_name: named(
      "alias|borrows|emits|event|exports|external|fires|func|function|host|listens|memberOf|memberof|method|" +
        "mixes|mixin|module|name|namespace|requires",
    ),

    // @see A#b, @see https://a.b, @see the a

    _see: $ => seq(alias($._see_name, $.tag_name), optional($.reference), optional($.description)),

    _see_name: named("link|see"),

    // An example is code when no line of it is a fence, and what is in the line of the name is its title.

    _example: $ =>
      seq(
        alias($._example_name, $.tag_name),
        optional(
          choice(
            seq($._is_prose, $.description),
            seq($._is_code, repeat1($._line)),
            seq($._is_titled, alias($._title, $.description), repeat1($._line)),
          ),
        ),
      ),

    _example_name: named("example"),

    _title: $ => $.text,

    _line: $ => alias($._example_line, $.code),

    // @import { A } from "a"

    _import: $ => seq(alias($._at, "@"), alias($._import_line, $.code), repeat($._line)),

    _import_line: _ => token.immediate(prec(2, /import[ \t][^\n*]*/)),

    _other: $ => prec.right(seq(alias($._other_name, $.tag_name), optional($.description))),

    _other_name: $ => seq($._at, token.immediate(/[A-Za-z_][\w:.-]*/)),

    // Types

    _top_type: $ => seq(optional("..."), $._type, optional("=")),

    _type: $ =>
      choice(
        $._simple_type,
        $.conditional_type,
        $.function_type,
        $.intersection_type,
        $.predicate,
        $.type_operator,
        $.union_type,
      ),

    _simple_type: $ =>
      choice(
        $.array_type,
        $.generic_type,
        $.import_type,
        $.index_type,
        $.named_type,
        $.number,
        $.object_type,
        $.optional_type,
        $.parenthesized_type,
        $.string,
        $.tuple_type,
        alias("*", $.any_type),
        alias("?", $.any_type),
      ),

    union_type: $ => prec.left(1, seq(optional($._type), "|", $._type)),

    intersection_type: $ => prec.left(2, seq(optional($._type), "&", $._type)),

    type_operator: $ => prec(3, seq(choice("infer", "keyof", "readonly", "typeof", "unique"), $._type)),

    // `?a`, `!a`, `a?` and `a!`
    optional_type: $ =>
      choice(
        prec(4, seq(choice("?", "!"), choice($._simple_type, $.function_type))),
        prec(5, seq($._simple_type, token.immediate(choice("?", "!")))),
      ),

    array_type: $ => prec(5, seq($._simple_type, token.immediate(prec(1, "[")), "]")),

    index_type: $ => prec(5, seq($._simple_type, token.immediate(prec(1, "[")), $._type, "]")),

    // In an object, `<` and `[` start a member too when they aren't beside the type
    generic_type: $ =>
      prec(5, seq(choice($.named_type, $.import_type), token.immediate(prec(1, /\.?</)), list($._type), ">")),

    // import("a").b
    import_type: $ =>
      prec.right(seq("import", "(", $.string, ")", optional(seq(token.immediate("."), $.named_type)))),

    // `A.b`, `A~b` and `module:a/b~c`
    named_type: $ => choice($._name, /(external|module|event):[^\s{}<>()|&,=\[\]?!]+/),

    _name: _ => new RegExp(`${IDENTIFIER}([.~#]${IDENTIFIER})*`, "u"),

    parenthesized_type: $ => seq("(", $._type, ")"),

    conditional_type: $ =>
      prec.right(seq($._type, "extends", $._type, "?", $._type, ":", $._type)),

    predicate: $ =>
      prec.right(
        choice(
          seq(alias($._name, $.name), "is", $._type),
          seq("asserts", alias($._name, $.name), optional(seq("is", $._type))),
        ),
      ),

    // (a: string, b?: A) => void, and function(string, A=): void
    function_type: $ =>
      prec.right(
        choice(
          seq(
            optional("new"),
            optional($.type_parameters),
            $.parameters,
            "=>",
            field("return", $._type),
          ),
          seq(
            "function",
            optional(alias($._closure_parameters, $.parameters)),
            optional(seq(":", field("return", $._type))),
          ),
        ),
      ),

    type_parameters: $ => seq("<", list($._type_parameter), ">"),

    _type_parameter: $ =>
      seq($.type_parameter, optional(seq("extends", $._type)), optional(seq("=", $._type))),

    parameters: $ => seq("(", optional(list($.parameter)), ")"),

    parameter: $ =>
      seq(
        optional("..."),
        choice(alias($._name, $.name), $.object_type, $.tuple_type),
        optional("?"),
        optional(seq(":", $._type)),
      ),

    _closure_parameters: $ => seq("(", optional(list(alias($._closure_parameter, $.parameter))), ")"),

    _closure_parameter: $ => seq(optional(seq(choice("this", "new"), ":")), $._top_type),

    tuple_type: $ => seq("[", optional(list($.tuple_element)), "]"),

    tuple_element: $ =>
      seq(optional("..."), optional(seq(alias($._name, $.name), optional("?"), ":")), $._type),

    // {a: string, b?: A, [c: string]: B, d(): C}, and the {...A, ...} of Flow
    object_type: $ =>
      seq("{", repeat(choice(seq(choice($.member, $.rest), optional(choice(",", ";"))), $.comment)), "}"),

    rest: $ => prec.right(seq("...", optional($._type))),

    comment: _ => /\/\/[^\n]*/,

    member: $ =>
      prec.right(
        seq(
          optional("readonly"),
          choice(
            seq($._key, optional("?"), optional(seq(":", $._type))),
            seq(optional("new"), optional($._key), optional("?"), $._signature),
            seq("[", alias($._name, $.name), ":", $._type, "]", ":", $._type),
            seq(
              "[",
              $.type_parameter,
              "in",
              $._type,
              optional(seq("as", $._type)),
              "]",
              optional(choice("?", "+?", "-?")),
              ":",
              $._type,
            ),
          ),
        ),
      ),

    _signature: $ => prec.right(seq(optional($.type_parameters), $.parameters, optional(seq(":", $._type)))),

    _key: $ => choice(alias($._name, $.name), $.string, $.number, $.computed_key),

    computed_key: $ => seq("[", alias($._name, $.name), "]"),

    number: _ => /-?([0-9][0-9_]*(\.[0-9]+)?([eE][+-]?[0-9]+)?|\.[0-9]+|0[xX][0-9a-fA-F]+)n?/,

    string: _ => /"([^"\\\n]|\\.)*"|'([^'\\\n]|\\.)*'|`([^`\\]|\\.)*`/,
  },
});
