export * from "a" with { type: "json" };
^^^^^^ @keyword.control.import
       ^ @operator
         ^^^^ @keyword.control.import
              ^^^ @string
                  ^^^^ @keyword.control.import
                         ^^^^ @variable.other.member
                               ^^^^^^ @string
export { default as b } from "c" with { type: "json" };
^^^^^^ @keyword.control.import
         ^^^^^^^ @keyword.control.import
                 ^^ @keyword.control.import
                    ^ @variable
                        ^^^^ @keyword.control.import
                             ^^^ @string
                                 ^^^^ @keyword.control.import
                                        ^^^^ @variable.other.member
                                              ^^^^^^ @string
import "d" with { type: "css" };
^^^^^^ @keyword.control.import
       ^^^ @string
           ^^^^ @keyword.control.import
                  ^^^^ @variable.other.member
                        ^^^^^ @string
@(e.f)
^ @attribute
  ^ @variable
    ^ @variable.other.member
class G {
^^^^^ @keyword.storage.type
      ^ @type
  @h.#i j;
  ^ @attribute
   ^ @variable
     ^^ @variable.other.member.private
        ^ @variable.other.member
  @k.l(m) n() {}
  ^ @attribute
   ^ @variable
     ^ @attribute
       ^ @variable
          ^ @function.method
}
new O()?.(p);
^^^ @keyword.operator
    ^ @constructor
          ^ @variable
new Q().r.s;
^^^ @keyword.operator
    ^ @constructor
        ^ @variable.other.member
          ^ @variable.other.member
