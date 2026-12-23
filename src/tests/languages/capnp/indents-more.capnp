struct Date {
  year @0 :Int16 =
    5;
  value :union {
    a @1 :Void;
    b @2 :Void;
  }
  place @3 :Place = (
    a = 1,
    b = [
      1,
      2
    ]
  );
}

interface Shop {
  find @0 (
    name :Text,
    size :Int8
  ) -> (
    item :Item
  );
}
