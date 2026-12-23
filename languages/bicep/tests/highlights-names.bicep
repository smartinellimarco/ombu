// c
^^^^ @comment.line
targetScope = 'resourceGroup'
^^^^^^^^^^^ @keyword
            ^ @operator
              ^^^^^^^^^^^^^^^ @string
import * as foo from 'bar.bicep'
^^^^^^ @keyword.control.import
       ^ @operator
         ^^ @keyword.control.import
            ^^^ @namespace
                ^^^^ @keyword.control.import
                     ^^^^^^^^^^^ @string.special.path
@description('d')
^ @attribute
 ^^^^^^^^^^^ @attribute
param name string = 'x${name}y'
^^^^^ @keyword.storage.type
      ^^^^ @variable.parameter
           ^^^^^^ @type.builtin
                      ^^ @punctuation.special
                        ^^^^ @variable.parameter
                            ^ @punctuation.special
param n int?
           ^ @punctuation.special
var v = { a: 1, 'b': [true, null] }
^^^ @keyword.storage.type
    ^ @variable
          ^ @variable.other.member
             ^ @constant.numeric.integer
                ^^^ @variable.other.member
                      ^^^^ @constant.builtin.boolean
                            ^^^^ @constant.builtin
type t = 'a' | 'b'
^^^^ @keyword.storage.type
     ^ @type
             ^ @operator
func f(x string) string => toLower(x)
^^^^ @keyword.function
     ^ @function
       ^ @variable.parameter
                           ^^^^^^^ @function
                                   ^ @variable.parameter
resource st 'Microsoft.Storage/storageAccounts@2021-02-01' existing = if (n > 1) {
^^^^^^^^ @keyword.storage.type
         ^^ @variable
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @type
                                                           ^^^^^^^^ @keyword.storage.modifier
                                                                      ^^ @keyword.control.conditional
                                                                            ^ @operator
  name: n == 1 ? 'a' : 'b'
               ^ @operator
                     ^ @operator
}
module m './m.bicep' = [for i in range(0, 3): { name: i }]
^^^^^^ @keyword.storage.type
       ^ @namespace
         ^^^^^^^^^^^ @string.special.path
                        ^^^ @keyword.control.repeat
                            ^ @variable
                              ^^ @keyword.control.repeat
                                 ^^^^^ @function
output o string = st.properties.x
^^^^^^ @keyword.storage.type
       ^ @variable
                  ^^ @variable
                     ^^^^^^^^^^ @variable.other.member
