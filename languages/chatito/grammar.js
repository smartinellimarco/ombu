module.exports = grammar(upstream, {
  name: "chatito",

  rules: {
    // A sentence can have blank lines before it, and it is of the same body.
    _indent: _ => token(/([ \t]*\r?\n)* {4}/),

    _eol: _ => /[ \t]*\r?\n/,

    // The last line of a file can have no line break.
    comment: _ => token(/(\/\/|#)[^\r\n]*(\r?\n)?/),

    import: $ => prec.right(seq("import", $._space, alias(/[^\r\n]+/, $.file), optional($._eol))),

    // `@`, `~`, `*`, `[` and `]` are text when they open nothing.
    word: _ => token(prec(-1, /[^\s@~*]+|[@~*]/)),
  },
});
