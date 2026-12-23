import os
^ @fold +1
import sys

# one
^ @comment.around +1
^ @fold +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
class A(Base):
^ @class.around +12
^ @definition.class +12
^ @fold +12
      ^ @name
        ^^^^ @parameter.around
        ^^^^ @parameter.inside
    """Doc
    ^ @fold +1
    ^ @class.inside +11
    more"""

    @property
    ^ @function.around +2
    def size(self):
    ^ @definition.function +1
    ^ @fold +1
        ^^^^ @name
             ^^^^ @parameter.around
             ^^^^ @parameter.inside
        return self._size
        ^^^^^^^^^^^^^^^^^ @function.inside

    def add(self, a, b=1):
    ^ @definition.function +4
    ^ @fold +4
    ^ @function.around +4
        ^^^ @name
            ^^^^ @parameter.inside
            ^^^^^ @parameter.around
                  ^ @parameter.inside
                  ^^ @parameter.around
                     ^^^ @parameter.around
                     ^^^ @parameter.inside
        if a:
        ^ @fold +3
        ^ @function.inside +3
            return {"k": a, 2: b}
                    ^^^^^^ @entry.around
                         ^ @entry.inside
                            ^^^^ @entry.around
                               ^ @entry.inside
        else:
        ^ @fold +1
            pass

f = lambda x: x + 1
^ @name
^^^^^^^^^^^^^^^^^^^ @definition.constant
    ^^^^^^^^^^^^^^^ @function.around
           ^ @parameter.around
           ^ @parameter.inside
              ^^^^^ @function.inside

@decorated
^ @class.around +2
class B:
^ @definition.class +1
^ @fold +1
      ^ @name
    pass
    ^^^^ @class.inside

def test_add():
^ @definition.function +1
^ @fold +1
^ @function.around +1
^ @test.around +1
    ^^^^^^^^ @name
    call(1, k=[1, 2])
    ^^^^^^^^^^^^^^^^^ @function.inside
    ^^^^^^^^^^^^^^^^^ @test.inside
         ^ @parameter.inside
         ^^ @parameter.around
            ^^^^^^^^ @parameter.around
            ^^^^^^^^ @parameter.inside
               ^ @entry.around
                  ^ @entry.around
