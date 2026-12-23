# c
^^^ @comment.line
SUMMARY = "a ${PN}"
^^^^^^^ @variable
        ^ @operator
          ^^^ @string
             ^^ @punctuation.special
               ^^ @variable
                 ^ @punctuation.special
SRC_URI += "file://a.patch"
        ^^ @operator
require foo.inc
^^^^^^^ @keyword.control.import
        ^^^^^^^ @string.special.path
inherit cmake python3native
^^^^^^^ @keyword.control.import
        ^^^^^ @namespace
DEPENDS:append = " x"
       ^ @punctuation.delimiter
        ^^^^^^ @keyword.storage.modifier
FILES:${PN}-dev ?= "y"
      ^^ @punctuation.special
                ^^ @operator
X[doc] = "d"
  ^^^ @attribute
export Y = "1"
^^^^^^ @keyword.storage.modifier
PV := "${@bb.utils.contains('A', 1, True)}"
       ^^^ @punctuation.special
          ^^ @variable
             ^^^^^ @variable.other.member
                   ^^^^^^^^ @function.method
                            ^^^ @string
                                 ^ @constant.numeric.integer
                                    ^^^^ @constant.builtin.boolean
do_install() {
^^^^^^^^^^ @function
    install -d ${D}
}
python do_x () {
^^^^^^ @keyword.function
       ^^^^ @function
    bb.note("hi")
       ^^^^ @function.method
    if x and y:
    ^^ @keyword.control.conditional
         ^^^ @keyword.operator
        pass
        ^^^^ @keyword.control
}
def f(a):
^^^ @keyword.function
    ^ @function
      ^ @variable.parameter
    return a
    ^^^^^^ @keyword.control.return
           ^ @variable.parameter
addtask x after do_compile before do_install
^^^^^^^ @keyword
        ^ @function
          ^^^^^ @keyword
                ^^^^^^^^^^ @function
EXPORT_FUNCTIONS do_x
^^^^^^^^^^^^^^^^ @keyword
fakeroot do_y() {
^^^^^^^^ @keyword.storage.modifier
  true
}
unset Z
^^^^^ @keyword
