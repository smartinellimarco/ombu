// a
^^^^ @comment.around
^^^^ @comment.inside
class A(val b: Int) {
^ @class.around +7
^ @definition.class +7
      ^ @name
        ^^^^^^^^^^ @parameter.around
        ^^^^^^^^^^ @parameter.inside
                    ^ @class.inside +7
                    ^ @fold +7
    val c = 1
    ^^^^^^^^^ @definition.constant
        ^ @name

    @Test
    ^ @definition.function +3
    ^ @definition.method +3
    ^ @function.around +3
    ^ @test.around +3
    fun d(e: Int, f: Int): Int {
        ^ @name
          ^^^^^^ @parameter.inside
          ^^^^^^^ @parameter.around
                  ^^^^^^ @parameter.around
                  ^^^^^^ @parameter.inside
                               ^ @fold +2
                               ^ @function.inside +2
                               ^ @test.inside +2
        return g(e, f)
                 ^ @parameter.inside
                 ^^ @parameter.around
                    ^ @parameter.around
                    ^ @parameter.inside
    }
}

enum class E {
^ @class.around +3
^ @definition.class +3
           ^ @name
             ^ @class.inside +3
             ^ @fold +3
    F,
    ^ @definition.constant
    ^ @entry.around
    ^ @entry.inside
    ^ @name
    G,
    ^ @definition.constant
    ^ @entry.around
    ^ @entry.inside
    ^ @name
}
