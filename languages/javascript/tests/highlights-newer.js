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
import defer, { c } from "c";
^^^^^^ @keyword.control.import
       ^^^^^ @variable
                ^ @variable
                    ^^^^ @keyword.control.import
                         ^^^ @string
const d = await import.source("e");
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^^ @keyword.control
                ^^^^^^ @keyword.control.import
                       ^^^^^^ @keyword.control.import
                              ^^^ @string
for (await using f of g) {}
^^^ @keyword.control.repeat
     ^^^^^ @keyword.control
           ^^^^^ @keyword.storage.type
                 ^ @variable
                   ^^ @keyword.control.repeat
                      ^ @variable
await using(h);
^^^^^ @keyword.control
      ^^^^^ @function
            ^ @variable
class I {
^^^^^ @keyword.storage.type
      ^ @type
  static accessor #j = 1;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^ @keyword.storage.modifier
                  ^^ @variable.other.member.private
                     ^ @operator
                       ^ @constant.numeric.integer
  accessor k;
  ^^^^^^^^ @keyword.storage.modifier
           ^ @variable.other.member
  accessor = 2;
  ^^^^^^^^ @variable.other.member
           ^ @operator
             ^ @constant.numeric.integer
}
