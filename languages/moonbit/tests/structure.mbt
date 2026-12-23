// a
^^^^ @comment.around
^^^^ @comment.inside
struct B { c : Int }
^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
           ^^^^^^^ @class.inside
fn d(e : Int, f : Int) -> Int { g(1, [2, 3]) }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
   ^ @name
     ^^^^^^^ @parameter.inside
     ^^^^^^^^ @parameter.around
              ^^^^^^^ @parameter.around
              ^^^^^^^ @parameter.inside
                                ^^^^^^^^^^^^ @function.inside
                                  ^ @parameter.inside
                                  ^^ @parameter.around
                                     ^^^^^^ @parameter.around
                                     ^^^^^^ @parameter.inside
                                      ^ @entry.inside
                                      ^^ @entry.around
                                         ^ @entry.around
                                         ^ @entry.inside
test "h" { i(1) }
^^^^^^^^^^^^^^^^^ @test.around
           ^^^^ @test.inside
             ^ @parameter.around
             ^ @parameter.inside
