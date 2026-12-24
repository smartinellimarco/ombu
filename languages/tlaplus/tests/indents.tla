---- MODULE A ----
EXTENDS Naturals,
        Sequences

B ==
  /\ c
  /\ d

E == \/ f
     \/ g
\* What is after a list isn't in it
F(x, y) == [ a |-> 1,
             b |-> << 2,
                      3 >> ]

(*Defn*)G ==
  LET h == 1
      i == 2
  IN  IF h = i
        THEN h
        ELSE LET
               j == 3
             IN
               j

H == \A k \in S,
        l \in T :
        /\ m
        /\ N(
             ^ 14 eof
             k,
             l
           )

(*Defn*)I == CASE a -> 1
                        ^ 0 eof
               [] b -> 2

J == [K EXCEPT !.a = 1,
               !.b = 2]

THEOREM L == ASSUME NEW x \in S,
                    NEW y
             PROVE  x = y
  <1>1. x = y
    BY F, G
       DEF H,
           I

  <1>. QED
    BY <1>1

(* --algorithm h
variables
  i = 1;
begin
  while i < 2 do
    if i = 1 then
      skip;
    else
      i := 2;
    end if;
  end while;
end algorithm; *)
                 ^ 2 eof
====
