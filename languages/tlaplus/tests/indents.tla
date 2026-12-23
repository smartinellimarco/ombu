---- MODULE A ----
B ==
    /\ c
    /\ d

E == \/ f
     \/ g

F == 1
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
====
