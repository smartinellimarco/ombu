package "shapes"
    exposes [
        Shape,
        area,
    ]
    packages {}

Shape := {
    side : F64,
}
#^ 0
    implements [
        Encoding {
            encode: toBytes,
        },
        Eq,
    ]
#    ^ 0

area :
    List U8
    -> F64
