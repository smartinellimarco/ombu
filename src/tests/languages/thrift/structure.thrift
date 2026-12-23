// a
^^^^ @comment.around
^^^^ @comment.inside
struct B {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
  1: string c = "d"
  ^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^ @entry.around
}
service E {
^ @class.around +2
^ @definition.interface +2
^ @fold +2
        ^ @name
  void f(1: i32 g, 2: i32 h)
  ^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
       ^ @name
         ^^^^^^^^^ @parameter.around
         ^^^^^^^^^ @parameter.inside
                   ^^^^^^^^ @parameter.around
                   ^^^^^^^^ @parameter.inside
}
