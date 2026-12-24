import type { Props } from "a";
^^^^^^ @keyword.control.import
       ^^^^ @keyword.control.import
              ^^^^^ @type
                      ^^^^ @keyword.control.import
                           ^^^ @string
import * as ns from "b" with { type: "json" };
^^^^^^ @keyword.control.import
       ^ @operator
         ^^ @keyword.control.import
            ^^ @namespace
               ^^^^ @keyword.control.import
                    ^^^ @string
                        ^^^^ @keyword.control.import
                               ^^^^ @variable.other.member
                                     ^^^^^^ @string
const LIMIT = 10;
^^^^^ @keyword.storage.type
      ^^^^^ @constant
            ^ @operator
              ^^ @constant.numeric.integer
export function App({ list, title: t = 1 }: Props) {
^^^^^^ @keyword.control.import
       ^^^^^^^^ @keyword.function
                ^^^ @function
                      ^^^^ @variable.parameter
                            ^^^^^ @variable.other.member
                                   ^ @variable.parameter
                                     ^ @operator
                                       ^ @constant.numeric.integer
                                            ^^^^^ @type
  return t;
  ^^^^^^ @keyword.control.return
         ^ @variable.parameter
}
export component Card<T>(title: string, 'data-x' as id?: Array<T>) renders? Row @{
^^^^^^ @keyword.control.import
       ^^^^^^^^^ @keyword.function
                 ^^^^ @constructor
                      ^ @type.parameter
                         ^^^^^ @variable.parameter
                                ^^^^^^ @type.builtin
                                        ^^^^^^^^ @string
                                                 ^^ @keyword.operator
                                                    ^^ @variable.parameter
                                                         ^^^^^ @type.builtin
                                                               ^ @type.parameter
                                                                   ^^^^^^^^ @keyword
                                                                            ^^^ @type
  const { open, ...rest } = use(title);
  ^^^^^ @keyword.storage.type
          ^^^^ @variable
                ^^^ @operator
                   ^^^^ @variable
                          ^ @operator
                            ^^^ @function
                                ^^^^^ @variable.parameter
  const move = (e: Event) => ns.go(e.target, LIMIT);
  ^^^^^ @keyword.storage.type
        ^^^^ @function
             ^ @operator
                ^ @variable.parameter
                   ^^^^^ @type
                          ^^ @operator
                             ^^ @namespace
                                ^^ @function.method
                                   ^ @variable.parameter
                                     ^^^^^^ @variable.other.member
                                             ^^^^^ @constant
  <Menu.Item class="a" data-id={id} onClick={move} {...rest}>
   ^^^^ @variable
        ^^^^ @constructor
             ^^^^^ @attribute
                   ^^^ @string
                       ^^^^^^^ @attribute
                                ^^ @variable.parameter
                                    ^^^^^^^ @attribute
                                             ^^^^ @function
                                                    ^^^ @operator
                                                       ^^^^ @variable
    Some text
    @if (open && document.body) {
    ^^^ @keyword.control.conditional
         ^^^^ @variable
              ^^ @operator
                 ^^^^^^^^ @variable.builtin
                          ^^^^ @variable.other.member
      <b>{title.length}</b>
       ^ @tag
          ^^^^^ @variable.parameter
                ^^^^^^ @variable.other.member
                         ^ @tag
    } @else {
      ^^^^^ @keyword.control.conditional
      <my-row />
       ^^^^^^ @tag
    }
    @for (const row of list; index i; key row.id) {
    ^^^^ @keyword.control.repeat
          ^^^^^ @keyword.storage.type
                ^^^ @variable
                    ^^ @keyword.control.repeat
                       ^^^^ @variable
                             ^^^^^ @keyword.control.repeat
                                   ^ @variable
                                      ^^^ @keyword.control.repeat
                                          ^^^ @variable
                                              ^^ @variable.other.member
      <li>{i}</li>
       ^^ @tag
           ^ @variable
               ^^ @tag
    } @empty { <svg:g></svg:g> }
      ^^^^^^ @keyword.control.repeat
                ^^^ @tag
                    ^ @tag
                        ^^^ @tag
                            ^ @tag
    @switch (t) {
    ^^^^^^^ @keyword.control.conditional
             ^ @variable
      @case 1: { <i /> }
      ^^^^^ @keyword.control.conditional
            ^ @constant.numeric.integer
                  ^ @tag
      @default: { <></> }
      ^^^^^^^^ @keyword.control.conditional
    }
    @try { <A /> } @pending { <B /> } @catch (err, reset) { <C e={err} /> }
    ^^^^ @keyword.control.exception
            ^ @constructor
                   ^^^^^^^^ @keyword.control.exception
                               ^ @constructor
                                      ^^^^^^ @keyword.control.exception
                                              ^^^ @variable
                                                   ^^^^^ @variable
                                                             ^ @constructor
                                                               ^ @attribute
                                                                  ^^^ @variable
    <{tag} />
      ^^^ @variable
  </Menu.Item>
    ^^^^ @variable
         ^^^^ @constructor
  <style>.a { color: red }</style>
  ^^^^^^ @tag
          ^ @label
              ^^^^^ @variable.other.member
                     ^^^ @constant.builtin
                          ^^^^^^^^ @tag
}
