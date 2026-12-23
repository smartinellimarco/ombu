// As the tokenizer of Surface reads it, with the names of the nodes of heex:
// https://github.com/surface-ui/surface/blob/main/lib/surface/compiler/tokenizer.ex
const VOID = [
  "area", "base", "br", "col", "command", "embed", "hr", "img", "input", "keygen", "link", "meta", "param", "source",
  "track", "wbr",
];

const attributes = $ => repeat(choice($.attribute, $.special_attribute, $.expression));

const start = ($, name) => seq("<", name, attributes($), ">");

const self_closing = ($, name) => seq("<", name, attributes($), "/>");

const end = name => seq("</", name, ">");

module.exports = grammar({
  name: "surface",

  // A `{#` opens a block, or ends the branch before it.
  conflicts: $ => [[$.subblock]],

  rules: {
    fragment: $ => repeat($._node),

    _node: $ =>
      choice(
        $.doctype,
        $.comment,
        $.entity,
        $.text,
        $.expression,
        $.block,
        $.tag,
        $.component,
        $.macro_component,
        $.slot,
      ),

    doctype: _ => token(seq("<!", /[Dd][Oo][Cc][Tt][Yy][Pp][Ee]/, /[^>]*/, ">")),

    comment: _ =>
      token(choice(/<!--([^-]|-[^-]|--+[^->])*--+>/, /\{!--([^-]|-[^-]|--+[^-}])*--+\}/)),

    entity: _ => /&(#([xX][0-9a-fA-F]{1,6}|[0-9]{1,5})|[A-Za-z]{1,30});?/,

    text: _ => choice(/[^<{&\s]([^<{&]*[^<{&\s])?/, "&"),

    // Elixir

    expression: $ =>
      seq("{", optional($.marker), optional($.expression_value), "}"),

    marker: _ => token(prec(1, choice("=", "...", "$", "^"))),

    expression_value: $ => repeat1($._code),

    _code: $ => choice(/([^{}\\]|\\.)+/, seq("{", optional($._codes), "}")),

    _codes: $ => repeat1($._code),

    // {#if @a} {#else} {/if}

    block: $ => seq($.start_block, repeat($._node), repeat($.subblock), $.end_block),

    start_block: $ => seq("{#", $.block_name, optional($.expression_value), "}"),

    subblock: $ => seq($.start_subblock, repeat($._node)),

    start_subblock: $ => seq("{#", alias($._subblock_name, $.block_name), optional($.expression_value), "}"),

    end_block: $ => seq("{/", $.block_name, "}"),

    block_name: _ => token(prec(1, choice("case", "for", "if", "unless"))),

    _subblock_name: _ => token(prec(1, choice("else", "elseif", "match"))),

    // <div>, <br>, and <script> and <style>, that have no code of Surface

    tag: $ =>
      choice(
        seq($.start_tag, repeat($._node), $.end_tag),
        alias($._void_tag, $.start_tag),
        seq(alias($._raw_start_tag, $.start_tag), optional($.raw_text), alias($._raw_end_tag, $.end_tag)),
        $.self_closing_tag,
      ),

    start_tag: $ => start($, $.tag_name),

    end_tag: $ => end($.tag_name),

    self_closing_tag: $ =>
      self_closing($, choice($.tag_name, alias($._void_name, $.tag_name), alias($._raw_name, $.tag_name))),

    _void_tag: $ => start($, alias($._void_name, $.tag_name)),

    _raw_start_tag: $ => start($, alias($._raw_name, $.tag_name)),

    _raw_end_tag: $ => end(alias($._raw_name, $.tag_name)),

    raw_text: _ => /([^<]|<[^\/])+/,

    tag_name: _ => /#?[a-z][^\s<>\/={}"']*/,

    _void_name: _ => choice(...VOID),

    _raw_name: _ => choice("script", "style"),

    // <Components.Card>, <Components.card>, <.card>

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

    // <#Markdown>: what is inside is for the component to read

    macro_component: $ =>
      choice(
        seq(
          alias($._start_macro, $.start_component),
          optional(alias($._macro_text, $.raw_text)),
          alias($._end_macro, $.end_component),
        ),
        alias($._self_closing_macro, $.self_closing_component),
      ),

    _start_macro: $ => start($, alias($._macro_name, $.component_name)),

    _end_macro: $ => end(alias($._macro_name, $.component_name)),

    _self_closing_macro: $ => self_closing($, alias($._macro_name, $.component_name)),

    _macro_name: $ => seq("#", $.module),

    _macro_text: _ => /([^<]|<[^\/]|<\/[^#])+/,

    // <:header>

    slot: $ => choice(seq($.start_slot, repeat($._node), $.end_slot), $.self_closing_slot),

    start_slot: $ => seq("<:", $.slot_name, attributes($), ">"),

    end_slot: $ => seq("</:", $.slot_name, ">"),

    self_closing_slot: $ => seq("<:", $.slot_name, attributes($), "/>"),

    slot_name: _ => /[a-z_]\w*/,

    // class="a", class={@a}, :if={@a}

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
