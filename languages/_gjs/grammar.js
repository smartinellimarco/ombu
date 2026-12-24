// https://github.com/ember-tooling/tree-sitter-glimmer-javascript
//
// A template of Ember, in a class or as a value. What it holds is in a language of its own.

const glimmer = {
  externals: ($, original) => [...original, $.raw_text],

  rules: {
    // Its tags are the only ones, as it has no JSX
    expression: ($, original) =>
      choice(...original.members.filter(it => it.name !== "_jsx_element"), $.glimmer_template),
    class_body: ($, original) => {
      const [open, members, close] = original.members;

      return seq(open, repeat(choice(members.content, field("template", $.glimmer_template))), close);
    },

    glimmer_template: $ =>
      seq(
        field("open_tag", $.glimmer_opening_tag),
        optional($.raw_text),
        field("close_tag", $.glimmer_closing_tag),
      ),
    glimmer_opening_tag: $ => seq("<", $.glimmer_template_tag_name, ">"),
    glimmer_closing_tag: $ => seq("</", $.glimmer_template_tag_name, ">"),
    glimmer_template_tag_name: () => "template",
  },
};
