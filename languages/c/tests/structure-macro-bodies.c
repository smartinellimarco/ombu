#define MAKE(x) \
^ @definition.function +4
^ @fold +4
^ @function.around +4
        ^^^^ @name
  static int make_##x(void) \
  ^ @fold +3
  ^ @function.around +3
  ^ @function.inside +3
             ^^^^^^^^ @name
             ^^^^^^^^^^^^^^ @definition.function
                      ^^^^ @parameter.around
                      ^^^^ @parameter.inside
  { \
  ^ @function.inside +2
    return x; \
  }
#define OPEN(x) if (x) {
^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
        ^^^^ @name
                ^^^^^^^^ @function.inside
