# a
^^^ @comment.around
^^^ @comment.inside
class A:
^ @class.around +2
^ @definition.class +2
^ @fold +2
      ^ @name
        ^ @class.inside +2
	func b(c, d):
 ^ @definition.function +1
 ^ @definition.method +1
 ^ @fold +1
 ^ @function.around +1
      ^ @name
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
              ^ @function.inside +1
		e(c, [1, 2])
    ^ @parameter.inside
    ^^ @parameter.around
       ^^^^^^ @parameter.around
       ^^^^^^ @parameter.inside
        ^ @entry.inside
        ^^ @entry.around
           ^ @entry.around
           ^ @entry.inside

enum F { G }
^^^^^^^^^^^^ @definition.enum
     ^ @name
         ^ @entry.around
         ^ @entry.inside

#region a b
^ @fold +2
var region_a = 1
^^^^^^^^^^^^^^^^ @definition.variable
    ^^^^^^^^ @name
#endregion
