// a
^^^^ @comment.around
^^^^ @comment.inside
class B : C {
^ @class.around +4
^ @definition.class +4
^ @fold +4
      ^ @name
  void d (int e, F<G> f) {
  ^ @class.inside +2
  ^ @definition.method +2
  ^ @function.around +2
       ^ @name
          ^^^^^ @parameter.inside
          ^^^^^^ @parameter.around
                 ^^^^^^ @parameter.around
                 ^^^^^^ @parameter.inside
                   ^ @parameter.around
                   ^ @parameter.inside
                         ^ @fold +2
                         ^ @function.inside +2
    h (e, f);
       ^ @parameter.inside
       ^^ @parameter.around
          ^ @parameter.around
          ^ @parameter.inside
  }
}
enum I { J, K }
^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^ @definition.enum
     ^ @name
         ^ @entry.around
         ^ @entry.inside
            ^ @entry.around
            ^ @entry.inside
