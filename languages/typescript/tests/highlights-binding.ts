type A = `b\`${C}`;
^^^^ @keyword.storage.type
     ^ @type
       ^ @operator
         ^^ @string
           ^^ @constant.character.escape
               ^ @type
                 ^ @string
let d = !e!.f && g as H;
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @operator
         ^ @variable
          ^ @operator
            ^ @variable.other.member
              ^^ @operator
                 ^ @variable
                   ^^ @keyword.operator
                      ^ @type
type I = keyof readonly J[];
^^^^ @keyword.storage.type
     ^ @type
       ^ @operator
         ^^^^^ @keyword.operator
               ^^^^^^^^ @keyword.storage.modifier
                        ^ @type
import "k" with { type: "json" };
^^^^^^ @keyword.control.import
       ^^^ @string
           ^^^^ @keyword.control.import
                  ^^^^ @variable.other.member
                        ^^^^^^ @string
