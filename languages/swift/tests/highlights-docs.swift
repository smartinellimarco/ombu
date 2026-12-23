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
func a() {}
^^^^ @keyword.function
     ^ @function

/// ```
^^^ @comment.line.documentation
func b() {}
^^^^ @keyword.function
     ^ @function

/// The *next*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
func c() {}
^^^^ @keyword.function
     ^ @function
