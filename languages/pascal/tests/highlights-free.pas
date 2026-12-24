program A(Input, Output);
^^^^^^^ @keyword.storage.type
        ^ @namespace
          ^^^^^ @variable
                 ^^^^^^ @variable
{$mode objfpc}
^^^^^^^^^^^^^^ @keyword.directive
uses B in 'b.pas';
^^^^ @keyword.control.import
     ^ @namespace
       ^^ @keyword.control.import
          ^^^^^^^ @string
label 1;
^^^^^ @keyword.storage.type
      ^ @label
type
^^^^ @keyword.storage.type
  generic TList<T> = object
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^ @type
                ^ @type.parameter
                   ^ @operator
                     ^^^^^^ @keyword.storage.type
    procedure Add(const A: T);
    ^^^^^^^^^ @keyword.function
              ^^^ @function
                  ^^^^^ @keyword.storage.modifier
                        ^ @variable.parameter
                           ^ @type
  end;
  ^^^ @keyword.storage.type
  TInts = specialize TList<Integer>;
  ^^^^^ @type
        ^ @operator
          ^^^^^^^^^^ @keyword.storage.modifier
                     ^^^^^ @type
                           ^^^^^^^ @type.builtin
  TBits = bitpacked array[0..7] of Boolean;
  ^^^^^ @type
        ^ @operator
          ^^^^^^^^^ @keyword.storage.modifier
                    ^^^^^ @keyword.storage.type
                          ^ @constant.numeric.integer
                           ^^ @operator
                             ^ @constant.numeric.integer
                                ^^ @keyword.storage.type
                                   ^^^^^^^ @type.builtin
  TKind = (kA := 1, kB);
  ^^^^^ @type
        ^ @operator
           ^^ @type.enum.variant
              ^^ @operator
                 ^ @constant.numeric.integer
                    ^^ @type.enum.variant
  TReal = type Double;
  ^^^^^ @type
        ^ @operator
          ^^^^ @keyword.storage.type
               ^^^^^^ @type.builtin
operator + (const A, B: TBits) C: TBits;
^^^^^^^^ @keyword.function
         ^ @operator
            ^^^^^ @keyword.storage.modifier
                  ^ @variable.parameter
                     ^ @variable.parameter
                        ^^^^^ @type
                               ^ @variable
                                  ^^^^^ @type
begin
^^^^^ @keyword
  A += 1;
  ^ @variable.parameter
    ^^ @operator
       ^ @constant.numeric.integer
end;
^^^ @keyword
procedure Puts(S: PChar); cdecl; external 'c' name 'puts';
^^^^^^^^^ @keyword.function
          ^^^^ @function
               ^ @variable.parameter
                  ^^^^^ @type.builtin
                          ^^^^^ @keyword.storage.modifier
                                 ^^^^^^^^ @keyword.storage.modifier
                                          ^^^ @string
                                              ^^^^ @keyword.storage.modifier
                                                   ^^^^^^ @string
procedure Isr; [public, alias: 'isr'];
^^^^^^^^^ @keyword.function
          ^^^ @function
               ^^^^^^^ @attribute
                        ^^^^^ @keyword.storage.modifier
                               ^^^^^ @string
                                    ^ @attribute
begin
^^^^^ @keyword
  1: goto 1;
  ^ @label
     ^^^^ @keyword.control
          ^ @label
  with A, B do C;
  ^^^^ @keyword
       ^ @variable
          ^ @variable
            ^^ @keyword
               ^ @function
  repeat D until E;
  ^^^^^^ @keyword.control.repeat
         ^ @function
           ^^^^^ @keyword.control.repeat
                 ^ @variable
  try F except on E: Exception do raise; else G end;
  ^^^ @keyword.control.exception
      ^ @function
        ^^^^^^ @keyword.control.exception
               ^^ @keyword.control.exception
                  ^ @variable
                     ^^^^^^^^^ @type
                               ^^ @keyword.control.exception
                                  ^^^^^ @keyword.control.exception
                                         ^^^^ @keyword.control.exception
                                              ^ @function
                                                ^^^ @keyword.control.exception
end;
^^^ @keyword
begin
^^^^^ @keyword
end.
^^^ @keyword
