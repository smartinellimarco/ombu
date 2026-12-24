class A {
  // below
  void b ( // after
    int c
  ) {
    // below
    if (c) // after
      d ();
    else {
      // below
      e ( // after
        f
      );
    }
    switch (c) {
      // below
      case 1: // after
        break;
      default:
        // below
        break;
    }
  }
}
