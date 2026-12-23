import("a.lib");
^ @fold +1
import("b.lib");
/* c */
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
d(e, f) = e : g(f, 2)
^ @name
^ @definition.function +3
^ @fold +3
^ @function.around +3
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
          ^ @function.inside +3
                ^ @parameter.inside
                ^^ @parameter.around
                   ^ @parameter.around
                   ^ @parameter.inside
with {
     ^ @fold +2
  g(h, i) = h;
  ^^^^^^^^^^^ @function.around
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
            ^ @function.inside
};
j = environment {
^ @name
^ @definition.constant +2
^ @fold +2
                ^ @fold +2
  k = \(l).(l);
  ^^^^^^^^^^^^ @function.around
      ^^^^^^^^ @function.around
      ^^^^^^^^ @function.inside
        ^ @parameter.around
        ^ @parameter.inside
            ^ @function.inside
};
m = case {
^ @name
^ @definition.constant +2
^ @fold +2
^ @function.around +2
    ^ @fold +2
    ^ @function.inside +2
  (0) => n;
  ^^^^^^^^^ @entry.around
   ^ @parameter.around
   ^ @parameter.inside
         ^ @entry.inside
};
