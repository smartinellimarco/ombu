unit A;

interface

uses
  B,
  C;

type
  TFoo = class(TObject)
  private
    FX: Integer;
  public
    constructor Create(A: Integer);
  end;

implementation

function Add(A: Integer): Integer;
var
  I: Integer;
             ^ 2
begin
  if A > 1 then
    I := 1
  else
    I := 2;
  if A > 1 then begin
    I := 1;
  end else begin
    I := 2;
  end;
  for I := 0 to 10 do
    WriteLn(I);
  case I of
    1: Go;
    2: begin
      Go;
    end;
  else
    Go;
  end;
  repeat
    Inc(I);
  until I = 3;
  try
    Go;
  except
    Go;
  end;
end;

end.
