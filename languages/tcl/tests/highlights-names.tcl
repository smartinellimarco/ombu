#!/usr/bin/tclsh
^^^^^^^^^^^^^^^^ @keyword.directive
# note
^^^^^^ @comment.line
package require Tcl
^^^^^^^ @keyword.control.import
proc foo {a {b 1} args} {
^^^^ @keyword.function
     ^^^ @function
          ^ @variable.parameter
               ^ @constant.numeric
    global g
    ^^^^^^ @keyword
           ^ @variable
    set x [expr {$a + $b * 2}]
    ^^^ @keyword
        ^ @variable
           ^^^^ @function.builtin
                 ^ @punctuation.special
                  ^ @variable.parameter
                    ^ @operator
                           ^ @constant.numeric
    set y(1) "s $x \n [bar]"
          ^ @constant.numeric
             ^^^ @string
                  ^ @string
                   ^^ @constant.character.escape
                       ^^^ @function
    if {$x > 1 && $y ne "a"} {
    ^^ @keyword.control.conditional
           ^ @operator
               ^^ @operator
                     ^^ @keyword.operator
        puts "hi"
        ^^^^ @function.builtin
    } elseif {$x == 2} {
      ^^^^^^ @keyword.control.conditional
        return -code error
        ^^^^^^ @keyword.control.return
               ^^^^^ @variable.parameter
    } else {
      ^^^^ @keyword.control.conditional
        break
        ^^^^^ @keyword.control.repeat
    }
    foreach i $list { incr i }
    ^^^^^^^ @keyword.control.repeat
            ^ @variable
                      ^^^^ @function.builtin
                           ^ @variable
    while {1} { continue }
    ^^^^^ @keyword.control.repeat
    try { error "x" } on error {m o} { } finally { }
    ^^^ @keyword.control.exception
          ^^^^^ @keyword.control.exception
                      ^^ @keyword.control.exception
                                         ^^^^^^^ @keyword.control.exception
    catch { foo } err
    ^^^^^ @keyword.control.exception
}
namespace eval ::ns {
^^^^^^^^^ @keyword.storage.type
          ^^^^ @keyword.storage.type
               ^^^^ @namespace
    variable z 1
    ^^^^^^^^ @keyword
             ^ @variable
}
set l {a b c}
      ^ @punctuation.bracket
switch $x { a { puts true } }
^^^^^^ @keyword.control.conditional
                     ^^^^ @constant.builtin.boolean
method {*}$argv; puts ${a b}
       ^^^ @operator
           ^^^^ @variable.builtin
               ^ @punctuation.delimiter
puts $arr(k)
          ^ @variable.other.member
