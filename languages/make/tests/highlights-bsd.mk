.include "../a.mk"
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^ @string.special.path
A != uname
^ @variable
  ^^ @operator
     ^^^^^ @function
.if !defined(A) && ${A:Mb*:S/c/d/g} != "e" || (exists(${B}/f) && ${C} >= 5)
^^^ @keyword.control.conditional
    ^ @operator
     ^^^^^^^ @function.builtin
             ^ @variable
                ^^ @operator
                     ^ @variable
                       ^^^ @string.regexp
                           ^^^^^^^ @string.regexp
                                    ^^ @operator
                                       ^^^ @string
                                           ^^ @operator
                                                        ^ @variable
                                                              ^^ @operator
                                                                   ^ @variable
                                                                      ^^ @operator
                                                                         ^ @string
. for i j in ${A:tl} g
^^^^^ @keyword.control.repeat
      ^ @variable
        ^ @variable
          ^^ @keyword.control.repeat
               ^ @variable
                 ^^ @string.regexp
                     ^ @string
b ! c ${.ALLSRC}
^ @function
    ^ @string.special.path
        ^^^^^^^ @variable.builtin
	d ${i:@v@e ${v}@}
 ^ @function
     ^ @variable
       ^^^^^ @string.regexp
              ^ @variable
                ^ @string.regexp
. endfor
^^^^^^^^ @keyword.control.repeat
.elif make(clean)
^^^^^ @keyword.control.conditional
      ^^^^ @function.builtin
           ^^^^^ @function
.  undef A
^^^^^^^^ @keyword
         ^ @variable
.else
^^^^^ @keyword.control.conditional
.  error f
^^^^^^^^ @keyword
         ^ @string
.endif
^^^^^^ @keyword.control.conditional
.BEGIN:
^^^^^^ @constant.builtin
.ifdef A
^^^^^^ @keyword.control.conditional
       ^ @variable
	d
 ^ @function
.endif
^^^^^^ @keyword.control.conditional
