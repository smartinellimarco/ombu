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
class A {}
^^^^^ @keyword.storage.type
      ^ @type

/// ```
^^^ @comment.line.documentation
class B {}
^^^^^ @keyword.storage.type
      ^ @type

/// The *next*, {@code c}
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
              ^^ @comment.line.documentation
                 ^^^^^ @keyword
                       ^ @markup.raw.inline
class C {}
^^^^^ @keyword.storage.type
      ^ @type
