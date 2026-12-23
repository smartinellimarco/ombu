struct Point {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^^^^^ @name
             ^ @class.inside +2
    float x;
};

export void add(uniform float a[], uniform int count) {
^ @fold +4
^ @function.around +4
            ^^^ @name
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
                ^^^^^^^^^^^^^^^^^ @parameter.inside
                ^^^^^^^^^^^^^^^^^^ @parameter.around
                                   ^^^^^^^^^^^^^^^^^ @parameter.around
                                   ^^^^^^^^^^^^^^^^^ @parameter.inside
                                                      ^ @function.inside +4
    foreach (i = 0 ... count) {
    ^ @fold +2
        a[i] = 1;
    }
}
