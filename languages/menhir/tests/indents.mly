%token
  INT
  PLUS

%%

expr:
  | INT
  | PLUS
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
  | x = X;
    rest = list(X);
    { x :: rest }
