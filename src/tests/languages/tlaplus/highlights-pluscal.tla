---- MODULE A ----
(* --fair algorithm Al
   ^^^^^^^^^^^^^^^^ @keyword.function
                    ^^ @namespace
variables p = 1;
^^^^^^^^^ @keyword.storage.type
          ^ @variable.other.member
define
^^^^^^ @keyword.function
  Foo == p
  ^^^ @function
         ^ @variable.other.member
end define;
^^^ @keyword.function
macro m(a) begin
^^^^^ @keyword.function
      ^ @function.macro
        ^ @variable.parameter
           ^^^^^ @keyword
  a := 1;
  ^ @variable.parameter
    ^^ @operator
end macro;
procedure pr(b = 1)
^^^^^^^^^ @keyword.function
          ^^ @function
             ^ @variable.parameter
begin
  L0: c := b;
  ^^ @label
           ^ @variable.parameter
  return;
  ^^^^^^ @keyword.control.return
end procedure;
fair process w \in 1..2
^^^^ @keyword.storage.modifier
     ^^^^^^^ @keyword.function
             ^ @function
begin
  L1: while p < 3 do
      ^^^^^ @keyword.control.repeat
                  ^^ @keyword.control.repeat
    if p = 1 then skip; else goto L1; end if;
    ^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
                  ^^^^ @keyword.control
                        ^^^^ @keyword.control.conditional
                             ^^^^ @keyword.control
                                  ^^ @label
                                      ^^^ @keyword.control.conditional
                                          ^^ @keyword.control.conditional
  end while;
  ^^^ @keyword.control.repeat
  either p := 1; or p := 2; end either;
  ^^^^^^ @keyword.control.conditional
                 ^^ @keyword.control.conditional
                            ^^^ @keyword.control.conditional
  with z \in S do m(z); end with;
  ^^^^ @keyword
       ^ @variable.parameter
               ^^ @keyword
                  ^ @function.macro
                    ^ @variable.parameter
                        ^^^ @keyword
  call pr(1);
  ^^^^ @keyword.control
       ^^ @function
  await p = 1; print "a";
  ^^^^^ @keyword.control
               ^^^^^ @keyword.control
end process;
end algorithm; *)
====
