package "shapes"
    # below
    exposes [ # after
        Shape,
        area,
    ]
    packages {}

Shape := {
    # below
    side : F64,
} # after
         ^ 0 eof
    implements [
        # below
        Encoding { # after
            encode: toBytes,
        },
        Eq,
    ]

area :
    # below
    List U8
    -> F64
