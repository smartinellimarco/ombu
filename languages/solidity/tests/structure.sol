// a
^^^^ @comment.around
^^^^ @comment.inside
contract B {
^ @class.around +4
^ @definition.class +4
         ^ @name
           ^ @class.inside +4
           ^ @fold +4
    function c(uint d, uint e) public {
    ^ @definition.function +2
    ^ @function.around +2
             ^ @name
               ^^^^^^ @parameter.inside
               ^^^^^^^ @parameter.around
                       ^^^^^^ @parameter.around
                       ^^^^^^ @parameter.inside
                                      ^ @fold +2
                                      ^ @function.inside +2
        f(d, e);
          ^ @parameter.inside
          ^^ @parameter.around
             ^ @parameter.around
             ^ @parameter.inside
    }
}
