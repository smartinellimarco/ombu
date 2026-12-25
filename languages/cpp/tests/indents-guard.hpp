#ifndef A_H
#define A_H

#include <a>

namespace a {
             ^ 0 eof
namespace b {
             ^ 0 eof

// c
    ^ 0 eof
class C {
         ^ 2 eof
  C(int d, int e) :
    d_(d) {}

  void f() {
    g->h =
          ^ 6 eof
      1;
    i.j([k] {
             ^ 6 eof
      if (l)
            ^ 8 eof
        return;
    });
  }

  template <typename M, typename N,
                                   ^ 12 eof
            typename O>
  static inline M *
                   ^ 2 eof
  p();
};

}
}

#endif
