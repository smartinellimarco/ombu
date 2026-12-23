#!/usr/bin/env node
^^^^^^^^^^^^^^^^^^^ @keyword.directive
"use strict";
^^^^^^^^^^^^ @keyword.directive
import a, { b as c } from "a";
^^^^^^ @keyword.control.import
       ^ @variable
            ^ @variable
              ^^ @keyword.control.import
                 ^ @variable
                     ^^^^ @keyword.control.import
import * as ns from "b";
^^^^^^ @keyword.control.import
            ^^ @namespace
export default class A extends B {
^^^^^^ @keyword.control.import
       ^^^^^^^ @keyword.control.import
               ^^^^^ @keyword.storage.type
                     ^ @type
                       ^^^^^^^ @keyword
                               ^ @type
  static #x = 1;
  ^^^^^^ @keyword.storage.modifier
         ^^ @variable.other.member.private
              ^ @constant.numeric.integer
  go = async (p, { q, r: s = 1.5 }, ...rest) => p + q * s - rest;
  ^^ @function.method
       ^^^^^ @keyword
              ^ @variable.parameter
                   ^ @variable.parameter
                         ^ @variable.parameter
                             ^^^ @constant.numeric.float
                                       ^^^^ @variable.parameter
                                                ^ @variable.parameter
                                                    ^ @variable.parameter
                                                        ^ @variable.parameter
                                                            ^^^^ @variable.parameter
  get size() { return this.#x; }
  ^^^ @keyword.storage.modifier
      ^^^^ @function.method
               ^^^^^^ @keyword.control.return
                      ^^^^ @variable.builtin
                           ^^ @variable.other.member.private
  constructor() { super(0x1E, 10n, 1e3); }
  ^^^^^^^^^^^ @constructor
                  ^^^^^ @variable.builtin
                        ^^^^ @constant.numeric.integer
                              ^^^ @constant.numeric.integer
                                   ^^^ @constant.numeric.float
}
const MAX = 10, f = x => x;
^^^^^ @keyword.storage.type
      ^^^ @constant
            ^^ @constant.numeric.integer
                ^ @function
                    ^ @variable.parameter
                         ^ @variable.parameter
let v = new Foo(MAX, undefined, NaN), w = await fetch("a\n");
^^^ @keyword.storage.type
    ^ @variable
        ^^^ @keyword.operator
            ^^^ @constructor
                ^^^ @constant
                     ^^^^^^^^^ @constant.builtin
                                ^^^ @constant.builtin
                                      ^ @variable
                                          ^^^^^ @keyword.control
                                                ^^^^^ @function.builtin
                                                        ^^ @constant.character.escape
function* gen(cb) { yield cb(v); [1].map(cb).filter(f); }
^^^^^^^^ @keyword.function
          ^^^ @function
              ^^ @variable.parameter
                    ^^^^^ @keyword.control.return
                          ^^ @function
                             ^ @variable
                                     ^^^ @function.method
                                         ^^ @variable.parameter
                                             ^^^^^^ @function.method
                                                    ^ @function
for (const k of v) { if (k instanceof Map) break; else continue; }
^^^ @keyword.control.repeat
     ^^^^^ @keyword.storage.type
           ^ @variable
             ^^ @keyword.control.repeat
                ^ @variable
                     ^^ @keyword.control.conditional
                         ^ @variable
                           ^^^^^^^^^^ @keyword.operator
                                      ^^^ @type.builtin
                                           ^^^^^ @keyword.control.repeat
                                                       ^^^^^^^^ @keyword.control.repeat
switch (v) { case 1: default: }
^^^^^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
                     ^^^^^^^ @keyword.control.conditional
try { throw Error("x") } catch (e) { console.log(e, `a ${v}`) } finally {}
^^^ @keyword.control.exception
      ^^^^^ @keyword.control.exception
            ^^^^^ @type.builtin
                         ^^^^^ @keyword.control.exception
                                ^ @variable
                                     ^^^^^^^ @variable.builtin
                                             ^^^ @function.method
                                                 ^ @variable
                                                       ^^ @punctuation.special
                                                         ^ @variable
                                                          ^ @punctuation.special
                                                                ^^^^^^^ @keyword.control.exception
ns.call(typeof v, { key: v, short, m() {}, "k": /a+/g });
^^ @namespace
   ^^^^ @function.method
        ^^^^^^ @keyword.operator
                    ^^^ @variable.other.member
                            ^^^^^ @variable.other.member
                                   ^ @function.method
                                                  ^ @string.regexp
                                                    ^ @constant.character
outer: do {} while (v ? true : null);
^^^^^ @label
             ^^^^^ @keyword.control.repeat
                    ^ @variable
                      ^ @operator
                        ^^^^ @constant.builtin.boolean
                             ^ @operator
                               ^^^^ @constant.builtin
@dec class C {}
^ @attribute
 ^^^ @attribute
// one
   ^^^ @comment.line
/* two */
   ^^^ @comment.block
/** three */
    ^^^^^ @comment.block.documentation
<a href="b" on={x}>&amp;<Foo.Bar /></a>;
 ^ @tag
   ^^^^ @attribute
                ^ @variable
                         ^^^ @type
                             ^^^ @constructor
