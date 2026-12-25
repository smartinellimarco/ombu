unit A;

interface

const
  One = 1;
  Two = 2;

type
  TKind = (kOne, kTwo);

  TFoo = class(TBar, IBar)
    A: Integer;
  end;

  IFoo = interface(IBar)
    procedure Go;
  end;

var
  Foo: TFoo;
  Bar: TBar; // the other

implementation

procedure Go;
begin
  A := 'a' +
       'b' +
       'c';
end;

end.
