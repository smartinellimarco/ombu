const CONDITIONS = [
  "if", "unless", "isset", "empty", "auth", "guest", "production", "env", "error", "can", "cannot",
  "canany", "feature", ["hasSection", "endif"], ["sectionMissing", "endif"],
];

const block = ($, body, ...names) =>
  choice(
    ...names.map(name => {
      const [start, end] = Array.isArray(name) ? name : [name, `end${name}`];

      return seq(
        alias(`@${start}`, $.directive_start),
        optional($._directive_parameter),
        repeat(body),
        alias(`@${end}`, $.directive_end),
      );
    }),
  );

module.exports = grammar(upstream, {
  name: "blade",

  // A directive with no rule here: one that has its `@end` further on, and one that is called
  externals: ($, original) => original.concat([$._block_name, $._call_name]),

  conflicts: ($, original) => original.concat([[$.conditional, $._envoy_error], [$.conditional, $._loop_operator], [$.php_statement, $.envoy], ]),

  rules: {
    _node: $ =>
      choice(
        $.doctype,
        $.entity,
        $.text,
        $.element,
        $.script_element,
        $.style_element,
        $.erroneous_end_tag,
        $.keyword,
        $.php_statement,
        $.comment,
        $.switch,
        $.loop,
        $.envoy,
        $.livewire,
        $.fragment,
        $.section,
        $.once,
        $.verbatim,
        $.stack,
        $.conditional,
        $._inline_directive,
      ),

    _body: $ => choice($._node, $.conditional_keyword, $._loop_operator),

    element: ($, original) =>
      choice(
        original,
        seq(alias($._dynamic_start, $.start_tag), repeat($._node), alias($._dynamic_end, $.end_tag)),
        alias($._dynamic_closed, $.self_closing_tag),
      ),

    // <{{ $tag }} class="a">
    _dynamic_start: $ => seq("<", $.php_statement, repeat($.attribute), ">"),
    _dynamic_end: $ => seq("</", $.php_statement, ">"),
    _dynamic_closed: $ => seq("<", $.php_statement, repeat($.attribute), "/>"),

    _php: $ => seq($.php_tag, optional(alias(/[^\s?]([^?]|\?+[^?>])*/, $.php_only)), $.php_end_tag),
    _escaped: $ => seq("{{", optional(alias(/[^\s}]([^}]|\}[^}])*/, $.php_only)), "}}"),
    _unescaped: $ => seq("{!!", optional(alias(/[^\s!]([^!]|![^!]|!!+[^!}])*|!([^!]|![^!]|!!+[^!}])+/, $.php_only)), "!!}"),
    _multi_line_raw: $ =>
      seq(
        alias("@php", $.directive_start),
        optional(alias($._until_endphp, $.php_only)),
        alias("@endphp", $.directive_end),
      ),
    _until_endphp: _ =>
      /[^\s(@]([^@]|@+([^@e]|e[^@n]|en[^@d]|end[^@p]|endp[^@h]|endph[^@p]))*/,

    _blade_attribute: $ => $._inline_directive,
    _conditional_attribute: $ =>
      block($, choice($.attribute, $.conditional_keyword), ...CONDITIONS),

    _inline_directive: $ => seq(alias($._call_name, $.directive), $._directive_parameter),

    conditional: $ => choice(block($, $._body, ...CONDITIONS), $._custom_block),
    _custom_block: $ =>
      seq(
        alias($._block_name, $.directive_start),
        optional($._directive_parameter),
        repeat($._body),
        alias(token(prec(1, /@end[a-zA-Z\d]+/)), $.directive_end),
      ),

    loop: $ => block($, $._body, "for", "foreach", "forelse", "while"),
    switch: $ =>
      seq(
        alias("@switch", $.directive_start),
        $._directive_parameter,
        repeat($._case),
        alias("@endswitch", $.directive_end),
      ),
    _case: $ =>
      seq(
        choice(seq(alias("@case", $.directive), $._directive_parameter), alias("@default", $.directive)),
        repeat($._body),
      ),

    fragment: $ => block($, $._body, "fragment"),
    once: $ => block($, $._body, "once"),
    verbatim: $ => block($, $._body, "verbatim"),
    livewire: $ => block($, $._body, "persist", "teleport", "volt", "script", "assets"),
    stack: $ =>
      block(
        $,
        $._body,
        "push",
        ["pushOnce", "endPushOnce"],
        ["pushIf", "endPushIf"],
        "prepend",
        ["prependOnce", "endPrependOnce"],
      ),
    section: $ =>
      choice(
        seq(
          alias("@section", $.directive),
          "(",
          alias(/[^,()]+/, $.parameter),
          ",",
          $.parameter,
          ")",
        ),
        seq(
          alias("@section", $.directive_start),
          "(",
          alias(/[^,()]+/, $.parameter),
          ")",
          repeat($._body),
          alias(choice("@endsection", "@show", "@stop", "@append", "@overwrite"), $.directive_end),
        ),
      ),

    envoy: $ => choice($._task, $._story, $._hooks, $._setup),
    _setup: $ => seq(alias("@setup", $.directive_start), repeat(alias($.text, $.php_only)), alias("@endsetup", $.directive_end)),

    // One node for all that is between the parentheses, however many are inside
    _directive_parameter: $ => seq("(", optional($.parameter), ")"),
    parameter: $ => repeat1($._argument),
    _argument: $ =>
      choice(
        /[^()'"]+/,
        /'([^'\\]|\\.)*'/,
        /"([^"\\]|\\.)*"/,
        token(prec(-1, /['"]/)),
        seq("(", repeat($._argument), ")"),
      ),

    _text: $ =>
      choice(
        $._escaped_directive,
        /@[a-zA-Z\d]*/,
        token(prec(-2, /[{}!()?,-]/)),
        token(prec(-1, /[^\s(){!}@-]([^<>(){!}@,?]*[^<>{!}()@?,-])?/)),
      ),
  },
});
