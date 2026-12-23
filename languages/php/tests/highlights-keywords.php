<?php

namespace Foo\Bar;
  ^^^^^^^ @keyword.storage.type

use Foo\Baz as Baaz;
  ^ @keyword.control.import
            ^^ @keyword.control.import

use function Foo\foo as fooo;
    ^^^^^^^^ @keyword.function

use const Foo\FOO as FOOO;
    ^^^^^ @keyword.storage.modifier

use Foo\Baz\{
  function foo,
  ^^^^^^^^ @keyword.function
  const FOO,
  ^^^^^ @keyword.storage.modifier
};

abstract class A
{
  protected readonly static $a;
  ^^^^^^^^^ @keyword.storage.modifier
            ^^^^^^^^ @keyword.storage.modifier
                     ^^^^^^ @keyword.storage.modifier
  public static function foo(): static {}
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^ @keyword.storage.modifier
                ^^^^^^^^ @keyword.function
                         ^^^ @function.method
                                ^^^^^^ @type.builtin
}

class B extends A implements T
      ^ @type
        ^^^^^^^ @keyword
                  ^^^^^^^^^^ @keyword
{
  use T, U {
  ^^^ @keyword.control.import
    U::small insteadof T;
    ^ @type
       ^^^^^ @function.method
             ^^^^^^^^^ @keyword
                       ^ @type
    T::big as protected tBig;
    ^ @type
       ^^^ @function.method
           ^^ @keyword
              ^^^^^^^^^ @keyword.storage.modifier
                        ^^^^ @function.method
    big as private tBig;
    ^^^ @function.method
        ^^ @keyword
           ^^^^^^^ @keyword.storage.modifier
                   ^^^^ @function.method
  }
  public function foo(callable $call): self
                      ^^^^^^^^ @type.builtin
                                       ^^^^ @type.builtin
  {
    static $a;
    ^^^^^^ @keyword.storage.modifier
    yield $a;
    ^^^^^ @keyword.control.return
    yield from $a;
          ^^^^ @keyword.control.return
    print "a";
    ^^^^^ @keyword
    print("a");
    ^^^^^ @keyword
    exit;
    ^^^^ @keyword.control.return
    exit();
    ^^^^ @keyword.control.return
    exit(1);
    ^^^^ @keyword.control.return
  }
}
