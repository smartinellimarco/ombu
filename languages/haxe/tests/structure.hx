import a.B;
^ @fold +1
import a.C;

// d
^^^^ @comment.around
^^^^ @comment.inside
class E {
^ @class.around +5
^ @definition.class +5
      ^ @name
        ^ @class.inside +5
        ^ @fold +5
  var f:Int;
  ^^^^^^^^^^ @definition.field
      ^ @name
  function g(h:Int, i:Int) {
  ^ @definition.method +2
  ^ @function.around +2
           ^ @name
             ^^^^^ @parameter.inside
             ^^^^^^ @parameter.around
                    ^^^^^ @parameter.around
                    ^^^^^ @parameter.inside
                           ^ @fold +2
                           ^ @function.inside +2
    j(h, [1, 2]);
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
  }
}
