fn a(b: Int, c: Int) -> Int:
^ @definition.function +1
^ @fold +1
^ @function.around +1
   ^ @name
     ^^^^^^ @parameter.inside
     ^^^^^^^ @parameter.around
             ^^^^^^ @parameter.around
             ^^^^^^ @parameter.inside
    return b
    ^^^^^^^^ @function.inside
struct D:
^ @class.around +2
^ @definition.class +2
^ @fold +2
       ^ @name
    fn e(self):
    ^ @class.inside +1
    ^ @definition.function +1
    ^ @fold +1
    ^ @function.around +1
       ^ @name
         ^^^^ @parameter.around
         ^^^^ @parameter.inside
        pass
        ^^^^ @function.inside
