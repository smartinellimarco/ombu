// a
^^^^ @comment.around
^^^^ @comment.inside
class A {
^ @class.around +6
^ @definition.class +6
      ^ @name
        ^ @class.inside +6
        ^ @fold +6
  final b = 1;

  int c(int d, int e) {
  ^ @function.around +2
  ^^^^^^^^^^^^^^^^^^^ @definition.function
      ^ @name
        ^^^^^ @parameter.inside
        ^^^^^^ @parameter.around
               ^^^^^ @parameter.around
               ^^^^^ @parameter.inside
                      ^ @fold +2
                      ^ @function.inside +2
    return f(1, g: 2);
             ^ @parameter.inside
             ^^ @parameter.around
                ^^^^ @parameter.around
                   ^ @parameter.inside
  }
}

enum H { i, j }
^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^ @definition.enum
     ^ @name
       ^^^^^^^^ @class.inside
         ^ @definition.constant
         ^ @name
            ^ @definition.constant
            ^ @name
