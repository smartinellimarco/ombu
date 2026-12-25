unit A;

interface

uses
  // below
  B,
  C;

type // after
  TFoo = class(TObject)
  private
    // below
    FX: Integer;
  public // after
    constructor Create(A: Integer);
  end;

implementation

function Add(A: Integer): Integer;
var
  // below
  I: Integer;
             ^ 2
begin // after
  if A > 1 then
    // below
    I := 1
  else // after
    I := 2;
  if A > 1 then begin
    // below
    I := 1;
  end else begin // after
    I := 2;
  end;
  for I := 0 to 10 do
    // below
    WriteLn(I);
  case I of // after
    1: Go;
    2: begin
      // below
      Go;
    end;
  else // after
    Go;
  end;
  repeat
    // below
    Inc(I);
  until I = 3;
  try // after
    Go;
  except
    // below
    Go;
  end;
end;

end.
