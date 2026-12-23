%token INT
       ^^^ @definition.constant
       ^^^ @name
  PLUS
  ^^^^ @definition.constant
  ^^^^ @name

%%

(* It is a sum,
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
   and more *)
%inline sum(X):
^ @class.around +5
^ @definition.function +5
^ @fold +5
        ^^^ @name
  | a = X
  ^ @class.inside +1
    PLUS { a }
         ^^^^^ @function.around
           ^^ @function.inside
  | INT {
    ^ @class.inside +2
        ^ @fold +2
        ^ @function.around +2
    1
    ^ @function.inside +1
  }

let list(X) :=
^ @class.around +1
^ @definition.function +1
^ @fold +1
    ^^^^ @name
  | { [] }
  ^^^^^^^^ @class.inside
    ^^^^^^ @function.around
      ^^^ @function.inside
