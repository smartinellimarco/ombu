---- MODULE A ----
EXTENDS Naturals,
        \* below
        Sequences

B == \* after
  /\ c
  /\ d

E == \/ f
     \* below
     \/ g
\* What is after a list isn't in it
F(x, y) == [ a |-> 1, \* after
             b |-> << 2,
                      \* below
                      3 >> ]

(*Defn*)G == \* after
  LET h == 1
      \* below
      i == 2
  IN  IF h = i \* after
        THEN h
        ELSE LET
               \* below
               j == 3
             IN \* after
               j

H == \A k \in S,
        \* below
        l \in T :
        /\ m
        /\ N( \* after
                      ^ 14 eof
             k,
             l
           )

(*Defn*)I == CASE a -> 1
               \* below
               [] b -> 2

O == /\ \* after
        \* below
        \A k \in S : p
     /\ (* after *)
                   ^ 5 eof
        q
     /\ [r |->
       (* below *)
       LET s == 1
       IN  s]

J == [K EXCEPT !.a = 1, \* after
               !.b = 2]

THEOREM L == ASSUME NEW x \in S,
                    \* below
                    NEW y
             PROVE  x = y
  <1>1. x = y \* after
    BY F, G
       \* below
       DEF H, \* after
           I

  <1>. QED
    \* below
    BY <1>1

(* --algorithm h
variables \* after
  i = 1;
begin
  \* below
  while i < 2 do \* after
    if i = 1 then
      \* below
      skip;
    else \* after
      i := 2;
    end if;
  end while;
end algorithm; *)
                 ^ 2 eof
====
