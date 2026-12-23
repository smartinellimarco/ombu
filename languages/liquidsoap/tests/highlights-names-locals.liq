def play(~id:name, ~volume, song, (left, right), {title, by = singer}) =
^^^ @keyword.function
    ^^^^ @function
         ^ @operator
          ^^ @variable.parameter
             ^^^^ @variable.parameter
                    ^^^^^^ @variable.parameter
                            ^^^^ @variable.parameter
                                   ^^^^ @variable.parameter
                                         ^^^^^ @variable.parameter
                                                  ^^^^^ @variable.parameter
                                                         ^^ @variable.other.member
                                                            ^ @operator
                                                              ^^^^^^ @variable.parameter
  half = 2. + volume
  ^^^^ @variable
         ^^ @constant.numeric.float
            ^ @operator
  double = fun (x) -> x * half
  ^^^^^^ @function
           ^^^ @keyword.function
                ^ @variable.parameter
                   ^^ @operator
                        ^ @operator
  sources = list.map(double, [left, right, name, singer, title, id])
  ^^^^^^^ @variable
            ^^^^ @variable
                 ^^^ @function.method
  _ = play
  ^ @variable.builtin
  "a\n\"\x41 #{half}"
  ^^ @string
    ^^^^^^^^ @constant.character.escape
             ^^ @punctuation.special
                   ^ @punctuation.special
                    ^ @string
end
^^^ @keyword.function
song = play
^^^^ @variable
volume = song [1]
^^^^^^ @variable
               ^ @constant.numeric.integer
%ifdef volume
^ @keyword.directive
 ^^^^^ @keyword.directive
       ^^^^^^ @constant
volume (2)
^^^^^^ @function
        ^ @constant.numeric.integer
%endif
 ^^^^^ @keyword.directive
def _(x) = x end
r/\d+\//
^^ @string.regexp
  ^^ @constant.character.escape
     ^^ @constant.character.escape
       ^ @string.regexp
