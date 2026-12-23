module A {
^^^^^^^^^^ @mint
  // TODO: one
  ^^^^^^^^^^^^ @comment
  const A = `a.b(#{c})`
  ^^^^^^^^^^^^^^^^^^^^^ @mint
  const B = /a+/g
  ^^^^^^^^^^^ @mint
             ^^ @regex
               ^^ @mint
  const C =
  ^^^^^^^^^ @mint
    <<#MARKDOWN
    ^^^^^^^^^^^ @mint
    # One #{a}
    ^^^^^^ @markdown
          ^^^^ @mint
    MARKDOWN
    ^^^^^^^^ @mint
}
^ @mint
