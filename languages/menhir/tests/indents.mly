%token
  INT
  PLUS
      ^ 2 eof

%%

expr:
  | INT
  | PLUS
        ^ 4 eof
      { 1 }
  | a = expr
    PLUS
        ^ 4 eof
    b = expr {
      a + b
    }

other(X):
         ^ 2 eof
    X { () }
;

let list(X) :=
              ^ 2 eof
  | { [] }
          ^ 0 eof
  | x = X;
    rest = list(X);
    { x :: rest }
