bring cloud;

class Store impl cloud.IStore {
  name: str;

  new(
    name: str,
    size: num
  ) {
    this.name = name;
  }

  inflight get(key: str) {
    if key == "a" {
      return nil;
    } else if key == "b" {
      return 1;
    } else {
      for i in 0..10 {
        log(
          "one",
          i
        );
      }
    }
  }
}

struct Order {
  id: num;
}

let sizes = {
  a: 1,
  b: [
    1,
    2
  ]
};

queue.setConsumer(inflight (message) => {
  let found = Order {
    id: 1
  };
  try {
    store.get(message);
  } catch problem {
    log(problem);
  }
});
