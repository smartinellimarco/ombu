$version: "2.1"
^^^^^^^^ @keyword.directive
          ^^^^^ @string
namespace a.b
^^^^^^^^^ @keyword.control.import
          ^ @namespace
            ^ @namespace

structure C {
^^^^^^^^^ @keyword.storage.type
          ^ @type
    @pattern(#re "\d+")
    ^^^^^^^^ @attribute
             ^^^ @string.special
                 ^ @string
                  ^^ @constant.character.escape
                    ^ @operator
                     ^ @string
    1. d: String
    ^ @constant.numeric.integer
       ^ @variable.other.member
          ^^^^^^ @type
    2. $e
    ^ @constant.numeric.integer
        ^ @variable.other.member
    f: [String]
    ^ @variable.other.member
        ^^^^^^ @type
    g: {String: [Integer]} = {}
    ^ @variable.other.member
        ^^^^^^ @type
                 ^^^^^^^ @type
                           ^ @operator
}
