<?php

class A {
  public function foo(self $a): self {
                            ^ @variable.parameter
    new self();
        ^^^^ @constructor
    new static();
        ^^^^^^ @constructor
    new parent();
        ^^^^^^ @constructor
    $this->foo();
     ^^^^ @variable.builtin
           ^^^ @function.method
    self::foo();
    ^^^^ @variable.builtin
          ^^^ @function.method
    static::foo();
    ^^^^^^ @keyword.storage.modifier
    parent::foo();
    ^^^^^^ @variable.builtin
    $this->foo;
           ^^^ @variable.other.member
    $this->foo(a: 5);
               ^ @variable.parameter
    A::$foo::$bar;
        ^^^ @variable.other.member
              ^^^ @variable.other.member
  }
}
