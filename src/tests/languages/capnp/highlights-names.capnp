@0xdbb9ad1f14bf0b36;
^^^^^^^^^^^^^^^^^^^ @label
using Cxx = import "/c++.capnp";
^^^^^ @keyword.control.import
      ^^^ @type
          ^ @operator
            ^^^^^^ @keyword.control.import
                    ^^^^^^^^^^ @string.special.path
$Cxx.namespace("foo::bar");
^ @attribute
 ^^^^^^^^^^^^^ @attribute
               ^^^^^^^^^^ @string
const pi :Float32 = 3.14;
^^^^^ @keyword.storage.type
      ^^ @constant
         ^ @punctuation.delimiter
          ^^^^^^^ @type.builtin
                    ^^^^ @constant.numeric.float
struct Date(T) {
^^^^^^ @keyword.storage.type
       ^^^^ @type
            ^ @type.parameter
  year @0 :Int16 = 5;
  ^^^^ @variable.other.member
       ^^ @label
                   ^ @constant.numeric.integer
  name @1 :Text $Json.name("x");
                ^ @attribute
                 ^^^^^^^^^ @attribute
  value :union { none @2 :Void; list @3 :List(T); }
  ^^^^^ @variable.other.member
         ^^^^^ @keyword.storage.type
                 ^^^^ @variable.other.member
                          ^^^^ @type.builtin
                                         ^^^^ @type.builtin
  enum Color { red @0; }
  ^^^^ @keyword.storage.type
       ^^^^^ @type
               ^^^ @type.enum.variant
                   ^^ @label
  place @5 :Foo.Bar = (a = 1, b = .pi, c = true, d = 0x"a1");
            ^^^^^^^ @type
                       ^ @variable.other.member
                                   ^^ @constant
                                           ^^^^ @constant.builtin.boolean
                                                     ^^ @string.special
}
interface Shop extends(Base) {
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
               ^^^^^^^ @keyword
                       ^^^^ @type
  find @0 (name :Text) -> (item :Item);
  ^^^^ @function.method
       ^^ @label
                       ^^ @operator
                           ^^^^ @variable.parameter
                                 ^^^^ @type
}
annotation foo(struct) :Text;
^^^^^^^^^^ @keyword.storage.type
           ^^^ @function.method
               ^^^^^^ @keyword.storage.type
# note
^^^^^^ @comment.line
