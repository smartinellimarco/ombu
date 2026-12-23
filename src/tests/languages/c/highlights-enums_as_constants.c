enum Foo{
    a,
    ^ @type.enum.variant
    aa,
    ^ @type.enum.variant
    C,
};

void foo(enum Foo f){
    switch ( f ) {
        case a:
             ^ @type.enum.variant
            break;
        case aa:
             ^ @type.enum.variant
            break;
        case C:
            break;
        default:
    }
}
