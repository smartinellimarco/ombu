unit U;
^^^^ @keyword.storage.type
     ^ @namespace
{$mode objfpc}
^^^^^^^^^^^^^^ @keyword.directive
interface
^^^^^^^^^ @keyword
uses SysUtils;
^^^^ @keyword.control.import
     ^^^^^^^^ @namespace
const Limit = 10;
^^^^^ @keyword.storage.type
      ^^^^^ @constant
            ^ @operator
              ^^ @constant.numeric.integer
type
^^^^ @keyword.storage.type
  TKind = (kA, kB);
  ^^^^^ @type
        ^ @operator
           ^^ @type.enum.variant
               ^^ @type.enum.variant
  TFoo = class(TObject)
  ^^^^ @type
       ^ @operator
         ^^^^^ @keyword.storage.type
               ^^^^^^^ @type
  private
  ^^^^^^^ @keyword.storage.modifier
    FX: Integer;
    ^^ @variable.other.member
        ^^^^^^^ @type.builtin
  public
  ^^^^^^ @keyword.storage.modifier
    constructor Create(A: Integer);
    ^^^^^^^^^^^ @keyword.function
                ^^^^^^ @function
                       ^ @variable.parameter
                          ^^^^^^^ @type.builtin
    procedure Go; virtual;
    ^^^^^^^^^ @keyword.function
              ^^ @function
                  ^^^^^^^ @keyword.storage.modifier
    property X: Integer read FX write FX;
    ^^^^^^^^ @keyword.storage.type
             ^ @variable.other.member
                ^^^^^^^ @type.builtin
                        ^^^^ @keyword
                             ^^ @variable.other.member
                                ^^^^^ @keyword
                                      ^^ @variable.other.member
  end;
  ^^^ @keyword.storage.type
  PFoo = ^TFoo;
  ^^^^ @type
       ^ @operator
         ^ @operator
          ^^^^ @type
var
^^^ @keyword.storage.type
  G: array[0..5] of TBar;
  ^ @variable
     ^^^^^ @keyword.storage.type
           ^ @constant.numeric.integer
            ^^ @operator
              ^ @constant.numeric.integer
                 ^^ @keyword.storage.type
                    ^^^^ @type
implementation
^^^^^^^^^^^^^^ @keyword
constructor TFoo.Create(A: Integer);
^^^^^^^^^^^ @keyword.function
            ^^^^ @type
                 ^^^^^^ @function.method
                        ^ @variable.parameter
                           ^^^^^^^ @type.builtin
begin
^^^^^ @keyword
  inherited Create;
  ^^^^^^^^^ @keyword
            ^^^^^^ @function.method
  FX := A + 1;
  ^^ @constant
     ^^ @operator
        ^ @variable.parameter
          ^ @operator
            ^ @constant.numeric.integer
end;
^^^ @keyword
function Add(const A: Integer): string;
^^^^^^^^ @keyword.function
         ^^^ @function
             ^^^^^ @keyword.storage.modifier
                   ^ @variable.parameter
                      ^^^^^^^ @type.builtin
                                ^^^^^^ @type.builtin
begin
^^^^^ @keyword
  if A > 1 and not B then
  ^^ @keyword.control.conditional
     ^ @variable.parameter
       ^ @operator
         ^ @constant.numeric.integer
           ^^^ @keyword.operator
               ^^^ @keyword.operator
                   ^ @variable
                     ^^^^ @keyword.control.conditional
    Result := 'x'
    ^^^^^^ @variable.builtin
           ^^ @operator
              ^^^ @string
  else Exit;
  ^^^^ @keyword.control.conditional
       ^^^^ @keyword.control.return
  for I := 0 to 10 do
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @operator
           ^ @constant.numeric.integer
             ^^ @keyword.control.repeat
                ^^ @constant.numeric.integer
                   ^^ @keyword.control.repeat
    WriteLn(I);
    ^^^^^^^ @function.builtin
            ^ @variable
  while True do Break;
  ^^^^^ @keyword.control.repeat
        ^^^^ @constant.builtin.boolean
             ^^ @keyword.control.repeat
                ^^^^^ @keyword.control.repeat
  repeat Inc(I); until I = 3;
  ^^^^^^ @keyword.control.repeat
         ^^^ @function.builtin
             ^ @variable
                 ^^^^^ @keyword.control.repeat
                       ^ @variable
                         ^ @operator
                           ^ @constant.numeric.integer
  case I of
  ^^^^ @keyword.control.conditional
       ^ @variable
         ^^ @keyword.control.conditional
    1: Go;
    ^ @constant.numeric.integer
       ^^ @function
  end;
  ^^^ @keyword.control.conditional
  try
  ^^^ @keyword.control.exception
    A.B.C(nil);
    ^ @variable.parameter
      ^ @variable.other.member
        ^ @function.method
          ^^^ @constant.builtin
  except
  ^^^^^^ @keyword.control.exception
    on E: Exception do raise;
    ^^ @keyword.control.exception
       ^ @variable
          ^^^^^^^^^ @type
                    ^^ @keyword.control.exception
                       ^^^^^ @keyword.control.exception
  end;
  ^^^ @keyword.control.exception
end;
^^^ @keyword
// note
^^^^^^^ @comment.line
end.
^^^ @keyword
