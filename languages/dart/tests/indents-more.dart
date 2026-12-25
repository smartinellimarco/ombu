class Test {
  List<String> get progress => [
    '0',
  ];

  void a(int b) {
    b
        .c()
        .d((e) {
          return e;
        });
    switch (b) {
      case 1:
        c();
            ^ 8
      default:
        d();
    }
    final x = switch (b) {
      1 => 2,
      _ => 3,
    };
  }
}
