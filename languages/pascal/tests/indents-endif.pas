unit A;

interface

implementation

procedure B;
begin
  {$ifdef C}
  if D then
  {$endif}
    E;

  {$ifdef F}
  if {$ifdef G} H {$else} I {$endif} then
  {$endif}
    J;
end;

end.
