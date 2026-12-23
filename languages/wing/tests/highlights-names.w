// the queue of a shop
^^ @comment.line
   ^^^ @comment.line
       ^^^^^ @comment.line
             ^^ @comment.line
                ^ @comment.line
                  ^^^^ @comment.line
/* old */
^^ @comment.block
   ^^^ @comment.block
       ^^ @comment.block
/// Keeps the **orders**.
^^^ @comment.line.documentation
    ^^^^^ @comment.line.documentation
          ^^^ @comment.line.documentation
              ^ @punctuation.bracket
                ^^^^^^ @markup.bold
                        ^ @comment.line.documentation
bring cloud;
^^^^^ @keyword.control.import
      ^^^^^ @namespace
bring "./shop.w" as shop;
      ^^^^^^^^^^ @string.special.path
                 ^^ @keyword.control.import
                    ^^^^ @namespace

pub inflight interface IStore extends shop.IBase {
^^^ @keyword.storage.modifier
    ^^^^^^^^ @keyword.storage.modifier
             ^^^^^^^^^ @keyword.storage.type
                       ^^^^^^ @type
                              ^^^^^^^ @keyword
                                           ^^^^^ @type
  inflight get(key: str): Json?;
           ^^^ @function.method
               ^^^ @variable.parameter
                    ^^^ @type.builtin
                          ^^^^ @type.builtin
                              ^ @operator
}

struct Order extends Base {
^^^^^^ @keyword.storage.type
       ^^^^^ @type
                     ^^^^ @type
  id: num;
  ^^ @variable.other.member
      ^^^ @type.builtin
  tags: Array<str>;
  ^^^^ @variable.other.member
        ^^^^^ @type.builtin
             ^ @punctuation.bracket
                 ^ @punctuation.bracket
}

enum State { OPEN, Closed }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^^ @type.enum.variant
                   ^^^^^^ @type.enum.variant

pub class Store extends shop.Base impl IStore {
    ^^^^^ @keyword.storage.type
          ^^^^^ @type
                                  ^^^^ @keyword
  pub static var count: num;
      ^^^^^^ @keyword.storage.modifier
             ^^^ @keyword.storage.modifier
                 ^^^^^ @variable.other.member
  internal bucket: cloud.Bucket;
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^^^ @variable.other.member
                         ^^^^^^ @type
  new(name: str, var size: num?, ...rest: Array<any>) {
  ^^^ @constructor
      ^^^^ @variable.parameter
                     ^^^^ @variable.parameter
                                 ^^^ @operator
                                    ^^^^ @variable.parameter
                                                ^^^ @type.builtin
    super(name);
    ^^^^^ @variable.builtin
    this.bucket = new cloud.Bucket(public: true) as "files" in this;
    ^^^^ @variable.builtin
                ^ @operator
                  ^^^ @keyword.operator
                            ^^^^^^ @constructor
                                   ^^^^^^ @variable.parameter
                                           ^^^^ @constant.builtin.boolean
                                                 ^^ @keyword.operator
                                                    ^^^^^^^ @string
                                                            ^^ @keyword.operator
  }
  extern "./helpers.ts" static inflight now(): datetime;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^^^^^^^ @string
                                        ^^^ @function.method
                                               ^^^^^^^^ @type.builtin
  pub inflight get(key: str): Json? {
    let var found: Json? = nil;
    ^^^ @keyword.storage.type
            ^^^^^ @variable
                           ^^^ @constant.builtin
    try {
    ^^^ @keyword.control.exception
      found = this.bucket.getJson("orders/{key}.json");
                          ^^^^^^^ @function.method
                                  ^^^^^^^^ @string
                                          ^ @punctuation.special
                                              ^ @punctuation.special
                                               ^^^^^^ @string
    } catch problem {
      ^^^^^ @keyword.control.exception
            ^^^^^^^ @variable
      log("no order: {problem}");
      ^^^ @function.builtin
          ^^^ @string
              ^^^^^^ @string
                              ^ @string
      throw "gone";
      ^^^^^ @keyword.control.exception
            ^^^^^^ @string
    } finally {
      ^^^^^^^ @keyword.control.exception
      found = super.get(key);
    }
    return found;
    ^^^^^^ @keyword.control.return
  }
}

let queue = new cloud.Queue(timeout: 30s, retention: 1.5h);
    ^^^^^ @variable
                      ^^^^^ @constructor
                            ^^^^^^^ @variable.parameter
                                     ^^ @constant.numeric.integer
                                       ^ @constant.numeric
                                          ^^^^^^^^^ @variable.parameter
                                                     ^^^ @constant.numeric.float
                                                        ^ @constant.numeric
let store = new Store("main") as "Store";
    ^^^^^ @variable
                ^^^^^ @constructor
                      ^^^^^^ @string
                                 ^^^^^^^ @string
let sizes = MutMap<num>{ "a" => 1, "b" => 2 };
    ^^^^^ @variable
            ^^^^^^ @type.builtin
                         ^^^ @string
                             ^^ @operator
                                ^ @constant.numeric.integer
                                   ^^^ @string
                                          ^ @constant.numeric.integer
let list = Array<num>[1, 2_000];
    ^^^^ @variable
                         ^^^^^ @constant.numeric.integer
let data = Json { name: "x", "size": sizes.size(), list };
    ^^^^ @variable
                  ^^^^ @variable.other.member
                        ^^^ @string
                             ^ @variable.other.member
                              ^^^^ @variable.other.member
                                           ^^^^ @function.method
let order = Order { id: 1, tags: ["a"] };
    ^^^^^ @variable
let raw = #"no {holes}";
    ^^^ @variable
          ^^^^ @string
               ^^^^^^^^ @string
let place = @dirname;
    ^^^^^ @variable
            ^^^^^^^^ @constant.builtin
let state = State.OPEN;
    ^^^^^ @variable
let lazy = () => { return shop.open(cloud); };
    ^^^^ @variable
                               ^^^^ @function.method
if let var first = list.tryAt(0) { log("{first}"); } else if let second = list.tryAt(1) { log(second); }
^^ @keyword.control.conditional
           ^^^^^ @variable
                        ^^^^^ @function.method
                              ^ @constant.numeric.integer
                                                     ^^^^ @keyword.control.conditional
                                                                 ^^^^^^ @variable

queue.setConsumer(inflight (message: str): void => {
      ^^^^^^^^^^^ @function.method
                            ^^^^^^^ @variable.parameter
                                           ^^^^ @type.builtin
  lift { store.bucket: [getJson, put], queue: push } {
  ^^^^ @keyword
                                 ^^^ @function.method
                                              ^^^^ @function.method
    for i in 0..=10 {
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
              ^^^ @operator
                 ^^ @constant.numeric.integer
      if i > 5 && !(i == 7) || i % 2 != 0 { continue; } else { break; }
           ^ @operator
             ^ @constant.numeric.integer
               ^^ @operator
                  ^ @operator
                      ^^ @operator
                         ^ @constant.numeric.integer
                            ^^ @operator
                                 ^ @operator
                                     ^^ @operator
                                            ^^^^^^^^ @keyword.control.repeat
                                                               ^^^^^ @keyword.control.repeat
    }
  }
  while queue?.approxSize() ?? 0 >= 1 { count += 1; }
  ^^^^^ @keyword.control.repeat
               ^^^^^^^^^^ @function.method
                            ^^ @operator
                                 ^^ @operator
                                        ^^^^^ @variable
                                              ^^ @operator
  if let found = store.get(message) {
    log(found.get("id").asStr()!);
                  ^^^^ @string
                        ^^^^^ @function.method
  }
  await defer store.get("a" + "b");
  ^^^^^ @keyword.control
        ^^^^^ @keyword.control
                            ^ @operator
  assert(-1 * 2 / 3 - 4 ** 2 <= 5);
  ^^^^^^ @function.builtin
         ^ @operator
            ^ @operator
                ^ @operator
                  ^ @constant.numeric.integer
                      ^ @constant.numeric.integer
                        ^^ @operator
                             ^^ @operator
}, MAX_SIZE);
   ^^^^^^^^ @constant

test "it stores" {
^^^^ @keyword
     ^^^ @string
         ^^^^^^^ @string
  let matcher = regex.compile("[a-z]+\n");
      ^^^^^^^ @variable
                ^^^^^ @variable
                      ^^^^^^^ @function.method
                                ^ @constant.character
                                  ^ @constant.character
                                     ^^ @constant.character.escape
  expect.equal(matcher.test("a"), true);
  ^^^^^^ @variable
         ^^^^^ @function.method
                       ^^^^ @function.method
}
