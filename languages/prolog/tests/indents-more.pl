swap(X) :-
    ( a(X),
      b
    ; c
    ),
    foo(a,
        b),
    X = [ a,
          b
        ],
    Y = point{ x: 1,
               y: 2
             },
    Z = [
        a
    ],
    (   a ->
        b,
        c
    ;   d
    ),
    forall(( a,
             b
           ),
           c).
