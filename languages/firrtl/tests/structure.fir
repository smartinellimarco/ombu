FIRRTL version 4.0.0
circuit Store :
^ @definition.module +18
^ @fold +18
        ^^^^^ @name
  type Item = UInt<8>
  ^^^^^^^^^^^^^^^^^^^ @definition.type
       ^^^^ @name

  ; It is one,
  ^ @comment.around +1
  ^ @comment.inside +1
  ; and more
  module Store :
  ^ @class.around +8
  ^ @definition.class +8
  ^ @fold +8
         ^^^^^ @name
    input clock : Clock
    ^ @class.inside +7
    ^^^^^^^^^^^^^^^^^^^ @parameter.around
                  ^^^^^ @parameter.inside
    output out : { a : UInt<1>, b : UInt<2> }
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.around
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.inside
                   ^^^^^^^^^^^ @entry.around
                   ^^^^^^^^^^^ @entry.inside
                                ^^^^^^^^^^^ @entry.around
                                ^^^^^^^^^^^ @entry.inside

    connect out.a, add(clock, one)
                       ^^^^^ @parameter.around
                       ^^^^^ @parameter.inside
                              ^^^ @parameter.around
                              ^^^ @parameter.inside
    when full :
    ^ @fold +3
      skip
    else :
    ^ @fold +1
      skip

  layer Check, bind :
  ^^^^^^^^^^^^^^^^^^^ @definition.module
        ^^^^^ @name

  formal check of Store :
  ^ @definition.function +1
  ^ @fold +1
  ^ @test.around +1
         ^^^^^ @name
    bound = 20
    ^^^^^^^^^^ @test.inside
