unit A;

interface

const
  B =
    'b'
       ^ 2 eof
    deprecated 'c';

implementation

procedure D;
begin
  E :=
    {$ifdef F}
    True
    {$else}
    False
    {$endif};
  G;
end;

end.
