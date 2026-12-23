// a
^^^^ @comment.around
^^^^ @comment.inside
class B<int c, int d> {
^ @class.around +2
^ @definition.class +2
      ^ @name
        ^^^^^ @parameter.inside
        ^^^^^^ @parameter.around
               ^^^^^ @parameter.around
               ^^^^^ @parameter.inside
                      ^ @class.inside +2
                      ^ @fold +2
  int e = 1;
  ^^^^^^^^^^ @entry.around
          ^ @entry.inside
}
def f : B<1, 2>;
^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^ @definition.constant
    ^ @name
               ^ @class.inside
