import a.b
^ @fold +1
import a.c

enum Color {
^ @class.around +2
^ @definition.enum +2
     ^^^^^ @name
           ^ @class.inside +2
           ^ @fold +2
  RED, GREEN
  ^^^ @definition.constant
  ^^^ @entry.inside
  ^^^ @name
  ^^^^ @entry.around
       ^^^^^ @definition.constant
       ^^^^^ @entry.around
       ^^^^^ @entry.inside
       ^^^^^ @name
}

trait T {
^ @class.around +7
^ @definition.interface +7
      ^ @name
        ^ @class.inside +7
        ^ @fold +7
  int size = 1
  ^^^^^^^^^^^^ @definition.field
      ^^^^ @name

  T() { }
  ^ @name
  ^^^^^^^ @definition.method
  ^^^^^^^ @function.around
      ^^^ @function.inside
  void f(int a, b) {
  ^ @definition.method +2
  ^ @function.around +2
       ^ @name
         ^^^^^ @parameter.inside
         ^^^^^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
                   ^ @fold +2
                   ^ @function.inside +2
    g { x -> x }
      ^^^^^^^^^^ @function.around
      ^^^^^^^^^^ @function.inside
        ^ @parameter.around
        ^ @parameter.inside
  }
}

task copy(type: Copy) { }
^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
     ^^^^ @name
     ^^^^^^^^^^^^^^^^^^^^ @parameter.around
     ^^^^^^^^^^^^^^^^^^^^ @parameter.inside
          ^^^^^^^^^^ @parameter.around
          ^^^^^^^^^^ @parameter.inside
                      ^^^ @function.around
                      ^^^ @function.inside

stage('Build') {
^ @definition.function +2
      ^^^^^^^ @parameter.around
      ^^^^^^^ @parameter.inside
       ^^^^^ @name
               ^ @fold +2
               ^ @function.around +2
               ^ @function.inside +2
  sh 'make'
     ^^^^^^ @parameter.around
     ^^^^^^ @parameter.inside
}

def "adds two"() {
^ @definition.function +2
^ @function.around +2
^ @test.around +2
    ^^^^^^^^^^ @name
                 ^ @fold +2
                 ^ @function.inside +2
                 ^ @test.inside +2
  a + b
}

@Test
^ @definition.function +3
^ @function.around +3
^ @test.around +3
void adds() {
     ^^^^ @name
            ^ @fold +2
            ^ @function.inside +2
            ^ @test.inside +2
  1
}
