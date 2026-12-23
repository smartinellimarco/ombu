%{
open Ast (* The tree *)
^^^^ @keyword.control.import
     ^^^ @namespace
         ^^^^^^^^^^^^^^ @comment.block
%}

%token <int> INT "0" [@cost 3]
^^^^^^ @keyword
        ^^^ @type
             ^^^ @constant
                 ^^^ @string
                       ^^^^ @function
                            ^ @constant.numeric
%token PLUS "+" EOF
^^^^^^ @keyword
       ^^^^ @constant
            ^^^ @string
                ^^^ @constant
%left PLUS /* the lowest */
^^^^^ @keyword
      ^^^^ @constant
           ^^^^^^^^^^^^^^^^ @comment.block
%nonassoc UMINUS
^^^^^^^^^ @keyword
          ^^^^^^ @constant
%type <Ast.expr> expr
^^^^^ @keyword
       ^^^^^^^^ @type
                 ^^^^ @function
%start <Ast.expr list> main
^^^^^^ @keyword
        ^^^^^^^^^^^^^ @type
                       ^^^^ @function
%parameter <M : sig type t end>
^^^^^^^^^^ @keyword
            ^^^^^^^^^^^^^^^^^^ @type
%on_error_reduce expr
^^^^^^^^^^^^^^^^ @keyword
                 ^^^^ @function
%[@trace true]
   ^^^^^ @function
         ^^^^ @constant.builtin.boolean

%% // The rules
^^ @keyword.directive
   ^^^^^^^^^^^^ @comment.line

main:
^^^^ @function
  | l = separated_list(COMMA, expr); EOF { l }
  ^ @operator
    ^ @variable
      ^ @operator
        ^^^^^^^^^^^^^^ @function.macro
                       ^^^^^ @constant
                              ^^^^ @function
                                     ^^^ @constant
                                           ^ @variable

%public %inline pair(X, Y):
^^^^^^^ @keyword
        ^^^^^^^ @keyword
                ^^^^ @function
                     ^ @variable.parameter
                        ^ @variable.parameter
  x = X; y = Y+ { (x, y) }
  ^ @variable
    ^ @operator
      ^ @variable.parameter
         ^ @variable
           ^ @operator
             ^ @variable.parameter
              ^ @operator
                   ^ @variable
                      ^ @variable
;

expr:
^^^^ @function
  | i = INT { Int i }
  ^ @operator
    ^ @variable
      ^ @operator
        ^^^ @constant
              ^^^ @type.enum.variant
                  ^ @variable
  | expr "+" expr { Add ($1, $3) }
  ^ @operator
    ^^^^ @function
         ^^^ @string
             ^^^^ @function
                    ^^^ @type.enum.variant
  | MINUS expr? %prec UMINUS { Neg $2 }
  ^ @operator
    ^^^^^ @constant
          ^^^^ @function
              ^ @operator
                ^^^^^ @keyword
                      ^^^^^^ @constant
                               ^^^ @type.enum.variant

let list(X) ==
^^^ @keyword
    ^^^^ @function
         ^ @variable.parameter
            ^^ @operator
  | { [] }
  ^ @operator
  | ~ = X; ~ = list(X); <x :: list>
  ^ @operator
    ^ @operator
      ^ @operator
        ^ @variable.parameter
           ^ @operator
             ^ @operator
               ^^^^ @function.macro
                    ^ @variable.parameter
                         ^^^^^^^^^ @type

%%
^^ @keyword.directive

let zero = Int 0
^^^ @keyword.storage.type
    ^^^^ @variable
         ^ @operator
           ^^^ @type.enum.variant
               ^ @constant.numeric
