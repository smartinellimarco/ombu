unit A;

interface

const
  Names: array [0 .. 1] of string =
    ('a', 'b');

type
  TFoo = class
    property Zone: Integer read FZone
      write FZone;
  end;

procedure Puts; external 'c';

implementation

procedure Outer;
var
  I: Integer;

  procedure Inner;
  begin
    Go;
  end;

begin
  if (A > 1) and
    (B < 2) then
    Go;
  case I of
    1:
      begin
        Go;
      end;
    2: begin
      Go;
    end;
  end;
  I :=
    2;
{$ifdef A}
  Go;
{$endif}
end;

initialization
  Go;
  Go;

finalization
  Go;

end.
