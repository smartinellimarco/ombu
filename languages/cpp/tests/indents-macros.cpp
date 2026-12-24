TEST(Shape, Area)
NO_ANALYSIS {
  FOREACH(auto a, all) {
    use(a);
  }

  EXPECT_DEATH(
    {
      run();
    },
    "no");
}

struct Box {
#if A
  int a() {
#else
  int b() {
#endif
    return 1;
  }

  int c;
};
