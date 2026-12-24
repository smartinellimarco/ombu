const php = {
  // `static` begins a type too, and it can be the name of a constant: `const STATIC = 1`
  _class_const_element: ($, original) => {
    const [name, ...value] = original.members;

    return seq(choice(name, alias(/static/i, $.name)), ...value);
  },
};
