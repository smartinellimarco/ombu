cdef int a(int b, c):
^ @definition.function +1
^ @function.around +1
         ^ @name
          ^ @fold +1
           ^^^^^ @parameter.inside
           ^^^^^^ @parameter.around
                  ^ @parameter.around
                  ^ @parameter.inside
    return b
    ^^^^^^^^ @function.inside
cdef struct D:
     ^ @class.around +1
     ^ @definition.struct +1
     ^ @fold +1
            ^ @name
              ^ @class.inside +1
    int e
cdef class F:
     ^ @class.around +2
     ^ @definition.class +2
     ^ @fold +2
           ^ @name
    def g(self):
    ^ @class.inside +1
    ^ @definition.function +1
    ^ @fold +1
    ^ @function.around +1
        ^ @name
          ^^^^ @parameter.around
          ^^^^ @parameter.inside
        pass
        ^^^^ @function.inside
