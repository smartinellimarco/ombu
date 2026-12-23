<?php

namespace Foo\Bar;
          ^^^ @namespace
              ^^^ @namespace

use Baz as Baaz;
    ^^^ @type
           ^^^^ @type
use Foo\Baz as Baaz;
    ^^^ @namespace
        ^^^ @type
               ^^^^ @type

use Foo\{Bar, Baz as Baaz};
         ^^^ @type
              ^^^ @type
                     ^^^^ @type

use function foo as fooo;
             ^^^ @function
                    ^^^^ @function
//
use function Foo\foo as fooo;
             ^^^ @namespace
                 ^^^ @function
                        ^^^^ @function
use function Foo\{bar, foo as fooo};
                  ^^^ @function
                       ^^^ @function
                              ^^^^ @function
use const FOO as FOOO;
          ^^^ @constant
                 ^^^^ @constant
use const Foo\FOO as FOOO;
          ^^^ @namespace
              ^^^ @constant
                     ^^^^ @constant
use const Foo\{FOO as FOOO, BAR};
               ^^^ @constant
                      ^^^^ @constant
                            ^^^ @constant

use Foo\Baz\{
    ^^^ @namespace
        ^^^ @namespace
  Bar as Barr,
  ^^^ @type
         ^^^^ @type
  Foo\Bar as Barr,
  ^^^ @namespace
      ^^^ @type
             ^^^^ @type
  function foo as fooo,
           ^^^ @function
                  ^^^^ @function
  function Foo\foo as fooo,
           ^^^ @namespace
               ^^^ @function
                      ^^^^ @function
  const FOO as FOOO,
        ^^^ @constant
               ^^^^ @constant
  const Foo\FOO as FOOO,
        ^^^ @namespace
            ^^^ @constant
                   ^^^^ @constant
};

class Foo {
    public function foo() {
        Bar::foo();
        ^^^ @type
             ^^^ @function.method
        \Bar::foo();
         ^^^ @type
              ^^^ @function.method
        Foo\Bar::foo();
        ^^^ @namespace
            ^^^ @type
                 ^^^ @function.method
        \Foo\Bar::foo();
         ^^^ @namespace
             ^^^ @type
                  ^^^ @function.method
        namespace\Bar::foo();
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @type
                       ^^^ @function.method
        namespace\Foo\Bar::foo();
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @namespace
                      ^^^ @type
                           ^^^ @function.method
        new Bar();
            ^^^ @constructor
        new \Bar();
             ^^^ @constructor
        new Foo\Bar();
            ^^^ @namespace
                ^^^ @constructor
        new \Foo\Bar();
             ^^^ @namespace
                 ^^^ @constructor
        new namespace\Bar();
            ^^^^^^^^^ @keyword.storage.type
                      ^^^ @constructor
        new namespace\Foo\Bar();
            ^^^^^^^^^ @keyword.storage.type
                      ^^^ @namespace
                          ^^^ @constructor
        BAZ;
        ^^^ @constant
        \BAZ;
         ^^^ @constant
        Foo\BAZ;
        ^^^ @namespace
            ^^^ @constant
        \Foo\BAZ;
         ^^^ @namespace
             ^^^ @constant
        namespace\BAZ;
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @constant
        namespace\Foo\BAZ;
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @namespace
                      ^^^ @constant
        foo();
        ^^^ @function
        \foo();
         ^^^ @function
        Foo\foo();
        ^^^ @namespace
            ^^^ @function
        \Foo\foo();
         ^^^ @namespace
             ^^^ @function
        namespace\foo();
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @function
        namespace\Foo\foo();
        ^^^^^^^^^ @keyword.storage.type
                  ^^^ @namespace
                      ^^^ @function
  }
}
