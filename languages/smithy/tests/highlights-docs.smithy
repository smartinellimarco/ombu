$version: "2"
^^^^^^^^ @keyword.directive
          ^^^ @string

namespace a
^^^^^^^^^ @keyword.control.import
          ^ @namespace

/// A *lamp*
^^^^^^ @comment.line.documentation
       ^^^^ @markup.italic
///
^^^ @comment.line.documentation
/// - `one`
^^^ @comment.line.documentation
    ^^ @markup.list.unnumbered
       ^^^ @markup.raw.inline
string A
^^^^^^ @keyword.storage.type
       ^ @type

/// ```
^^^ @comment.line.documentation
string B
^^^^^^ @keyword.storage.type
       ^ @type

/// The *next*
^^^^^^^^ @comment.line.documentation
         ^^^^ @markup.italic
string C
^^^^^^ @keyword.storage.type
       ^ @type
