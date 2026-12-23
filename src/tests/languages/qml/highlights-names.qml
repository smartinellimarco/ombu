pragma Singleton
^^^^^^ @keyword.directive
       ^^^^^^^^^ @keyword.directive
import QtQuick 2.15 as Q
^^^^^^ @keyword.control.import
       ^^^^^^^ @namespace
               ^ @constant.numeric
                    ^^ @keyword.control.import
                       ^ @namespace
import "a.js" as A
       ^^^^^^ @string
@Deprecated { reason: "x" }
^^^^^^^^^^^ @attribute
Item {
^^^^ @type
    id: root
    ^^ @variable.other.member
      ^ @punctuation.delimiter
        ^^^^ @label
    enum State { On, Off = 2 }
    ^^^^ @keyword.storage.type
         ^^^^^ @type
                 ^^ @type.enum.variant
    property int count: 0
    ^^^^^^^^ @keyword.storage.type
             ^^^ @type.builtin
                 ^^^^^ @variable.other.member
                        ^ @constant.numeric.integer
    readonly property list<Item> xs: [Text {}]
    ^^^^^^^^ @keyword.storage.modifier
                      ^^^^ @type.builtin
                          ^ @punctuation.bracket
                           ^^^^ @type
                               ^ @punctuation.bracket
                                      ^^^^ @type
    required property var model
    ^^^^^^^^ @keyword.storage.modifier
                      ^^^ @type.builtin
    signal clicked(int x)
    ^^^^^^ @keyword.function
           ^^^^^^^ @function
                       ^ @variable.parameter
    component Tile: Rectangle { }
    ^^^^^^^^^ @keyword.storage.type
              ^^^^ @type
    anchors.fill: parent
    ^^^^^^^ @variable.other.member
            ^^^^ @variable.other.member
                  ^^^^^^ @variable.builtin
    font { bold: true }
    ^^^^ @variable.other.member
           ^^^^ @variable.other.member
                 ^^^^ @constant.builtin.boolean
    Behavior on x { }
    ^^^^^^^^ @type
             ^^ @keyword
                ^ @variable.other.member
    onClicked: { console.log(count); }
    ^^^^^^^^^ @function.method
                 ^^^^^^^ @variable.builtin
                         ^^^ @function.method
    width: count > 1 ? 2 : parent.width
                 ^ @operator
                     ^ @operator
                         ^ @operator
                                  ^^^^^ @variable.other.member
    function go(a: int) { let b = a; return b }
    ^^^^^^^^ @keyword.function
             ^^ @function
                ^ @variable.parameter
                   ^^^ @type.builtin
                          ^^^ @keyword.storage.type
                                  ^ @variable.parameter
                                     ^^^^^^ @keyword.control.return
}
// note
^^^^^^^ @comment.line
/* note */
^^^^^^^^^^ @comment.block
