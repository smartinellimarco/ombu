---- MODULE A ----
^^^^ @punctuation.special
     ^^^^^^ @keyword.control.import
            ^ @namespace
EXTENDS Naturals
^^^^^^^ @keyword.control.import
        ^^^^^^^^ @namespace
CONSTANTS N, F(_)
^^^^^^^^^ @keyword.storage.type
          ^ @constant
             ^ @constant
               ^ @variable.builtin
VARIABLE x, y
^^^^^^^^ @keyword.storage.type
         ^ @variable.other.member
\* c
^^^^ @comment.line
(* d *)
^^^^^^^ @comment.block
ASSUME N \in Nat
^^^^^^ @keyword
       ^ @constant
         ^^^ @operator
             ^^^ @type.builtin
Init == /\ x = 0
^^^^ @function
     ^^ @operator
        ^^ @operator
           ^ @variable.other.member
             ^ @operator
               ^ @constant.numeric.integer
        /\ y = "a\n"
               ^^ @string
                 ^^ @constant.character.escape
Next == \/ x' = x + 1
        ^^ @operator
            ^ @operator
        \/ UNCHANGED <<x, y>>
           ^^^^^^^^^ @keyword.operator
                     ^^ @punctuation.bracket
G(a, b) == a + Init
^ @function
  ^ @variable.parameter
           ^ @variable.parameter
               ^^^^ @function
H[i \in 1..2] == i
^ @function
  ^ @variable.parameter
         ^^ @operator
                 ^ @variable.parameter
I == \A z \in S : z = 1
     ^^ @operator
        ^ @variable.parameter
              ^ @variable
J == IF x = 1 THEN 2 ELSE 3
     ^^ @keyword.control.conditional
              ^^^^ @keyword.control.conditional
                     ^^^^ @keyword.control.conditional
K == CASE x = 1 -> 2 [] OTHER -> 3
     ^^^^ @keyword.control.conditional
                ^^ @operator
                     ^^ @operator
                        ^^^^^ @keyword.control.conditional
L == [x EXCEPT !.a = 1, ![2] = @]
        ^^^^^^ @keyword.operator
               ^ @operator
                 ^ @variable.other.member
                               ^ @variable.builtin
M == LET m == 1 IN m
     ^^^ @keyword
         ^ @function
                ^^ @keyword
                   ^ @function
O == [a |-> 1, b |-> TRUE]
      ^ @variable.other.member
        ^^^ @operator
                     ^^^^ @constant.builtin.boolean
P == Mod!G(1.5, \hFF)
     ^^^ @namespace
        ^ @punctuation.delimiter
         ^ @function
           ^^^ @constant.numeric.float
                ^^^^ @constant.numeric.integer
Q == Map(LAMBDA q : q, DOMAIN x.b)
         ^^^^^^ @keyword.function
                ^ @variable.parameter
                       ^^^^^^ @keyword.operator
                                ^ @variable.other.member
Spec == Init /\ [][Next]_x /\ WF_x(Next)
                         ^ @variable.other.member
                              ^^^ @keyword.operator
LOCAL INSTANCE C WITH a <- x
^^^^^ @keyword.storage.modifier
      ^^^^^^^^ @keyword.control.import
               ^ @namespace
                 ^^^^ @keyword.control.import
                      ^ @constant
                        ^^ @operator
RECURSIVE R(_)
^^^^^^^^^ @keyword.storage.type
          ^ @function
THEOREM T == Spec
^^^^^^^ @keyword
        ^ @constant
  <1>a. SUFFICES ASSUME NEW n PROVE n
   ^ @label
     ^ @label
        ^^^^^^^^ @keyword
                 ^^^^^^ @keyword
                        ^^^ @keyword
                            ^ @variable.parameter
                              ^^^^^ @keyword
  <1>b. QED BY <1>a DEF Init
        ^^^ @keyword
            ^^ @keyword
                  ^ @label
                    ^^^ @keyword
                        ^^^^ @function
====
^^^^ @punctuation.special
