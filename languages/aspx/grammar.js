// inherits: _pages

module.exports = grammar({
  name: "aspx",
  externals: PAGE_EXTERNALS,
  rules: page({
    comments: [/<%--([^-]|-+[^-%]|-%|--+%[^>])*--+%>/],
    // After the `<%` of these two there can be a blank
    directive: alias(token(/<%[ \t]*@/), "<%@"),
    // <%: a %> escapes it, <%# a %> is of the data, and <%$ a:b %> of the configuration
    outputs: [alias(token(/<%[ \t]*=/), "<%="), "<%:", "<%#", "<%#:", "<%$"],
    scripts: true,
  }),
});
