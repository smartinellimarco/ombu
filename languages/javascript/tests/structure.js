// one
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
import a from "a";
^ @fold +1
import b from "b";

export class A extends B {
^ @class.around +20
       ^ @definition.class +20
       ^ @fold +20
             ^ @name
                         ^ @class.inside +20
                         ^ @fold +20
  go = () => {
  ^ @definition.method +2
  ^^ @name
       ^ @fold +2
       ^ @function.around +2
             ^ @fold +2
             ^ @function.inside +2
    return 1;
  };
  constructor(a, b) {
  ^ @fold +2
  ^ @function.around +2
              ^ @parameter.inside
              ^^ @parameter.around
                 ^ @parameter.around
                 ^ @parameter.inside
                    ^ @fold +2
                    ^ @function.inside +2
    super(a);
          ^ @parameter.around
          ^ @parameter.inside
  }
  run(a, b = 1) {
  ^ @definition.method +12
  ^ @fold +12
  ^ @function.around +12
  ^^^ @name
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^ @parameter.around
         ^^^^^ @parameter.inside
                ^ @fold +12
                ^ @function.inside +12
    if (a) {
    ^ @fold +10
           ^ @fold +5
      return [
             ^ @fold +3
        a,
        ^ @entry.around
        ^ @entry.inside
        { k: a, b },
        ^^^^^^^^^^^ @entry.around
        ^^^^^^^^^^^ @entry.inside
          ^^^^ @entry.around
             ^ @entry.inside
                ^ @entry.around
                ^ @entry.inside
      ];
    } else {
      ^ @fold +5
           ^ @fold +5
      switch (b) {
      ^ @fold +3
        case 1:
        ^ @fold +1
          break;
      }
    }
  }
}

export const LIMIT = 1;
             ^^^^^ @name
             ^^^^^^^^^ @definition.constant
const f = (x) => x + 1;
      ^ @name
      ^^^^^^^^^^^^^^^^ @definition.function
          ^^^^^^^^^^^^ @function.around
           ^ @parameter.around
           ^ @parameter.inside
                 ^^^^^ @function.inside
function g() {}
^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^ @function.around
         ^ @name
             ^^ @function.inside

it("does", () => {
^ @test.around +2
  ^ @fold +2
   ^^^^^^ @parameter.inside
   ^^^^^^^ @parameter.around
           ^ @fold +2
           ^ @function.around +2
           ^ @parameter.around +2
           ^ @parameter.inside +2
                 ^ @fold +2
                 ^ @function.inside +2
                 ^ @test.inside +2
  f(1, 2);
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
});
