__global__ void add(const float *a, int n) {
^ @fold +4
^ @function.around +4
                ^^^ @name
                ^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
                    ^^^^^^^^^^^^^^ @parameter.inside
                    ^^^^^^^^^^^^^^^ @parameter.around
                                    ^^^^^ @parameter.around
                                    ^^^^^ @parameter.inside
                                           ^ @function.inside +4
  if (n > 0) {
  ^ @fold +2
    run<<<1, 2>>>(a, n);
                  ^ @parameter.inside
                  ^^ @parameter.around
                     ^ @parameter.around
                     ^ @parameter.inside
  }
}

struct Grid {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^^^^ @name
            ^ @class.inside +2
  int width;
};
