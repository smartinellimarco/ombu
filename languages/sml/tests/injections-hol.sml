val a = [“x:num”, ‘p’, `q /\ r`, ``!x. ^(f [`y`])``]
^^^^^^^^^^ @sml
          ^^^^^ @hol
               ^^^^ @sml
                   ^ @hol
                    ^^^^ @sml
                        ^^^^^^ @hol
                              ^^^^^ @sml
                                   ^^^^^^ @hol
                                         ^^^^ @sml
                                             ^ @hol
                                              ^^ @sml
                                                ^ @hol
                                                 ^^^ @sml
Theorem a:
^^^^^^^^^^ @sml
  x = x
  ^^^^^ @hol
Proof
^^^^^ @sml
  rw []
  ^^^^^ @sml
QED
^^^ @sml
Datatype:
^^^^^^^^^ @sml
  t = A | B num
  ^^^^^^^^^^^^^ @hol
End
^^^ @sml
Quote q:
^^^^^^^^ @sml
  text
  ^^^^ @sml
End
^^^ @sml
