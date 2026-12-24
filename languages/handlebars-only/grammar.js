// inherits: _handlebars

// What a mustache has with no braces around, as the condition of a Jade of Meteor: `if $eq a "b"`
module.exports = grammar({
  name: "handlebars_only",

  ...invocation,

  rules: { expression: $ => $._invocation, ...invocation.rules },
});
