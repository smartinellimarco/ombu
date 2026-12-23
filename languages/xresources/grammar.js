module.exports = grammar(upstream, {
  name: "xresources",

  rules: {
    // `Emacs.empty:` is of no text.
    resource: $ =>
      prec.right(
        seq(field("name", $.components), ":", repeat(/[ \t]/), optional(field("value", $.resource_value))),
      ),
  },
});
