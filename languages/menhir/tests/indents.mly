%token
  INT
  PLUS

%%

expr:
  | INT
  | PLUS
        ^ 2 eof
    { 1 }
  | a = expr
    PLUS
    b = expr {
      a + b
    }

other(X):
  X { () }
;

let list(X) :=
  | { [] }
          ^ 0 eof
  | x = X;
    rest = list(X);
    { x :: rest }
