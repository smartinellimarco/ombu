module.exports = grammar(upstream, {
  name: "pkl",

  rules: {
    // Its lines apart, so what they say can be read without their `///`
    docComment: $ => repeat1(alias(token(seq("///", /.*/)), $.docCommentLine)),
  },
});
