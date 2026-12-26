---- MODULE a ----
VARIABLES
  b,
  c

CONSTANT
  D

ASSUME
  D = 1

THEOREM e ==
  b = c
<1>1. ASSUME NEW f,
             b = f
      PROVE  c = f
  OBVIOUS
<1>2. SUFFICES ASSUME NEW f
               PROVE  c = f
  OBVIOUS
<1>3. QED
  OBVIOUS
====
