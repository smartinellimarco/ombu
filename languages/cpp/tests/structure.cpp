namespace n {
^ @class.around +22
^ @definition.module +22
^ @fold +22
          ^ @name
            ^ @class.inside +22
            ^ @fold +22

template <typename T, int N>
^ @class.around +8
^ @fold +8
          ^^^^^^^^^^ @parameter.inside
          ^^^^^^^^^^^ @parameter.around
                      ^^^^^ @parameter.around
                      ^^^^^ @parameter.inside
class A : B {
^ @class.around +7
^ @definition.class +7
^ @fold +7
      ^ @name
            ^ @class.inside +7
public:
  A() : a(1) {}
  ^ @name
  ^^^ @definition.function
  ^^^^^^^^^^^^^ @function.around
          ^ @parameter.around
          ^ @parameter.inside
             ^^ @function.inside
  ~A();
  ^^ @name
  ^^^^ @definition.function
  int f(int a) {
  ^ @fold +2
  ^ @function.around +2
      ^ @name
      ^^^^^^^^ @definition.function
        ^^^^^ @parameter.around
        ^^^^^ @parameter.inside
               ^ @function.inside +2
    return a;
  }
};

template <typename T>
^ @fold +5
^ @function.around +5
          ^^^^^^^^^^ @parameter.around
          ^^^^^^^^^^ @parameter.inside
T g(T a) {
^ @fold +4
^ @function.around +4
  ^ @name
  ^^^^^^ @definition.function
    ^^^ @parameter.around
    ^^^ @parameter.inside
         ^ @function.inside +4
  return [](int b) {
         ^ @fold +2
         ^ @function.around +2
            ^^^^^ @parameter.around
            ^^^^^ @parameter.inside
                   ^ @function.inside +2
    return b;
  };
}

concept C = true;
^^^^^^^^^^^^^^^^^ @definition.interface
        ^ @name
using D = int;
^^^^^^^^^^^^^^ @definition.type
      ^ @name

}
