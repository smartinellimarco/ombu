# a
^^^ @comment.around
^^^ @comment.inside
struct B {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
  c @0 :Int8;
  ^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^ @entry.inside
}
interface D {
^ @class.around +2
^ @definition.interface +2
^ @fold +2
          ^ @name
  e @0 (f :Text, g :Text) -> (h :Bool);
  ^ @name
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
        ^^^^^^^ @parameter.inside
        ^^^^^^^^ @parameter.around
                 ^^^^^^^ @parameter.around
                 ^^^^^^^ @parameter.inside
                              ^^^^^^^ @parameter.around
                              ^^^^^^^ @parameter.inside
}
