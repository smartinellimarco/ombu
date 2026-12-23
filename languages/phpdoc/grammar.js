// The comments of PHP that document, with the types of PHPStan and Psalm:
// https://docs.phpdoc.org/guide/references/phpdoc and https://phpstan.org/writing-php-code/phpdoc-types
//
// Nothing separates a type from the text about it, so the text is what can't go on as a type, and what
// goes on, as a `<` or a `[`, has no blank before it.
const list = rule => seq(rule, repeat(seq(",", rule)));

const tag = ($, names) => alias(token(new RegExp(`@((psalm|phpstan|phan)-)?(${names})`)), $.tag_name);

// A word that only is one before a blank: `T of Foo`, and `T official`
const word = name => alias(token(seq(name, /[ \t]/)), name);

module.exports = grammar({
  name: "phpdoc",

  extras: $ => [/\s/, $._margin],

  conflicts: $ => [[$._method, $.named_type]],

  rules: {
    document: $ => seq("/**", optional($.description), repeat($.tag), alias(/\*+\/\s*/, "*/")),

    // The star a line starts with. The blank after it is apart, so nothing goes on over a line break.
    _margin: _ => token(/\r?\n[ \t]*\*/),

    description: $ => repeat1(choice($.text, $.inline_tag, alias(choice($._open, $._star), $.text))),

    text: _ => token(prec(-1, /([^\s@{*]|\{[^\s@*]|\*+[^*\/\n])([^\n{*]|\{[^@\n*{]|\*+[^*\/\n{])*/)),

    _open: _ => token(prec(-1, "{")),

    _star: _ => token(prec(-1, /\*+/)),

    inline_tag: $ =>
      seq(
        $._open,
        alias(token.immediate(/@[A-Za-z][\w-]*/), $.tag_name),
        optional(choice($.uri, $.reference)),
        repeat(alias($._inline_text, $.text)),
        "}",
      ),

    _inline_text: _ => token(prec(-1, /[^\s}][^}\n]*/)),

    tag: $ =>
      choice(
        $._assert,
        $._author,
        $._import,
        $._method,
        $._other,
        $._see,
        $._since,
        $._template,
        $._type_alias,
        $._typed,
        $._variable,
      ),

    _variable: $ =>
      seq(
        tag($, "global|param|param-out|property|property-read|property-write|var"),
        optional($._type),
        optional(seq(optional("&"), optional("..."), $.variable_name)),
        optional($.description),
      ),

    _typed: $ =>
      seq(
        tag(
          $,
          "(template-)?(extends|implements|use)|if-this-is|inheritors|mixin|require-extends|require-implements|" +
            "return|sealed|self-out|suppress|this-out|throws",
        ),
        optional($._type),
        optional($.description),
      ),

    _template: $ =>
      seq(
        tag($, "template(-covariant|-contravariant|-invariant)?"),
        $._template_parameter,
        optional($.description),
      ),

    _template_parameter: $ =>
      seq(
        $.type_parameter,
        optional(seq(choice(word("of"), word("as")), $._type)),
        optional(seq(word("super"), $._type)),
        optional(seq("=", $._type)),
      ),

    type_parameter: $ => $._name,

    _type_alias: $ => seq(tag($, "type"), $.type_name, optional("="), $._type, optional($.description)),

    _import: $ =>
      seq(
        tag($, "import-type"),
        $.type_name,
        word("from"),
        $.named_type,
        optional(seq(word("as"), $.type_name)),
        optional($.description),
      ),

    type_name: $ => $._name,

    _assert: $ =>
      seq(
        tag($, "assert(-if-true|-if-false)?"),
        optional(choice("!", "=", "!=")),
        $._type,
        $.variable_name,
        repeat(seq(token.immediate("->"), alias(token.immediate(/\w+/), $.name), optional($._call))),
        optional($.description),
      ),

    _method: $ =>
      seq(
        tag($, "method"),
        optional(word("static")),
        optional($._type),
        alias($._name, $.name),
        optional($._type_parameters),
        $.parameters,
        optional(seq(":", $._type)),
        optional($.description),
      ),

    _type_parameters: $ => seq(token.immediate("<"), list($._template_parameter), ">"),

    parameters: $ => seq(token.immediate("("), optional(seq(list($.parameter), optional(","))), ")"),

    parameter: $ =>
      choice(
        seq(
          $._type,
          optional("&"),
          optional("..."),
          optional($.variable_name),
          optional(choice("=", $._default)),
        ),
        seq(optional("&"), optional("..."), $.variable_name, optional($._default)),
      ),

    _default: $ => seq("=", $.default_value),

    default_value: $ =>
      choice(
        $.string,
        $.number,
        $.constant_type,
        $.named_type,
        /array\([^)\n]*\)/,
        /\[[^\]\n]*\]/,
      ),

    _see: $ =>
      seq(
        tag($, "covers|link|see|used-by|uses"),
        optional(choice($.uri, $.reference)),
        optional($.description),
      ),

    uri: _ => /([a-z]+:\/\/|www\.)[^\s}]+/,

    // `Foo`, `Foo::bar()`, `Foo::$bar`, `::bar`, `bar()` and `$this->bar`
    reference: $ =>
      prec.right(
        choice(
          seq(
            choice($.named_type, $.variable_name),
            optional(seq(choice(token.immediate("::"), token.immediate("->")), $._member)),
          ),
          seq("::", $._member),
          seq(alias($._name, $.name), $._call),
        ),
      ),

    _member: $ => choice(seq(alias(token.immediate(/\w+/), $.name), optional($._call)), $.variable_name),

    _call: _ => seq(token.immediate("("), optional(/[^()\n]+/), ")"),

    _since: $ => seq(tag($, "deprecated|since|version"), optional($.version), optional($.description)),

    version: _ => /v?[0-9]+(\.[\w.+-]*\w)?/,

    _author: $ =>
      seq(
        tag($, "author"),
        optional($.author_name),
        optional(seq("<", alias(/[^<>\n]+/, $.email_address), ">")),
        optional($.description),
      ),

    author_name: _ => /[^\s<*@][^<*\n]*/,

    // `@internal`, `@codeCoverageIgnore`, and what Doctrine reads: `@ORM\Column(type="string")`
    _other: $ => seq($.tag_name, optional($.arguments), optional($.description)),

    tag_name: _ => /@[A-Za-z_\\][\w\\:.-]*/,

    arguments: $ => seq(token.immediate("("), optional(seq(list($.argument), optional(","))), ")"),

    argument: $ => seq(optional(seq($._key, "=")), $._value),

    _key: $ => choice(alias($._name, $.name), $.string, $.number),

    _value: $ => choice($.annotation, $.array, $.constant_type, $.named_type, $.number, $.string),

    annotation: $ => seq($.tag_name, optional($.arguments)),

    array: $ => seq("{", optional(seq(list($.array_element), optional(","))), "}"),

    array_element: $ => seq(optional(seq($._key, choice("=", ":"))), $._value),

    // Types

    _type: $ =>
      choice(
        $.array_type,
        $.callable_type,
        $.constant_type,
        $.generic_type,
        $.index_type,
        $.intersection_type,
        $.named_type,
        $.number,
        $.optional_type,
        $.parenthesized_type,
        $.shape_type,
        $.string,
        $.union_type,
        alias("$this", $.variable_name),
      ),

    // The two only go together in parentheses.
    union_type: $ => prec.left(1, seq($._type, "|", $._type)),

    intersection_type: $ => prec.left(1, seq($._type, "&", $._type)),

    optional_type: $ => prec(3, seq("?", $._type)),

    callable_type: $ =>
      prec.right(
        3,
        seq(
          choice($.named_type, $.generic_type),
          $.parameters,
          optional(seq(":", field("return", $._type))),
        ),
      ),

    array_type: $ => prec(4, seq($._type, token.immediate("["), "]")),

    index_type: $ => prec(4, seq($._type, token.immediate("["), $._type, "]")),

    generic_type: $ =>
      seq($.named_type, token.immediate("<"), list($._type_argument), optional(","), ">"),

    _type_argument: $ =>
      seq(
        optional(choice(word("covariant"), word("contravariant"))),
        choice(alias(/\*/, "*"), seq($._type, optional(seq(word("of"), $._type)))),
      ),

    shape_type: $ =>
      seq(
        $.named_type,
        token.immediate("{"),
        repeat($.comment),
        repeat(seq($.shape_element, ",", repeat($.comment))),
        optional(seq($.shape_element, repeat($.comment))),
        "}",
      ),

    comment: _ => /\/\/[^\n]*/,

    shape_element: $ =>
      choice(
        seq(optional(seq(field("key", $._shape_key), optional("?"), ":")), $._type),
        seq("...", optional(seq(token.immediate("<"), list($._type), ">"))),
      ),

    _shape_key: $ => choice(alias($._name, $.name), $.string, $.number, $.constant_type, $.variable_name),

    parenthesized_type: $ => seq("(", choice($._type, $.conditional_type), ")"),

    conditional_type: $ =>
      seq(
        choice($._type, $.variable_name),
        "is",
        optional("not"),
        $._type,
        "?",
        choice($._type, $.conditional_type),
        ":",
        choice($._type, $.conditional_type),
      ),

    constant_type: $ =>
      seq($.named_type, token.immediate("::"), alias(token.immediate(/[\w*]+/), $.name)),

    // The star is of a group of constants: `FILTER_VALIDATE_*`
    named_type: $ => seq($._name, optional(token.immediate("*"))),

    // `\App\Store` and `non-empty-string`
    _name: _ => /\\?[A-Za-z_\u0080-\u{10ffff}][\w\u0080-\u{10ffff}-]*(\\[\w\u0080-\u{10ffff}-]+)*/u,

    variable_name: _ => /\$[A-Za-z_\u0080-\u{10ffff}][\w\u0080-\u{10ffff}]*/u,

    number: _ => /[+-]?([0-9][0-9_]*(\.[0-9]+)?|\.[0-9]+)/,

    string: _ => /"([^"\\\n]|\\.|"")*"|'([^'\\\n]|\\.)*'/,
  },
});
