unit A.B;
^^^^ @keyword.storage.type
     ^ @namespace
       ^ @namespace
interface
^^^^^^^^^ @keyword
type
^^^^ @keyword.storage.type
  [Entity('a')]
  ^^^^^^^ @attribute
          ^^^ @string
              ^ @attribute
  TFoo<T: class, constructor> = class(TBar<T>, IFoo)
  ^^^^ @type
       ^ @type.parameter
          ^^^^^ @keyword.storage.type
                 ^^^^^^^^^^^ @keyword.function
                              ^ @operator
                                ^^^^^ @keyword.storage.type
                                      ^^^^ @type
                                           ^ @type
                                               ^^^^ @type
  strict private
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^ @keyword.storage.modifier
    [Weak] FBar: TArray<T>;
    ^^^^^^ @attribute
           ^^^^ @variable.other.member
                 ^^^^^^ @type
                        ^ @type
  public
  ^^^^^^ @keyword.storage.modifier
    class var Count: Integer;
    ^^^^^ @keyword.storage.type
          ^^^ @keyword.storage.type
              ^^^^^ @variable
                     ^^^^^^^ @type.builtin
    [Test('a', 1)]
    ^^^^^ @attribute
          ^^^ @string
               ^ @constant.numeric.integer
                 ^ @attribute
    procedure Go(var A; const B: string = 'x'); overload; deprecated 'old';
    ^^^^^^^^^ @keyword.function
              ^^ @function
                 ^^^ @keyword.storage.modifier
                     ^ @variable.parameter
                        ^^^^^ @keyword.storage.modifier
                              ^ @variable.parameter
                                 ^^^^^^ @type.builtin
                                        ^ @operator
                                          ^^^ @string
                                                ^^^^^^^^ @keyword.storage.modifier
                                                          ^^^^^^^^^^ @keyword.storage.modifier
                                                                     ^^^^^ @string
    class operator Implicit(const A: T): TFoo<T>; inline;
    ^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.function
                   ^^^^^^^^ @function
                            ^^^^^ @keyword.storage.modifier
                                  ^ @variable.parameter
                                     ^ @type
                                         ^^^^ @type
                                              ^ @type
                                                  ^^^^^^ @keyword.storage.modifier
    property Bar[Index: Integer]: T read GetBar write SetBar; default;
    ^^^^^^^^ @keyword.storage.type
             ^^^ @variable.other.member
                 ^^^^^ @variable.parameter
                        ^^^^^^^ @type.builtin
                                  ^ @type
                                    ^^^^ @keyword
                                         ^^^^^^ @variable.other.member
                                                ^^^^^ @keyword
                                                      ^^^^^^ @variable.other.member
                                                              ^^^^^^^ @keyword.storage.modifier
  end;
  ^^^ @keyword.storage.type
  TProc = reference to function(A: Integer): string;
  ^^^^^ @type
        ^ @operator
          ^^^^^^^^^^^^ @keyword.function
                       ^^^^^^^^ @keyword.function
                                ^ @variable.parameter
                                   ^^^^^^^ @type.builtin
                                             ^^^^^^ @type.builtin
  THelper = record helper for Integer
  ^^^^^^^ @type
          ^ @operator
            ^^^^^^ @keyword.storage.type
                   ^^^^^^ @keyword.storage.type
                          ^^^ @keyword.storage.type
                              ^^^^^^^ @type.builtin
    function Twice: Integer;
    ^^^^^^^^ @keyword.function
             ^^^^^ @function
                    ^^^^^^^ @type.builtin
  end;
  ^^^ @keyword.storage.type
implementation
^^^^^^^^^^^^^^ @keyword
function TFoo<T>.Get(const A: T): T;
^^^^^^^^ @keyword.function
         ^^^^ @type
              ^ @type.parameter
                 ^^^ @function.method
                     ^^^^^ @keyword.storage.modifier
                           ^ @variable.parameter
                              ^ @type
                                  ^ @type
begin
^^^^^ @keyword
  var List := TDictionary<string, TArray<T>>.Create;
  ^^^ @keyword.storage.type
      ^^^^ @variable
           ^^ @operator
              ^^^^^^^^^^^ @type
                          ^^^^^^ @type.builtin
                                  ^^^^^^ @type
                                         ^ @type
                                             ^^^^^^ @variable.other.member
  for var X in List do
  ^^^ @keyword.control.repeat
      ^^^ @keyword.control.repeat
          ^ @variable
            ^^ @keyword.control.repeat
               ^^^^ @variable
                    ^^ @keyword.control.repeat
    if (X.A < Limit) and (X.B > 0) then
    ^^ @keyword.control.conditional
        ^ @variable
          ^ @variable.other.member
            ^ @operator
              ^^^^^ @variable
                     ^^^ @keyword.operator
                          ^ @variable
                            ^ @variable.other.member
                              ^ @operator
                                ^ @constant.numeric.integer
                                   ^^^^ @keyword.control.conditional
      Continue;
      ^^^^^^^^ @keyword.control.repeat
  Run(procedure(A: Integer) begin Inc(A); end);
  ^^^ @function
      ^^^^^^^^^ @keyword.function
                ^ @variable.parameter
                   ^^^^^^^ @type.builtin
                            ^^^^^ @keyword
                                  ^^^ @function.builtin
                                      ^ @variable.parameter
                                          ^^^ @keyword
  Result := if A then B else C;
  ^^^^^^ @variable.builtin
         ^^ @operator
            ^^ @keyword.control.conditional
               ^ @variable.parameter
                 ^^^^ @keyword.control.conditional
                      ^ @variable
                        ^^^^ @keyword.control.conditional
                             ^ @variable
  P^.Items[0] := @Go;
  ^ @variable
   ^ @operator
     ^^^^^ @variable.other.member
           ^ @constant.numeric.integer
              ^^ @operator
                 ^ @operator
                  ^^ @variable
  inherited Create(A);
  ^^^^^^^^^ @keyword
            ^^^^^^ @function.method
                   ^ @variable.parameter
  if Key = ^C then
  ^^ @keyword.control.conditional
     ^^^ @variable
         ^ @operator
           ^^ @constant.character.escape
              ^^^^ @keyword.control.conditional
    WriteLn(X:8:2, #13#10, $FF, %101, 1.5e3);
    ^^^^^^^ @function.builtin
            ^ @variable
              ^ @constant.numeric.integer
                ^ @constant.numeric.integer
                   ^^^^^^ @constant.character.escape
                           ^^^ @constant.numeric.integer
                                ^^^^ @constant.numeric.integer
                                      ^^^^^ @constant.numeric.float
end;
^^^ @keyword
end.
^^^ @keyword
