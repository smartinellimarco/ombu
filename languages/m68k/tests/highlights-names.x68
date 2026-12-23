; Draws the stars
^^^^^^^^^^^^^^^^^ @comment.line
* and waits for the beam
^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
        include "hardware/custom.i"
        ^^^^^^^ @keyword.control.import
                ^^^^^^^^^^^^^^^^^^^ @string.special.path
        incbin  stars.raw,2
        ^^^^^^ @keyword.control.import
                ^^^^^^^^^ @string.special.path
                          ^ @constant.numeric.integer
        section code,code,chip
        ^^^^^^^ @keyword.directive
                ^^^^ @namespace
                     ^^^^ @type.builtin
                          ^^^^ @type.builtin
        xdef    DrawStars
        ^^^^ @keyword.directive
                ^^^^^^^^^ @variable
        opt     o+,nodebug
        ^^^ @keyword.directive
                ^^ @constant.builtin
                   ^^^^^^^ @constant.builtin

STARS   = 20
^^^^^ @constant
        ^ @operator
          ^^ @constant.numeric.integer
Height: equ     (STARS * 2 + 1)<<1
^^^^^^ @constant
        ^^^ @keyword.directive
                 ^^^^^ @constant
                       ^^ @operator
                         ^ @constant.numeric.integer
                           ^^ @operator
                             ^ @constant.numeric.integer
                               ^^ @operator
                                 ^ @constant.numeric.integer
Speed   set     3
^^^^^ @constant
        ^^^ @keyword.directive
                ^ @constant.numeric.integer
Speed   := Speed+1
^^^^^ @constant
        ^^ @operator
           ^^^^^ @constant
                ^ @operator
                 ^ @constant.numeric.integer
x       rs.w    1
^ @constant
        ^^ @keyword.directive
           ^ @type.builtin
                ^ @constant.numeric.integer
counter equr    d7
^^^^^^^ @constant
        ^^^^ @keyword.directive
                ^^ @variable.builtin
saved   reg     d0-d3/a0/a5-6
^^^^^ @constant
        ^^^ @keyword.directive
                ^^ @variable.builtin
                  ^ @operator
                   ^^ @variable.builtin
                      ^^ @variable.builtin
                         ^^ @variable.builtin
                           ^ @operator

WAIT    macro
^^^^ @function.macro
        ^^^^^ @keyword.directive
.w\@    btst    #6,\1
 ^ @label
  ^^ @variable.parameter
        ^^^^ @keyword.operator
                 ^ @constant.numeric.integer
                   ^^ @variable.parameter
        bne.s   .w\@
        ^^^ @keyword.operator
            ^ @type.builtin
                 ^ @label
                  ^^ @variable.parameter
        endm
        ^^^^ @keyword.directive

DrawStars::
^^^^^^^^^ @label
        movem.l saved,-(sp)
        ^^^^^ @keyword.operator
              ^ @type.builtin
                ^^^^^ @constant
                        ^^ @variable.builtin
        move.w  #STARS-1,counter
        ^^^^ @keyword.operator
             ^ @type.builtin
                 ^^^^^ @constant
                      ^ @operator
                       ^ @constant.numeric.integer
                         ^^^^^^^ @constant
        lea     Stars(pc),a0
        ^^^ @keyword.operator
                ^^^^^ @variable
                      ^^ @variable.builtin
                          ^^ @variable.builtin
        moveq   #%101,d0                the first plane
        ^^^^^ @keyword.operator
                 ^^^^ @constant.numeric.integer
                      ^^ @variable.builtin
                                        ^^^^^^^^^^^^^^^ @comment.line
.next:  move.w  (a0)+,4(a1,d0.w*2)
 ^^^^ @label
        ^^^^ @keyword.operator
             ^ @type.builtin
                 ^^ @variable.builtin
                      ^ @constant.numeric.integer
                        ^^ @variable.builtin
                           ^^ @variable.builtin
                              ^ @type.builtin
                                ^ @constant.numeric.integer
        move.w  ($dff006).l,d1
        ^^^^ @keyword.operator
             ^ @type.builtin
                 ^^^^^^^ @constant.numeric.integer
                          ^ @type.builtin
                            ^^ @variable.builtin
        fmove.x fp0,-(a7)
        ^^^^^ @keyword.operator
              ^ @type.builtin
                ^^^ @variable.builtin
                      ^^ @variable.builtin
        jsr     -30(a6)
        ^^^ @keyword.operator
                ^ @operator
                 ^^ @constant.numeric.integer
                    ^^ @variable.builtin
        bsr     Wait
        ^^^ @keyword.operator
                ^^^^ @function
        dbra    counter,.next
        ^^^^ @keyword.operator
                ^^^^^^^ @constant
                         ^^^^ @label
        WAIT    $bfe001,<a,1>
        ^^^^ @function.macro
                ^^^^^^^ @constant.numeric.integer
                         ^ @variable
                           ^ @constant.numeric.integer
        tst.w   (Speed-1)*2(a0)
        ^^^ @keyword.operator
            ^ @type.builtin
                 ^^^^^ @constant
                      ^ @operator
                       ^ @constant.numeric.integer
                         ^ @operator
                          ^ @constant.numeric.integer
                            ^^ @variable.builtin
        rts
        ^^^ @keyword.operator

        ifne    abs(Speed-4) > 1
        ^^^^ @keyword.control.conditional
                ^^^ @function
                    ^^^^^ @constant
                         ^ @operator
                          ^ @constant.numeric.integer
                             ^^ @operator
                               ^ @constant.numeric.integer
        printt  "it is \{Speed}"
        ^^^^^^ @keyword.directive
                ^^^^^^^ @string
                       ^^^^^^^^ @variable.parameter
                               ^ @string
        elsif   Speed = @17
        ^^^^^ @keyword.control.conditional
                ^^^^^ @constant
                      ^^ @operator
                        ^^^ @constant.numeric.integer
        fail
        ^^^^ @keyword.directive
        else
        ^^^^ @keyword.control.conditional
        echo    'slow'
        ^^^^ @keyword.directive
                ^^^^^^ @string
        endc
        ^^^^ @keyword.control.conditional

        iif     STARS=1 nop
        ^^^ @keyword.control.conditional
                ^^^^^ @constant
                     ^ @operator
                      ^ @constant.numeric.integer
                        ^^^ @keyword.operator
        rept    4
        ^^^^ @keyword.control.repeat
                ^ @constant.numeric.integer
        dc.b    REPTN,"a""b\n",1.5
        ^^ @keyword.directive
           ^ @type.builtin
                ^^^^^ @variable.builtin
                      ^^^^^^^^ @string
                               ^^^ @constant.numeric.float
        endr
        ^^^^ @keyword.control.repeat
Stars:  ds.w    STARS*2
^^^^^ @label
        ^^ @keyword.directive
           ^ @type.builtin
                ^^^^^ @constant
                     ^ @operator
                      ^ @constant.numeric.integer
        blk.b   10,0
        ^^^ @keyword.directive
            ^ @type.builtin
                ^^ @constant.numeric.integer
                   ^ @constant.numeric.integer
