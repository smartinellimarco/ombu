// inherits: _pages

module.exports = grammar({
  name: "gsp",
  externals: PAGE_EXTERNALS,
  rules: page({
    comments: [/<%--([^-]|-+[^-%]|-%|--+%[^>])*--+%>/, /%\{--([^-]|-+[^-}]|-\}|--+\}[^%])*--+\}%/],
    outputs: ["<%="],
    interpolations: ["${"],
    declarations: true,
  }),
});
