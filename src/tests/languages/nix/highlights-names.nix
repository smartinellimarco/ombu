/* note */
^^^^^^^^^^ @comment.block
{ lib, pkgs ? import <nixpkgs> { }, ... }@args:
  ^^^ @variable.parameter
       ^^^^ @variable.parameter
            ^ @operator
              ^^^^^^ @keyword.control.import
                     ^^^^^^^^^ @string.special.path
                                    ^^^ @operator
                                         ^ @operator
                                          ^^^^ @variable.parameter
with lib;
^^^^ @keyword
     ^^^ @variable.parameter
let
^^^ @keyword
  x = 1;
  ^ @variable.other.member
    ^ @operator
      ^ @constant.numeric.integer
  f = a: b: a + b / 2.5;
  ^ @function
      ^ @variable.parameter
         ^ @variable.parameter
            ^ @variable.parameter
              ^ @operator
                  ^ @operator
                    ^^^ @constant.numeric.float
  inherit (lib) mkOption;
  ^^^^^^^ @keyword.control.import
           ^^^ @variable.parameter
                ^^^^^^^^ @variable.other.member
in
^^ @keyword
rec {
^^^ @keyword.storage.modifier
  foo.bar = if true then f x null else throw "a${x}\n";
  ^^^ @variable.other.member
      ^^^ @variable.other.member
            ^^ @keyword.control.conditional
               ^^^^ @constant.builtin.boolean
                    ^^^^ @keyword.control.conditional
                         ^ @function
                             ^^^^ @constant.builtin
                                  ^^^^ @keyword.control.conditional
                                       ^^^^^ @keyword.control.exception
                                               ^^ @punctuation.special
                                                 ^ @variable
                                                  ^ @punctuation.special
                                                   ^^ @constant.character.escape
  c = map f [ ./a/b.nix ];
      ^^^ @function.builtin
          ^ @function
              ^^^^^^^^^ @string.special.path
  d = builtins.readFile lib.e or ''a''\n'';
      ^^^^^^^^ @constant.builtin
               ^^^^^^^^ @function.builtin
                            ^ @variable.other.member
                              ^^ @keyword.operator
                                    ^^^^ @constant.character.escape
  g = assert x -> !x; x // { };
      ^^^^^^ @keyword.control.exception
               ^^ @operator
                  ^ @operator
                        ^^ @operator
  h = args: x |> lib.toUpper;
  ^ @function
              ^^ @operator
                     ^^^^^^^ @function
}
