enum class Foo{
    a,
    ^ @type.enum.variant
    aa,
    ^ @type.enum.variant
    C,
    ^ @type.enum.variant
};

void foo(Foo f){
    switch ( f ) {
        case Foo::a:
             ^ @type
              ^ @type
                  ^ @variable
            break;
        case Foo::aa:
                   ^ @variable
            break;
        case Foo::C:
                  ^ @type.enum.variant
            break;
        default:
    }
}
