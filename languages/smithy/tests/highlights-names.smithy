$version: "2.0"
^ @keyword.directive
 ^^^^^^^ @keyword.directive
          ^^^^^ @string

metadata x = 1
^^^^^^^^ @keyword
         ^ @variable
             ^ @constant.numeric.integer

namespace com.a
^^^^^^^^^ @keyword.control.import
          ^^^ @namespace

use smithy.api#String
^^^ @keyword.control.import
    ^^^^^^ @namespace
              ^ @punctuation.special
               ^^^^^^ @type

// c
^^^^ @comment.line
/// doc
^^^^^^^ @comment.line.documentation
@required
^ @attribute
 ^^^^^^^^ @attribute
@length(min: 1)
        ^^^ @variable.other.member
structure S for R with [M] {
^^^^^^^^^ @keyword.storage.type
          ^ @type
            ^^^ @keyword
                ^ @type
                  ^^^^ @keyword
    x: String = "a\n"
    ^ @variable.other.member
       ^^^^^^ @type
              ^ @operator
                  ^^ @constant.character.escape
    $y
    ^ @punctuation.special
     ^ @variable.other.member
}

operation G {
^^^^^^^^^ @keyword.storage.type
          ^ @type
    input := { a: Integer }
    ^^^^^ @variable.other.member
          ^^ @operator
               ^ @variable.other.member
    output: O
    ^^^^^^ @variable.other.member
            ^ @type
    errors: [E]
    ^^^^^^ @variable.other.member
             ^ @type
}

enum E {
^^^^ @keyword.storage.type
    A = "a"
    ^ @type.enum.variant
}

integer N
^^^^^^^ @keyword.storage.type
        ^ @type

apply S$x @foo
^^^^^ @keyword
        ^ @variable.other.member
