// inherits: _eex
// As the tokenizer of LiveView reads it:
// https://github.com/phoenixframework/phoenix_live_view/blob/main/lib/phoenix_live_view/tokenizer.ex
const VOID = [
  "area", "base", "br", "col", "command", "embed", "hr", "img", "input", "keygen", "link", "meta", "param", "source",
  "track", "wbr",
];

const start = ($, name) => seq("<", name, repeat($._attribute), ">");

const self_closing = ($, name) => seq("<", name, repeat($._attribute), "/>");

const end = name => seq("</", name, ">");

// What is inside of a <script> or a <style> is only text and code
const raw = ($, name) =>
  seq(
    alias(start($, alias(name, $.tag_name)), $.start_tag),
    repeat(choice($.raw_text, $.comment, $.directive, $.start_block, $.start_subblock, $.end_block)),
    alias(end(alias(name, $.tag_name)), $.end_tag),
  );

module.exports = grammar({
  name: "heex",

  externals: externals_of_eex,

  rules: {
    fragment: $ => repeat(choice($._node, $.start_subblock, $.end_block)),

    _node: $ =>
      choice(
        $.doctype,
        $.comment,
        $.entity,
        $.text,
        $.expression,
        $.directive,
        $.block,
        $.tag,
        $.script_element,
        $.style_element,
        $.component,
        $.slot,
      ),

    doctype: _ => token(seq("<!", /[Dd][Oo][Cc][Tt][Yy][Pp][Ee]/, /[^>]*/, ">")),

    comment: _ => token(choice(/<!--([^-]|-[^-]|--+[^->])*--+>/, comment_of_eex)),

    entity: _ => /&(#([xX][0-9a-fA-F]{1,6}|[0-9]{1,5})|[A-Za-z]{1,30});?/,

    text: _ => choice(/[^<{&\s]([^<{&]*[^<{&\s])?/, "&"),

    ...rules_of_eex,

    // {@a}

    expression: $ => seq("{", optional(alias($._code, $.expression_value)), "}"),

    _code: $ => repeat1(choice(/([^{}\\]|\\(.|\r?\n))+/, seq("{", optional($._code), "}"))),

    // <div>, <br>

    tag: $ =>
      choice(
        seq($.start_tag, repeat($._node), $.end_tag),
        alias($._void_tag, $.start_tag),
        $.self_closing_tag,
      ),

    start_tag: $ => start($, $.tag_name),

    end_tag: $ => end($.tag_name),

    self_closing_tag: $ =>
      self_closing(
        $,
        choice(
          $.tag_name,
          alias($._void_name, $.tag_name),
          alias("script", $.tag_name),
          alias("style", $.tag_name),
        ),
      ),

    _void_tag: $ => start($, alias($._void_name, $.tag_name)),

    script_element: $ => raw($, "script"),

    style_element: $ => raw($, "style"),

    raw_text: _ => /([^<\s]|<[^%\/]|<\/[^s])([^<]|<[^%\/]|<\/[^s])*/,

    tag_name: _ => /[a-z][^\s<>\/={}"']*/,

    _void_name: _ => choice(...VOID),

    // <Components.card>, <.card>

    component: $ =>
      choice(seq($.start_component, repeat($._node), $.end_component), $.self_closing_component),

    start_component: $ => start($, $.component_name),

    end_component: $ => end($.component_name),

    self_closing_component: $ => self_closing($, $.component_name),

    component_name: $ =>
      choice(
        $.module,
        seq($.module, token.immediate(prec(1, ".")), alias($._name, $.function)),
        seq(".", alias($._name, $.function)),
      ),

    module: _ => /[A-Z]\w*(\.[A-Z]\w*)*/,

    _name: _ => token.immediate(/[a-z_]\w*[?!]?/),

    // <:header>

    slot: $ => choice(seq($.start_slot, repeat($._node), $.end_slot), $.self_closing_slot),

    start_slot: $ => seq("<:", $.slot_name, repeat($._attribute), ">"),

    end_slot: $ => seq("</:", $.slot_name, ">"),

    self_closing_slot: $ => seq("<:", $.slot_name, repeat($._attribute), "/>"),

    slot_name: _ => /[a-z_]\w*/,

    // class="a", class={@a}, :if={@a}, {@rest}

    _attribute: $ => choice($.attribute, $.special_attribute, $.expression),

    attribute: $ => seq($.attribute_name, optional(seq("=", $._value))),

    special_attribute: $ => seq($.special_attribute_name, optional(seq("=", $._value))),

    attribute_name: _ => /[^\s<>\/={}"':][^\s>\/=]*/,

    special_attribute_name: _ => /:[^\s>\/=]+/,

    _value: $ => choice($.quoted_attribute_value, $.attribute_value, $.expression),

    attribute_value: _ => /([^\s<>\/={}"'`]|\/[^\s<>="'`])([^\s<>\/="'`]|\/[^\s<>="'`])*/,

    quoted_attribute_value: $ =>
      choice(
        seq('"', optional(alias(/[^"]+/, $.attribute_value)), '"'),
        seq("'", optional(alias(/[^']+/, $.attribute_value)), "'"),
      ),
  },
});
