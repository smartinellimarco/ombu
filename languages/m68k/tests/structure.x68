; It is one,
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
; and more
WIDTH   = 10
^^^^^ @name
^^^^^^^^^^^^ @definition.constant

WAIT    macro
^ @definition.macro +3
^ @fold +3
^ @function.around +3
^^^^ @name
        nop
^ @function.inside +1
        nop
        endm

Draw:
^^^^ @name
^^^^^ @definition.function
        WAIT    1,d0
                ^ @parameter.around
                ^ @parameter.inside
                  ^^ @parameter.around
                  ^^ @parameter.inside
.next:  rts

        ifd     WIDTH
^ @fold +6
        nop
        elseif  WIDTH = 1
^ @fold +1
        nop
        else
^ @fold +1
        nop
        endc

        rept    2
^ @fold +2
        nop
        endr
