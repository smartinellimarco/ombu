module.exports = grammar(upstream, {
  name: "readline",

  rules: {
    symbolic_character_name: _ =>
      /c|control|m|meta|del|esc|escape|lfd|newline|ret|return|rubout|space|spc|tab/i,
  },
});
