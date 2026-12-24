unit A;
^^^^ @keyword.storage.type
     ^ @namespace
interface
^^^^^^^^^ @keyword
type
^^^^ @keyword.storage.type
  TA = class
  ^^ @type
     ^ @operator
       ^^^^^ @keyword.storage.type
  {$ifdef FPC}
  ^^^^^^^^^^^^ @keyword.directive
    procedure B; virtual;
    ^^^^^^^^^ @keyword.function
              ^ @function
                 ^^^^^^^ @keyword.storage.modifier
  {$else}
  ^^^^^^^ @keyword.directive
    procedure B(C: Integer); virtual;
    ^^^^^^^^^ @keyword.function
              ^ @function
                ^ @variable.parameter
                   ^^^^^^^ @type.builtin
                             ^^^^^^^ @keyword.storage.modifier
  {$endif}
  ^^^^^^^^ @keyword.directive
  end;
  ^^^ @keyword.storage.type
implementation
^^^^^^^^^^^^^^ @keyword
procedure TA.B;
^^^^^^^^^ @keyword.function
          ^^ @type
             ^ @function.method
{$ifdef FPC}
^^^^^^^^^^^^ @keyword.directive
begin
^^^^^ @keyword
  C;
  ^ @function
end;
^^^ @keyword
{$else}
^^^^^^^ @keyword.directive
var D: Integer;
^^^ @keyword.storage.type
    ^ @variable
       ^^^^^^^ @type.builtin
begin
^^^^^ @keyword
  E(D);
  ^ @function
    ^ @variable
end;
^^^ @keyword
{$endif}
^^^^^^^^ @keyword.directive
procedure F(const A: string {$ifdef FPC} = '' {$endif});
^^^^^^^^^ @keyword.function
          ^ @function
            ^^^^^ @keyword.storage.modifier
                  ^ @variable.parameter
                     ^^^^^^ @type.builtin
                            ^^^^^^^^^^^^ @keyword.directive
                                         ^ @operator
                                           ^^ @string
                                              ^^^^^^^^ @keyword.directive
begin
^^^^^ @keyword
  if A = {$ifdef FPC} 'a' {$else} 'b' {$endif} then
  ^^ @keyword.control.conditional
     ^ @variable.parameter
       ^ @operator
         ^^^^^^^^^^^^ @keyword.directive
                      ^^^ @string
                          ^^^^^^^ @keyword.directive
                                  ^^^ @string
                                      ^^^^^^^^ @keyword.directive
                                               ^^^^ @keyword.control.conditional
    Exit;
    ^^^^ @keyword.control.return
  {$ifdef FPC}
  ^^^^^^^^^^^^ @keyword.directive
  G;
  ^ @function
  {$else}
  ^^^^^^^ @keyword.directive
  H;
  ^ @function
  {$endif}
  ^^^^^^^^ @keyword.directive
  {$ifdef FPC}
  ^^^^^^^^^^^^ @keyword.directive
  while A do begin
  ^^^^^ @keyword.control.repeat
        ^ @variable.parameter
          ^^ @keyword.control.repeat
             ^^^^^ @keyword
  {$else}
  ^^^^^^^ @keyword.directive
  while B do begin
  ^^^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
             ^^^^^ @keyword
  {$endif}
  ^^^^^^^^ @keyword.directive
    I;
    ^ @function
  end;
  ^^^ @keyword
end;
^^^ @keyword
end.
^^^ @keyword
