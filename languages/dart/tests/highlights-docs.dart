/// Turns *a* lamp on.
^^^^^^^^^^ @comment.line.documentation
           ^ @markup.italic
              ^^^^^^^^ @comment.line.documentation
///
^^^ @comment.line.documentation
/// - `one`
^^^ @comment.line.documentation
    ^^ @markup.list.unnumbered
       ^^^ @markup.raw.inline
void a() {}
^^^^ @type.builtin
     ^ @function

/// ```
^^^ @comment.line.documentation
void b() {}
^^^^ @type.builtin
     ^ @function

/// The *next*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
void c() {}
^^^^ @type.builtin
     ^ @function
