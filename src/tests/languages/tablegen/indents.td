class A<
  int a,
  int b
> {
  int c = !add(
    a,
    b
  );
  list<int> d = [
    1,
    2
  ];
}

let e = 1 in {
  def f : A<1, 2>;
}
