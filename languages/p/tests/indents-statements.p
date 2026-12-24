machine A {
  start state B
  {
    entry {
      if (c)
        d = 1;
      else if (e)
        f(1);
      else
        g(2);
      while (h)
        i(3);
    }
  }
}

Lemma j {
  invariant k:
    forall (l: m) :: n(l);
}

enum o {
  p,
  q
}

test r [main=s]:
  (union t, u);

fun v() {
  receive {
    case w: (x: int) {
      assert y,
        format("z {0}",
          x);
    }
  }
}
