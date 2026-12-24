lappend tokens \; , ( ) @ \[ ] \\
^^^^^^^ @function.builtin
        ^^^^^^ @variable
               ^^ @constant.character.escape
                          ^^ @constant.character.escape
                               ^^ @constant.character.escape
set version [expr [string range $a 0 1].[string range $a 2 3]]
^^^ @keyword
    ^^^^^^^ @variable
             ^^^^ @function.builtin
                   ^^^^^^ @function.builtin
                                 ^ @variable
                                   ^ @constant.numeric
                                     ^ @constant.numeric
                                         ^^^^^^ @function.builtin
                                                       ^ @variable
                                                         ^ @constant.numeric
                                                           ^ @constant.numeric
argtype double {
^^^^^^^ @function
    if (Tcl_GetDoubleFromObj(interp, @@, &@A) != TCL_OK) return TCL_ERROR;
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string
}
proc Circle {this radius} Shape {$this} {
^^^^ @keyword.function
     ^^^^^^ @function
             ^^^^ @variable.parameter
                  ^^^^^^ @variable.parameter
                                 ^^^^^ @string
    puts $radius
    ^^^^ @function.builtin
          ^^^^^^ @variable.parameter
}
