swap(X) :-
    % below
    ( a(X), % after
      b
    ; c
    ),
    foo(a,
        % below
        b),
    X = [ a, % after
          b
        ],
    Y = point{ x: 1,
               % below
               y: 2
             },
    Z = [ % after
        a
    ],
    (   a ->
        % below
        b,
        c
    ;   d
    ),
    forall(( a, % after
             b
           ),
           c).
