# a
^^^ @comment.around
^^^ @comment.inside
module b {
^ @definition.module +5
^ @fold +5
       ^ @name
         ^ @fold +5
  type C {
  ^ @class.around +2
  ^ @definition.class +2
       ^ @name
         ^ @class.inside +2
         ^ @fold +2
    d: str;
    ^ @name
    ^^^^^^^ @definition.field
    ^^^^^^^ @entry.around
  }
  function e(f: str) -> str using (f);
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
           ^ @name
}
