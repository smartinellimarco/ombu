<?php
^^^^^ @keyword.directive
class A {
^^^^^ @keyword.storage.type
      ^ @type
    const STATIC = 1;
    ^^^^^ @keyword.storage.modifier
          ^^^^^^ @constant
                 ^ @operator
                   ^ @constant.numeric.integer
    const static B = 2;
    ^^^^^ @keyword.storage.modifier
          ^^^^^^ @type.builtin
                 ^ @constant
                   ^ @operator
                     ^ @constant.numeric.integer
}
