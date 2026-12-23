bring a;
^ @fold +1
bring b;
// c
^^^^ @comment.around
^^^^ @comment.inside
/// d
^^^^^ @comment.around
^^^^^ @comment.inside
struct E {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
  f: num;
  ^ @name
  ^^^^^^^ @class.inside
  ^^^^^^^ @definition.field
}
enum G { H, I }
^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^ @definition.enum
     ^ @name
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
interface J {
^ @class.around +2
^ @definition.interface +2
          ^ @name
            ^ @class.inside +2
            ^ @fold +2
  k(l: str): num;
  ^ @name
  ^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^ @function.around
    ^^^^^^ @parameter.around
    ^^^^^^ @parameter.inside
}
class M {
^ @class.around +8
^ @definition.class +8
      ^ @name
        ^ @class.inside +8
        ^ @fold +8
  n: str;
  ^ @name
  ^^^^^^^ @definition.field
  new(o: str) {
  ^ @definition.constructor +2
  ^ @function.around +2
  ^^^ @name
      ^^^^^^ @parameter.around
      ^^^^^^ @parameter.inside
              ^ @fold +2
              ^ @function.inside +2
    this.n = o;
  }
  p(q: num, r: num): num {
  ^ @name
  ^ @definition.method +2
  ^ @function.around +2
    ^^^^^^ @parameter.inside
    ^^^^^^^ @parameter.around
            ^^^^^^ @parameter.around
            ^^^^^^ @parameter.inside
                         ^ @fold +2
                         ^ @function.inside +2
    return s(q, r);
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
  }
}
let t = [1, 2];
^^^^^^^^^^^^^^^ @definition.variable
    ^ @name
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
let u = { v: 1, "w": 2 };
^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.variable
    ^ @name
          ^^^^^ @entry.around
             ^ @entry.inside
                ^^^^^^ @entry.around
                     ^ @entry.inside
let x = {
^ @definition.variable +3
    ^ @name
        ^ @fold +3
  "y" => 1,
  ^^^^^^^^^ @entry.around
         ^ @entry.inside
  "z" => 2
  ^^^^^^^^ @entry.around
         ^ @entry.inside
};
let aa = E { f: 1 };
^^^^^^^^^^^^^^^^^^^^ @definition.variable
    ^^ @name
             ^^^^ @entry.around
                ^ @entry.inside
let bb = (cc) => {
^ @definition.function +2
    ^^ @name
         ^ @function.around +2
          ^^ @parameter.around
          ^^ @parameter.inside
                 ^ @fold +2
                 ^ @function.inside +2
  return cc;
};
test "dd" {
^ @definition.function +2
^ @test.around +2
     ^^^^ @name
          ^ @fold +2
          ^ @test.inside +2
  bb(1);
     ^ @parameter.around
     ^ @parameter.inside
}
