export interface A<T> {
^ @class.around +3
       ^ @definition.interface +3
       ^ @fold +3
                 ^ @name
                   ^ @parameter.around
                   ^ @parameter.inside
                      ^ @class.inside +3
  a: string;
  ^^^^^^^^^ @entry.around
     ^^^^^^ @entry.inside
  go(x: T): void;
  ^^ @name
  ^^^^^^^^^^^^^^ @definition.method
     ^^^^ @parameter.around
     ^^^^ @parameter.inside
}

enum Color {
^ @class.around +3
^ @definition.enum +3
^ @fold +3
     ^^^^^ @name
           ^ @class.inside +3
  Red,
  ^^^ @entry.around
  ^^^ @entry.inside
  Green = 1,
  ^^^^^^^^^ @entry.around
          ^ @entry.inside
}

type P =
^ @class.around +2
^ @definition.type +2
^ @fold +2
     ^ @name
  | A
  ^ @class.inside +1
  ^ @fold +1
  | B;

namespace N {
^ @definition.module +5
^ @fold +5
          ^ @name
            ^ @fold +5
  export abstract class C<T, U> {
  ^ @class.around +3
         ^ @definition.class +3
         ^ @fold +3
                        ^ @name
                          ^ @parameter.inside
                          ^^ @parameter.around
                             ^ @parameter.around
                             ^ @parameter.inside
                                ^ @class.inside +3
                                ^ @fold +3
    private x: Map<T, U>;
                   ^ @parameter.inside
                   ^^ @parameter.around
                      ^ @parameter.around
                      ^ @parameter.inside
    abstract go(): void;
    ^^^^^^^^^^^^^^^^^^^ @definition.method
             ^^ @name
  }
}
function f(a: [string, T]): void;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
         ^ @name
           ^^^^^^^^^^^^^^ @parameter.around
           ^^^^^^^^^^^^^^ @parameter.inside
               ^^^^^^ @entry.around
               ^^^^^^ @entry.inside
                       ^ @entry.around
                       ^ @entry.inside
