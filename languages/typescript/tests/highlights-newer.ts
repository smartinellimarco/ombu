import defer * as a from "a";
^^^^^^ @keyword.control.import
       ^^^^^ @keyword.control.import
             ^ @operator
               ^^ @keyword.control.import
                  ^ @namespace
                    ^^^^ @keyword.control.import
                         ^^^ @string
import source b from "b";
^^^^^^ @keyword.control.import
       ^^^^^^ @keyword.control.import
              ^ @variable
                ^^^^ @keyword.control.import
                     ^^^ @string
import defer, { type type as c } from "c";
^^^^^^ @keyword.control.import
       ^^^^^ @variable
                ^^^^ @keyword.control.import
                     ^^^^ @variable
                          ^^ @keyword.control.import
                             ^ @variable
                                 ^^^^ @keyword.control.import
                                      ^^^ @string
export type * from "d";
^^^^^^ @keyword.control.import
       ^^^^ @keyword.control.import
            ^ @operator
              ^^^^ @keyword.control.import
                   ^^^ @string
export { type, type d as default } from "e";
^^^^^^ @keyword.control.import
         ^^^^ @variable
               ^^^^ @keyword.control.import
                    ^ @variable
                      ^^ @keyword.control.import
                         ^^^^^^^ @variable
                                   ^^^^ @keyword.control.import
                                        ^^^ @string
const e = await import.defer("f");
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^^ @keyword.control
                ^^^^^^ @keyword.control.import
                       ^^^^^ @keyword.control.import
                             ^^^ @string
for (using f of g) {}
^^^ @keyword.control.repeat
     ^^^^^ @keyword.storage.type
           ^ @variable
             ^^ @keyword.control.repeat
                ^ @variable
for await (await using f of g) {}
^^^ @keyword.control.repeat
    ^^^^^ @keyword.control
           ^^^^^ @keyword.control
                 ^^^^^ @keyword.storage.type
                       ^ @variable
                         ^^ @keyword.control.repeat
                            ^ @variable
{
  using h = i(), j: K = l;
  ^^^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^ @function
                 ^ @variable
                    ^ @type
                      ^ @operator
                        ^ @variable
  await using m = n;
  ^^^^^ @keyword.control
        ^^^^^ @keyword.storage.type
              ^ @variable
                ^ @operator
                  ^ @variable
  using[o] = using.p;
  ^^^^^ @variable
        ^ @variable
           ^ @operator
             ^^^^^ @variable
                   ^ @variable.other.member
}
class Q<const R, in S, out T, in out U> extends V {
^^^^^ @keyword.storage.type
      ^ @type
        ^^^^^ @keyword.storage.modifier
              ^ @type.parameter
                 ^^ @keyword.storage.modifier
                    ^ @type.parameter
                       ^^^ @keyword.storage.modifier
                           ^ @type.parameter
                              ^^ @keyword.storage.modifier
                                 ^^^ @keyword.storage.modifier
                                     ^ @type.parameter
                                        ^^^^^^^ @keyword
                                                ^ @type
  static accessor a = 1;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^ @keyword.storage.modifier
                  ^ @variable.other.member
                    ^ @operator
                      ^ @constant.numeric.integer
  @b() protected override readonly accessor c?: D;
  ^^ @attribute
       ^^^^^^^^^ @keyword.storage.modifier
                 ^^^^^^^^ @keyword.storage.modifier
                          ^^^^^^^^ @keyword.storage.modifier
                                   ^^^^^^^^ @keyword.storage.modifier
                                            ^ @variable.other.member
                                                ^ @type
  abstract static declare e: F;
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^^^ @keyword.storage.modifier
                  ^^^^^^^ @keyword
                          ^ @variable.other.member
                             ^ @type
  static readonly [g: string]: H;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^ @keyword.storage.modifier
                   ^ @variable.parameter
                      ^^^^^^ @type.builtin
                               ^ @type
  accessor;
  ^^^^^^^^ @variable.other.member
  readonly = 2;
  ^^^^^^^^ @variable.other.member
           ^ @operator
             ^ @constant.numeric.integer
  static async *i() {}
  ^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword
               ^ @operator
                ^ @function.method
}
let r: import("s").T<U>;
^^^ @keyword.storage.type
    ^ @variable
       ^^^^^^ @keyword.control.import
              ^^^ @string
                   ^ @variable.other.member
                     ^ @type
