module.exports = grammar(upstream, {
  name: "edoc",

  rules: {
    // A brace is of a macro only before a `@`
    _word: ($, original) => choice(original, token(/\{+([^@ \t\n\r<{`][^ \t\n\r<{`]*|[ \t])/)),

    xhtml_tag_content: ($, original) => repeat1(choice(original.content, $.macro)),

    _escape_sequence: _ =>
      token(/\\(x[0-9a-fA-F]{2}|x\{[0-9a-fA-F]+\}|[0-7]{1,3}|\^[a-zA-Z\[\]^_\\]|[\x20-\x7f])/),
  },
});
