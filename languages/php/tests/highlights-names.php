<?php
^^^^^ @keyword.directive
declare(strict_types=1);
^^^^^^^ @keyword
        ^^^^^^^^^^^^ @variable.parameter
                     ^ @constant.numeric.integer
namespace A\B;
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
           ^ @punctuation.delimiter
use C\D as E;
^^^ @keyword.control.import
    ^ @namespace
      ^ @type
        ^^ @keyword.control.import
use function C\f;
               ^ @function
use const C\G;
            ^ @constant
/** a */
^^^^^^^^ @comment.block.documentation
#[Attr(1)]
^^ @attribute
  ^^^^ @attribute
final class Foo extends Bar implements Baz
^^^^^ @keyword.storage.modifier
      ^^^^^ @keyword.storage.type
            ^^^ @type
                ^^^^^^^ @keyword
                        ^^^ @type
                            ^^^^^^^^^^ @keyword
                                       ^^^ @type
{
    use T;
        ^ @type
    const MAX = 1.5;
    ^^^^^ @keyword.storage.modifier
          ^^^ @constant
                ^^^ @constant.numeric.float
    private ?int $a = null;
    ^^^^^^^ @keyword.storage.modifier
            ^ @operator
             ^^^ @type.builtin
                 ^^ @variable.other.member
                      ^^^^ @constant.builtin
    public function __construct(private string $b, ...$c) {}
           ^^^^^^^^ @keyword.function
                    ^^^^^^^^^^^ @constructor
                                        ^^^^^^ @type.builtin
                                               ^^ @variable.parameter
                                                   ^^^ @operator
    public static function go(Foo $d): self
           ^^^^^^ @keyword.storage.modifier
                           ^^ @function.method
                              ^^^ @type
                                  ^^ @variable.parameter
                                       ^^^^ @type.builtin
    {
        if ($d === true) { return new Foo(a: 1); }
        ^^ @keyword.control.conditional
            ^^ @variable.parameter
               ^^^ @operator
                   ^^^^ @constant.builtin.boolean
                           ^^^^^^ @keyword.control.return
                                  ^^^ @keyword.operator
                                      ^^^ @constructor
                                          ^ @variable.parameter
        $this->a = parent::go($e) ?? self::MAX;
        ^^^^^ @variable.builtin
             ^^ @punctuation.delimiter
               ^ @variable.other.member
                   ^^^^^^ @variable.builtin
                           ^^ @function.method
                                  ^^ @operator
                                     ^^^^ @variable.builtin
                                           ^^^ @constant
        foreach ($a as $k => $v) { echo "x {$v}\n", 'y'; continue; }
        ^^^^^^^ @keyword.control.repeat
                    ^^ @keyword.control.repeat
                          ^^ @operator
                                   ^^^^ @keyword
                                            ^^ @variable
                                               ^^ @constant.character.escape
                                                    ^^^ @string
                                                         ^^^^^^^^ @keyword.control.repeat
        $f = fn($x) => $x?->m();
             ^^ @keyword.function
                       ^^ @variable.parameter
                         ^^^ @punctuation.delimiter
                            ^ @function.method
        strlen(PHP_EOL) instanceof Foo;
        ^^^^^^ @function
               ^^^^^^^ @constant
                        ^^^^^^^^^^ @keyword.operator
                                   ^^^ @type
        try { throw $e; } catch (E $e) {} // note
        ^^^ @keyword.control.exception
              ^^^^^ @keyword.control.exception
                          ^^^^^ @keyword.control.exception
                                 ^ @type
                                          ^^^^^^^ @comment.line
    }
}
enum Suit: string { case Hearts = 'H'; }
^^^^ @keyword.storage.type
     ^^^^ @type
                         ^^^^^^ @type.enum.variant
$q = <<<SQL
        ^^^ @label
a $c
  ^^ @variable
SQL;
