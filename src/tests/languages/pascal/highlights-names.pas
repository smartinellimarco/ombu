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
              ^^ @constant.numeric
type
^^^^ @keyword.storage.type
  TKind = (kA, kB);
  ^^^^^ @type
           ^^ @type.enum.variant
  TFoo = class(TObject)
         ^^^^^ @keyword.storage.type
               ^^^^^^^ @type
  private
  ^^^^^^^ @keyword.storage.modifier
    FX: Integer;
    ^^ @variable.other.member
      ^ @punctuation.delimiter
        ^^^^^^^ @type.builtin
  public
    constructor Create(A: Integer);
    ^^^^^^^^^^^ @keyword.function
                ^^^^^^ @function
                       ^ @variable.parameter
    procedure Go; virtual;
    ^^^^^^^^^ @keyword.function
              ^^ @function
                  ^^^^^^^ @keyword.storage.modifier
    property X: Integer read FX write FX;
    ^^^^^^^^ @keyword.storage.type
             ^ @variable.other.member
                        ^^^^ @keyword
                             ^^ @variable.other.member
  end;
  ^^^ @keyword.storage.type
  PFoo = ^TFoo;
         ^ @operator
          ^^^^ @type
var
^^^ @keyword.storage.type
  G: array[0..5] of TBar;
     ^^^^^ @keyword.storage.type
            ^^ @operator
                 ^^ @keyword.storage.type
implementation
^^^^^^^^^^^^^^ @keyword
constructor TFoo.Create(A: Integer);
            ^^^^ @type
                ^ @punctuation.delimiter
                 ^^^^^^ @function.method
begin
^^^^^ @keyword
  inherited Create;
  ^^^^^^^^^ @keyword
            ^^^^^^ @function.method
  FX := A + 1;
     ^^ @operator
        ^ @variable.parameter
          ^ @operator
end;
^^^ @keyword
function Add(const A: Integer): string;
^^^^^^^^ @keyword.function
         ^^^ @function
             ^^^^^ @keyword.storage.modifier
                                ^^^^^^ @type.builtin
begin
  if A > 1 and not B then
  ^^ @keyword.control.conditional
           ^^^ @keyword.operator
               ^^^ @keyword.operator
                     ^^^^ @keyword.control.conditional
    Result := 'x'
    ^^^^^^ @variable.builtin
              ^^^ @string
  else Exit;
  ^^^^ @keyword.control.conditional
       ^^^^ @keyword.control.return
  for I := 0 to 10 do
  ^^^ @keyword.control.repeat
             ^^ @keyword.control.repeat
                   ^^ @keyword.control.repeat
    WriteLn(I);
    ^^^^^^^ @function.builtin
  while True do Break;
  ^^^^^ @keyword.control.repeat
        ^^^^ @constant.builtin.boolean
                ^^^^^ @keyword.control.repeat
  repeat Inc(I); until I = 3;
  ^^^^^^ @keyword.control.repeat
         ^^^ @function.builtin
                 ^^^^^ @keyword.control.repeat
  case I of
  ^^^^ @keyword.control.conditional
         ^^ @keyword.control.conditional
    1: Go;
       ^^ @function
  end;
  ^^^ @keyword.control.conditional
  try
  ^^^ @keyword.control.exception
    A.B.C(nil);
        ^ @function.method
          ^^^ @constant.builtin
  except
  ^^^^^^ @keyword.control.exception
    on E: Exception do raise;
    ^^ @keyword.control.exception
          ^^^^^^^^^ @type
                       ^^^^^ @keyword.control.exception
  end;
end;
// note
^^^^^^^ @comment.line
end.
   ^ @punctuation.delimiter
