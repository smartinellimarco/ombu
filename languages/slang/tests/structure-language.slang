extension A : B {
^ @class.around +12
^ @definition.class +12
^ @fold +12
          ^ @name
                ^ @class.inside +12
    __init(int a, float b) {
    ^ @fold +2
    ^ @function.around +2
           ^^^^^ @parameter.inside
           ^^^^^^ @parameter.around
                  ^^^^^^^ @parameter.around
                  ^^^^^^^ @parameter.inside
                           ^ @function.inside +2
        c = a;
    }
    property int d {
    ^ @definition.field +4
                 ^ @name
                   ^ @fold +4
        get {
        ^ @function.around +2
            ^ @function.inside +2
            return 1;
        }
    }
    func e(f : int) -> int {
    ^ @definition.function +2
    ^ @fold +2
    ^ @function.around +2
         ^ @name
           ^^^^^^^ @parameter.around
           ^^^^^^^ @parameter.inside
                           ^ @function.inside +2
        return f;
    }
}

let f = (int x) => x + 1;
        ^^^^^^^^^^^^^^^^ @function.around
         ^^^^^ @parameter.around
         ^^^^^ @parameter.inside
                   ^^^^^ @function.inside
typealias C = D;
^^^^^^^^^^^^^^^^ @definition.type
          ^ @name
