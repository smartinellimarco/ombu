% note
^^^^^^ @comment.line
:- module(a, [foo/2]).
^^ @keyword.directive
   ^^^^^^ @keyword.directive
          ^ @namespace
              ^^^ @function
                 ^ @operator
                     ^ @punctuation.delimiter
:- use_module(library(lists)).
   ^^^^^^^^^^ @keyword.control.import
              ^^^^^^^ @function
                      ^^^^^ @namespace
/* b */
^^^^^^^ @comment.block
foo(X, Y) :- X > 1, !, Y is X + 2.5, \+ bar(X), format("a", [Y]).
^^^ @function
    ^ @variable.parameter
          ^^ @operator
             ^ @variable.parameter
               ^ @operator
                 ^ @constant.numeric.integer
                    ^ @keyword.control
                         ^^ @keyword.operator
                                ^^^ @constant.numeric.float
                                     ^^ @operator
                                        ^^^ @function
                                                ^^^^^^ @function.builtin
                                                       ^^^ @string
                                                             ^ @variable.parameter
foo(_, "s") :- ( a -> b ; c ).
    ^ @variable.builtin
                 ^ @string.special.symbol
                   ^^ @operator
                        ^ @operator
bar([H|T], 'q a').
    ^ @punctuation.bracket
      ^ @punctuation.delimiter
           ^^^^^ @string.special.symbol
x --> [a], y, {z}.
^ @function
  ^^^ @operator
           ^ @string.special.symbol
