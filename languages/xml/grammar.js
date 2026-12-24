module.exports = grammar(upstream, {
  name: "xml",

  rules: {
    // Other languages have pieces of it, as the comments of C# and F#: many elements, and text among them
    document: $ =>
      seq(
        optional($.XMLDecl),
        repeat(
          choice(
            $.doctypedecl,
            field("root", $.element),
            $.CharData,
            $.CDSect,
            $._Reference,
            $.PI,
            $.StyleSheetPI,
            $.XmlModelPI,
            $.Comment,
          ),
        ),
      ),
  },
});
