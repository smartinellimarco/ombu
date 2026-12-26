class A {
  void b () {
#if C
    d ();
#else
    e ();
#endif
    f (
      1,
      2
    );
  }

  void g () {
    #if C
    d ();
    #endif
  }
}
