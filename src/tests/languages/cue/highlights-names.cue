package foo
^^^^^^^ @keyword.storage.type
        ^^^ @namespace
import "strings"
^^^^^^ @keyword.control.import
       ^^^^^^^^^ @string.special.path
#Def: { a: int | *1, b?: string, c!: >=0 & <10, [string]: _ }
^^^^ @type
    ^ @punctuation.delimiter
        ^ @variable.other.member
           ^^^ @type.builtin
               ^ @operator
                 ^ @operator
                  ^ @constant.numeric.integer
                     ^ @variable.other.member
                      ^ @operator
                                  ^ @operator
                                     ^^ @operator
                                         ^ @operator
                                                ^ @punctuation.bracket
                                                          ^ @constant.builtin
_hid: "x\(a) \n"
^^^^ @variable.other.member
        ^^ @punctuation.special
           ^ @punctuation.special
             ^^ @constant.character.escape
let y = 2
^^^ @keyword.storage.type
    ^ @variable
z: [1, 2.5, ...]
       ^^^ @constant.numeric.float
            ^^^ @operator
if a > 1 { b: true }
^^ @keyword.control.conditional
     ^ @operator
              ^^^^ @constant.builtin.boolean
for k, v in z { "\(k)": v }
^^^ @keyword.control.repeat
         ^^ @keyword.control.repeat
f: strings.ToUpper("a")
           ^^^^^^^ @function
                   ^^^ @string
g: null
   ^^^^ @constant.builtin
h: len(j.k)
   ^^^ @function.builtin
         ^ @variable.other.member
l: 10Ki
     ^^ @constant.numeric
m: n: _|_ @json("a")
      ^^^ @constant.builtin
          ^ @attribute
           ^^^^ @attribute
// note
^^^^^^^ @comment.line
