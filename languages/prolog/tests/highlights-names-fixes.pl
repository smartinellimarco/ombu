#!/usr/bin/env swipl
^^^ @keyword.directive
   ^^^ @keyword.directive
      ^ @keyword.directive
       ^^^ @keyword.directive
           ^^^ @keyword.directive
               ^^^^^ @keyword.directive
:- module(shop, [price/2, (discount)/1, op(700, xfx, costs)]).
^^ @keyword.directive
   ^^^^^^ @keyword.directive
          ^^^^ @namespace
                 ^^^^^ @function
                      ^ @operator
                       ^ @constant.numeric.integer
                           ^^^^^^^^ @function
                                     ^ @constant.numeric.integer
                                        ^^ @function.builtin
                                           ^^^ @constant.numeric.integer
                                                ^^^ @string.special.symbol
                                                     ^^^^^ @string.special.symbol
:- autoload(library(lists), [member/2]).
   ^^^^^^^^ @keyword.control.import
            ^^^^^^^ @function
                    ^^^^^ @namespace
                             ^^^^^^ @function
:- multifile
   ^^^^^^^^^ @keyword.directive
    price/2,
    user:portray/1.
    ^^^^ @namespace
        ^ @operator
         ^^^^^^^ @function
:- dynamic stock/2.
   ^^^^^^^ @keyword.directive
           ^^^^^ @function
:- meta_predicate each(0, ?, :, +, -, ^).
   ^^^^^^^^^^^^^^ @keyword.directive
                  ^^^^ @function
                       ^ @constant.numeric.integer
                          ^ @string.special.symbol
                             ^ @string.special.symbol
                                ^ @string.special.symbol
                                   ^ @string.special.symbol
                                      ^ @string.special.symbol
:- initialization(main, main).
   ^^^^^^^^^^^^^^ @keyword.directive
                  ^^^^ @string.special.symbol

item costs Price :-
^^^^ @string.special.symbol
     ^^^^^ @keyword.operator
           ^^^^^ @variable
                 ^^ @operator
    lists:member(item-Price, [apple-1, pear-0x1F, plum-1 000 000]),
          ^^^^^^ @function.builtin
                     ^ @operator
                              ^^^^^ @string.special.symbol
                                       ^^^^ @string.special.symbol
                                            ^^^^ @constant.numeric.integer
                                                  ^^^^ @string.special.symbol
                                                         ^^^ @constant.numeric.integer
    \+ sold(item),
    ^^ @operator
       ^^^^ @function
    Price #>= 2 ** 3 mod 4,
          ^^^ @operator
                ^^ @operator
                   ^ @constant.numeric.integer
                     ^^^ @keyword.operator
                         ^ @constant.numeric.integer
    Price =\= 1.5e3.
          ^^^ @operator
              ^^^^^ @constant.numeric.float

total(Order, Total) :-
^^^^^ @function
      ^^^^^ @variable.parameter
             ^^^^^ @variable.parameter
    Total is Order.items.sum(price) + Order.'net weight',
          ^^ @keyword.operator
                   ^^^^^ @variable.other.member
                         ^^^ @function.method
                             ^^^^^ @string.special.symbol
                                    ^ @operator
                                            ^ @variable.other.member
                                             ^^^ @variable.other.member
                                                 ^^^^^^ @variable.other.member
    Order = order{items: [], fee: 1},
          ^ @operator
            ^^^^^ @type
                             ^^^ @variable.other.member
    Empty = _{},
    ^^^^^ @variable
            ^ @variable.builtin
    memberchk(0'a, [0''', 0'\n]).
    ^^^^^^^^^ @function.builtin
              ^^^ @constant.character
                    ^^^^ @constant.character
                          ^^^^ @constant.character

'odd % name'(X) --> "a \x41\ ""b""", [X], { X = '\'' }, !.
^ @function
 ^^^ @function
     ^ @function
       ^^^^ @function
             ^ @variable.parameter
                ^^^ @operator
                    ^^ @string
                       ^^^^^ @constant.character.escape
                             ^^ @constant.character.escape
                               ^ @string
                                  ^ @string
                                                ^ @string.special.symbol
                                                 ^^ @constant.character.escape
                                                        ^ @keyword.control

next(X), X > 1 => true.
^^^^ @function
           ^ @operator
               ^^ @operator
                  ^^^^ @constant.builtin.boolean
swap, [B, A] --> [A, B].
^^^^ @function
       ^ @variable
          ^ @variable
sum(-, +, - 1, a:-b, c|D, [e, f|G]).
^^^ @function
               ^ @function
                  ^ @function
                     ^ @string.special.symbol
                      ^ @operator
                       ^ @variable
                           ^ @string.special.symbol
                              ^ @string.special.symbol
                                ^ @variable
?- total(_, "abc" || Rest).
^^ @keyword.directive
            ^^^^^ @string
                  ^^ @operator
                     ^^^^ @variable
