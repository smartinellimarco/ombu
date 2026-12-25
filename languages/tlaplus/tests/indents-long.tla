---- MODULE A ----
THEOREM B
BY C

LEMMA D ==
  ASSUME E
  PROVE  F
<1>1. ASSUME NEW g \in H
      PROVE  I
  BY J
<1>2. K
  <2>1. L
    BY M
  <2>2. QED BY N
<1>3. QED BY O

P == IF a THEN b
          ELSE c

Q ==
  IF a
    THEN b
    ELSE c

S ==
  IF a THEN
    b
  ELSE
    c

T ==
  IF a
    THEN
      /\ b
      /\ c
    ELSE
      d

U == IF a THEN b
                ^ 10 eof
     ELSE IF c THEN d
                     ^ 15 eof
     ELSE e
====
