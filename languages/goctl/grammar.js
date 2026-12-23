module.exports = grammar(upstream, {
  name: "goctl",

  rules: {
    typeGroupAlias: $ => seq($.structNameId, optional("="), $.fieldType),

    typeAlias: $ => seq("type", $.structNameId, optional("="), $.fieldType),
  },
});
