unit A;

interface

type
  B = interface
    procedure C;
  end;

  D = class
    property E: F
      read G;
  end;

implementation

{$if H}

{$else}

procedure I;
begin
  try
    J;
  except
    on K: L do
      M;
  end;
end;

{$endif}

end.
