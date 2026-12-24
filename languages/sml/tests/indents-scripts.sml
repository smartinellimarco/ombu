Theory foo
Ancestors
  bar list
Libs
  fooLib

Theorem a:
  !x. x = x /\
      x = x
Proof
  rw []
  \\ simp []
QED

Theorem b =
  REFL “x:num”

Definition f_def:
  f x = x
Termination
  WF_REL_TAC ‘$<’
End

Datatype:
  tree = Leaf
       | Node tree
End

Overload g =
  “f 1”

val x = 1
