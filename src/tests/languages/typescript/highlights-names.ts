import type { A } from "a";
^^^^^^ @keyword.control.import
       ^^^^ @keyword.control.import
              ^ @type
declare global { }
^^^^^^^ @keyword
        ^^^^^^ @namespace
namespace N { export type P<T> = { [K in keyof T]?: T[K] }; }
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
              ^^^^^^ @keyword.control.import
                     ^^^^ @keyword.storage.type
                          ^ @type
                            ^ @type.parameter
                                    ^ @type.parameter
                                         ^^^^^ @keyword.operator
                                               ^ @type.parameter
                                                 ^ @punctuation.special
                                                    ^ @type.parameter
                                                      ^ @type.parameter
enum Color { Red, Green = 1 }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
                  ^^^^^ @type.enum.variant
interface I extends J { a?: string; go(x: number): void; cb: () => void; readonly b: Array<I>; }
^^^^^^^^^ @keyword.storage.type
          ^ @type
            ^^^^^^^ @keyword
                    ^ @type
                        ^ @variable.other.member
                         ^ @punctuation.special
                            ^^^^^^ @type.builtin
                                    ^^ @function.method
                                       ^ @variable.parameter
                                          ^^^^^^ @type.builtin
                                                         ^^ @function.method
                                                                         ^^^^^^^^ @keyword.storage.modifier
                                                                                     ^^^^^ @type.builtin
                                                                                           ^ @type
abstract class C<T> extends D implements I { private x!: T; constructor(public y: T) { super(); } }
^^^^^^^^ @keyword.storage.modifier
               ^ @type
                 ^ @type.parameter
                            ^ @type
                              ^^^^^^^^^^ @keyword
                                         ^ @type
                                             ^^^^^^^ @keyword.storage.modifier
                                                     ^ @variable.other.member
                                                      ^ @punctuation.special
                                                         ^ @type.parameter
                                                            ^^^^^^^^^^^ @constructor
                                                                        ^^^^^^ @keyword.storage.modifier
                                                                               ^ @variable.parameter
                                                                                  ^ @type.parameter
function isA(v: unknown): v is A { return v as A && (v satisfies A); }
         ^^^ @function
             ^ @variable.parameter
                ^^^^^^^ @type.builtin
                          ^ @variable.parameter
                            ^^ @keyword.operator
                               ^ @type
                                            ^^ @keyword.operator
                                               ^ @type
                                                       ^^^^^^^^^ @keyword.operator
                                                                 ^ @type
let z: T extends infer U ? U : `a${string}` = <any>y;
    ^ @variable
       ^ @type
                 ^^^^^ @keyword.operator
                         ^ @operator
                                 ^^ @punctuation.special
                                         ^ @punctuation.special
                                              ^ @punctuation.bracket
                                                  ^ @punctuation.bracket
function id<T>(a: T, b?: N.P): T { return a }
         ^^ @function
            ^ @type.parameter
               ^ @variable.parameter
                  ^ @type.parameter
                      ^ @punctuation.special
                           ^ @type
                               ^ @type.parameter
                                          ^ @variable.parameter
const c = [1] as const;
                 ^^^^^ @keyword.storage.modifier
