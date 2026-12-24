// https://jakarta.ee/specifications/pages/3.1/jakarta-server-pages-spec-3.1, https://gsp.grails.org/latest/guide/ and
// https://learn.microsoft.com/en-us/previous-versions/aspnet/fy30at80(v=vs.100)
//
// They are one language: a text, HTML most of the times, with code between `<%` and `%>`, what is put in, and the tags
// of the libraries, that have a prefix: `<c:if test="${a}">`. The rest of the tags are of the text.

const PAGE_EXTERNALS = $ => [
  $.text,
  $.escape,
  $.code,
  $.expression,
  $._double_text,
  $._single_text,
  $._script_text,
];

const SCRIPT = token.immediate(prec(1, /[sS][cC][rR][iI][pP][tT]/));

// comments: the ones that there are. outputs and interpolations: what starts what is put in. declarations: whether there
// is `<%! %>`. scripts: whether there is `<script runat="server">`
const page = ({ comments, directive = "<%@", outputs, interpolations = [], declarations = false, scripts = false }) => ({
  document: $ => repeat($._node),

  _node: $ =>
    choice(
      $.text,
      $.escape,
      $.comment,
      $.directive,
      $.scriptlet,
      $.output,
      $.element,
      $.script_element,
      $.style_element,
      $.self_closing_tag,
      ...(interpolations.length > 0 ? [$.interpolation] : []),
      ...(declarations ? [$.declaration] : []),
      ...(scripts ? [alias($.server_script, $.element)] : []),
    ),

  comment: _ => token(choice(...comments)),

  // <%@ page import="a.b" %>
  directive: $ =>
    seq(
      directive,
      optional(field("name", alias($._word, $.directive_name))),
      repeat(alias($._directive_attribute, $.attribute)),
      "%>",
    ),
  _directive_attribute: $ => seq(alias($._word, $.attribute_name), "=", $._value),

  scriptlet: $ => seq("<%", optional($.code), "%>"),
  output: $ => seq(choice(...outputs), optional($.code), "%>"),

  ...(declarations && { declaration: $ => seq("<%!", optional($.code), "%>") }),
  ...(interpolations.length > 0 && {
    interpolation: $ => seq(choice(...interpolations), optional($.expression), "}"),
  }),

  // <aui:script>a();</aui:script>. Its names are before the one of any tag, that is as long.
  script_element: $ =>
    seq(alias($._script_start, $.start_tag), repeat($._node), alias($._script_end, $.end_tag)),
  _script_start: $ => seq("<", alias($._script_name, $.tag_name), repeat($.attribute), ">"),
  _script_end: $ => seq("</", alias($._script_name, $.tag_name), ">"),
  _script_name: _ => token.immediate(/[A-Za-z_][\w.-]*:(java)?script/),

  style_element: $ =>
    seq(alias($._style_start, $.start_tag), repeat($._node), alias($._style_end, $.end_tag)),
  _style_start: $ => seq("<", alias($._style_name, $.tag_name), repeat($.attribute), ">"),
  _style_end: $ => seq("</", alias($._style_name, $.tag_name), ">"),
  _style_name: _ => token.immediate(/[A-Za-z_][\w.-]*:style/),

  // <c:if test="${a}">b</c:if>
  element: $ => seq($.start_tag, repeat($._node), $.end_tag),
  start_tag: $ => seq("<", $.tag_name, repeat($.attribute), ">"),
  end_tag: $ => seq("</", $.tag_name, ">"),
  self_closing_tag: $ =>
    seq(
      "<",
      choice($.tag_name, alias($._script_name, $.tag_name), alias($._style_name, $.tag_name)),
      repeat($.attribute),
      "/>",
    ),
  tag_name: _ => token.immediate(/[A-Za-z_][\w.-]*:[A-Za-z_][\w.:-]*/),

  attribute: $ =>
    choice(seq(alias($._word, $.attribute_name), optional(seq("=", $._value))), $.output),
  _word: _ => /[^\s"'<>\/=%{}$]+/,
  _value: $ =>
    choice(
      $.output,
      alias(/[^\s"'<>=%{}$\/]+(\/[^\s"'<>=%{}$\/]+)*/, $.attribute_value),
      $.quoted_attribute_value,
      ...(interpolations.length > 0 ? [$.interpolation] : []),
    ),
  quoted_attribute_value: $ =>
    choice(
      ...[
        ['"', $._double_text],
        ["'", $._single_text],
      ].map(([quote, text]) =>
        seq(
          quote,
          repeat(
            choice(
              alias(text, $.attribute_value),
              $.output,
              ...(interpolations.length > 0 ? [$.interpolation] : []),
            ),
          ),
          quote,
        ),
      ),
    ),

  // <script runat="server">void a() {}</script>
  ...(scripts && {
    server_script: $ =>
      seq(alias($._server_start, $.start_tag), optional(alias($._script_text, $.code)), alias($._server_end, $.end_tag)),
    _server_start: $ => seq("<", alias(SCRIPT, $.tag_name), repeat($.attribute), ">"),
    _server_end: $ => seq("</", alias(SCRIPT, $.tag_name), ">"),
  }),
});
