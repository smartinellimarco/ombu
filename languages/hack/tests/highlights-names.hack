<<file: __EnableUnstableFeatures('expression_trees')>>
^^^^^^ @attribute
        ^^^^^^^^^^^^^^^^^^^^^^^^ @attribute
                                 ^^^^^^^^^^^^^^^^^^ @string
                                                    ^^ @attribute
/** Orders of the shop. */
^^^ @comment.block.documentation
    ^^^^^^ @comment.block.documentation
           ^^ @comment.block.documentation
              ^^^ @comment.block.documentation
                  ^^^^^ @comment.block.documentation
                        ^^ @comment.block.documentation
namespace Shop\Orders;
^^^^^^^^^ @keyword.storage.type
          ^^^^ @namespace
               ^^^^^^ @namespace

use namespace HH\Lib\{C, Vec};
^^^ @keyword.control.import
    ^^^^^^^^^ @keyword.control.import
              ^^ @namespace
                 ^^^ @namespace
                      ^ @namespace
                         ^^^ @namespace
use namespace HH\Lib\Str as Text;
                     ^^^ @namespace
                         ^^ @keyword.control.import
                            ^^^^ @namespace
use function Shop\Tools\{log, trace as follow};
    ^^^^^^^^ @keyword.control.import
                  ^^^^^ @namespace
                         ^^^ @function
                              ^^^^^ @function
                                       ^^^^^^ @function
use type Shop\Money;
    ^^^^ @keyword.control.import
              ^^^^^ @type
use const Shop\LIMIT;
    ^^^^^ @keyword.control.import
               ^^^^^ @constant
use Shop\Old;
         ^^^ @type

require_once 'vendor/autoload.hack';
^^^^^^^^^^^^ @keyword.control.import
             ^^^^^^^^^^^^^^^^^^^^^^ @string

newtype OrderId as arraykey = int;
^^^^^^^ @keyword.storage.type
        ^^^^^^^ @type
                ^^ @keyword.operator
                   ^^^^^^^^ @type.builtin
                            ^ @operator
                              ^^^ @type.builtin
type Row = shape('id' => int, ?'note' => ?string, ...);
^^^^ @keyword.storage.type
     ^^^ @type
           ^^^^^ @type.builtin
                 ^^^^ @string
                              ^ @operator
                               ^^^^^^ @string
                                          ^^^^^^ @type.builtin
                                                  ^^^ @operator
type Handler<T> = (function(inout int, T...): Awaitable<void>);
     ^^^^^^^ @type
            ^ @punctuation.bracket
             ^ @type.parameter
              ^ @punctuation.bracket
                   ^^^^^^^^ @keyword.function
                            ^^^^^ @keyword.storage.modifier
                                              ^^^^^^^^^ @type.builtin
                                                        ^^^^ @type.builtin

const int MAX_ROWS = 10;
^^^^^ @keyword.storage.modifier
          ^^^^^^^^ @constant
                     ^^ @constant.numeric.integer

enum Status: string as string {
^^^^ @keyword.storage.type
     ^^^^^^ @type
  DRAFT = 'draft';
  ^^^^^ @type.enum.variant
          ^^^^^^^ @string
  Sent = 'sent';
  ^^^^ @type.enum.variant
         ^^^^^^ @string
}

enum class Field: \HH\MemberOf<this, IField> {
     ^^^^^ @keyword.storage.type
           ^^^^^ @type
                      ^^^^^^^^ @type
                               ^^^^ @type.builtin
                                     ^^^^^^ @type
  Column Name = new Column('name');
  ^^^^^^ @type
         ^^^^ @type.enum.variant
                ^^^ @keyword.operator
                    ^^^^^^ @constructor
                           ^^^^^^ @string
}

abstract enum class Base: IField {
^^^^^^^^ @keyword.storage.modifier
                    ^^^^ @type
  abstract int Size;
               ^^^^ @type.enum.variant
}

interface HasTotal extends \IDisposable {
^^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @type
                   ^^^^^^^ @keyword
                            ^^^^^^^^^^^ @type
  public function total(): float;
  ^^^^^^ @keyword.storage.modifier
                  ^^^^^ @function.method
                           ^^^^^ @type.builtin
}

trait Loggable implements HasTotal {
^^^^^ @keyword.storage.type
      ^^^^^^^^ @type
               ^^^^^^^^^^ @keyword
  require extends Model;
  ^^^^^^^ @keyword
                  ^^^^^ @type
  require implements HasTotal;
}

<<__ConsistentConstruct, Table('orders')>>
^^^^^^^^^^^^^^^^^^^^^^^ @attribute
                         ^^^^^ @attribute
                               ^^^^^^^^ @string
abstract final class Order<reify T as Row, +Tv super nothing> extends Model implements HasTotal {
         ^^^^^ @keyword.storage.modifier
                     ^^^^^ @type
                           ^^^^^ @keyword.storage.modifier
                                           ^ @operator
                                            ^^ @type.parameter
                                               ^^^^^ @keyword
                                                     ^^^^^^^ @type.builtin
  use Loggable, Printable {
  ^^^ @keyword
                ^^^^^^^^^ @type
    Loggable::log insteadof Printable;
              ^^^ @function.method
                  ^^^^^^^^^ @keyword
    show as protected display;
    ^^^^ @function.method
            ^^^^^^^^^ @keyword.storage.modifier
                      ^^^^^^^ @function.method
  }

  const type TKey = int;
             ^^^^ @type
  abstract const ctx C super [rx] = [defaulted];
                 ^^^ @keyword.storage.type
                     ^ @type
                              ^^ @type
                                     ^^^^^^^^^ @type
  const string TABLE = 'orders';
               ^^^^^ @constant
  private static ?vec<Order> $cache = null;
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.modifier
                  ^^^ @type.builtin
                             ^^^^^^ @variable.other.member
                                      ^^^^ @constant.builtin
  protected dict<string, mixed> $rows = dict[];
            ^^^^ @type.builtin
                         ^^^^^ @type.builtin
                                ^^^^^ @variable.other.member

  public function __construct(private int $id, ~string ...$names) {}
                  ^^^^^^^^^^^ @constructor
                                          ^^^ @variable.parameter
                                               ^ @operator
                                                          ^^^^^^ @variable.parameter

  <<__Memoize>>
  ^^^^^^^^^^^^^ @attribute
  public static async function genAll(int $first = 0, inout num $left)[io, $f::C]: Awaitable<vec<Order>> where T = Row {
                ^^^^^ @keyword
                               ^^^^^^ @function.method
                                          ^^^^^^ @variable.parameter
                                                   ^ @constant.numeric.integer
                                                            ^^^ @type.builtin
                                                                ^^^^^ @variable.parameter
                                                                       ^^ @type
                                                                           ^^ @variable
                                                                               ^ @constant
                                                                                                         ^^^^^ @keyword
    $rows = await self::genRows<int>($first);
    ^^^^^ @variable
            ^^^^^ @keyword.control
                  ^^^^ @variable.builtin
                        ^^^^^^^ @function.method
    $this->rows['a'] = $rows ?? static::$cache;
    ^^^^^ @variable.builtin
           ^^^^ @variable.other.member
                ^^^ @string
                             ^^ @operator
                                ^^^^^^ @variable.builtin
    $names = Vec\map($rows, $row ==> $row->name)
    ^^^^^^ @variable
                 ^^^ @function
                            ^^^^ @variable.parameter
                                 ^^^ @operator
                                           ^^^^ @variable.other.member
      |> Vec\filter($$, async (string $n): Awaitable<bool> ==> $n !== "x\n");
      ^^ @operator
             ^^^^^^ @function
                    ^^ @variable.builtin
                                      ^^ @variable.parameter
                                                     ^^^^ @type.builtin
                                                                  ^^^ @operator
                                                                      ^^ @string
                                                                        ^^ @constant.character.escape
                                                                          ^ @string
    concurrent {
    ^^^^^^^^^^ @keyword
      await log($names);
      await trace<int>($names);
      await $this->genNames<int>($names);
                   ^^^^^^^^ @function.method
      $copy = $this->print || self::check(__CLASS__);
      ^^^^^ @variable
                     ^^^^^ @variable.other.member
                           ^^ @operator
                                    ^^^^^ @function.method
                                          ^^^^^^^^^ @constant.builtin
      $key = clone $copy->vec;
      ^^^^ @variable
             ^^^^^ @keyword
                          ^^^ @variable.other.member
      $done = false;
      ^^^^^ @variable
              ^^^^^ @constant.builtin.boolean
    }
    await using $lock = new Lock<string>($this?->id);
          ^^^^^ @keyword
                ^^^^^ @variable
                            ^^^^ @constructor
                                                 ^^ @variable.other.member
    foreach ($rows as $key => $row) {
    ^^^^^^^ @keyword.control.repeat
                   ^^ @keyword.control.repeat
                              ^^^^ @variable
      if ($key is int && !($row as nonnull)->isOpen()) {
      ^^ @keyword.control.conditional
               ^^ @keyword.operator
                      ^^ @operator
                         ^ @operator
                                   ^^^^^^^ @type.builtin
                                             ^^^^^^ @function.method
        continue;
        ^^^^^^^^ @keyword.control.repeat
      } else if ($row ?as Order === null) {
        ^^^^ @keyword.control.conditional
                      ^ @keyword.operator
                                ^^^ @operator
        break;
        ^^^^^ @keyword.control.repeat
      } elseif ($first <=> 1 || 0x1F % 2.5e3) {
        ^^^^^^ @keyword.control.conditional
                       ^^^ @operator
                           ^ @constant.numeric.integer
                                ^^^^ @constant.numeric.integer
                                     ^ @operator
                                       ^^^^^ @constant.numeric.float
        $left += 1;
              ^^ @operator
      }
    }
    for ($i = 0; $i < MAX_ROWS; $i++) {
    ^^^ @keyword.control.repeat
         ^^ @variable
                    ^ @operator
                                  ^^ @operator
      echo $i . Text\length('a');
      ^^^^ @keyword
              ^ @operator
                     ^^^^^^ @function
    }
    do { $i--; } while ($i > 0);
    ^^ @keyword.control.repeat
           ^^ @operator
                 ^^^^^ @keyword.control.repeat
                           ^ @operator
    switch ($status) {
    ^^^^^^ @keyword.control.conditional
            ^^^^^^^ @variable
      case Status::DRAFT:
      ^^^^ @keyword.control.conditional
                   ^^^^^ @constant
      case Status::Sent:
        return Vector {1, 2};
        ^^^^^^ @keyword.control.return
               ^^^^^^ @constructor
                          ^ @constant.numeric.integer
      default:
      ^^^^^^^ @keyword.control.conditional
        throw new \Exception(Order::class);
        ^^^^^ @keyword.control.exception
                   ^^^^^^^^^ @constructor
                                    ^^^^^ @keyword
    }
    try {
    ^^^ @keyword.control.exception
      invariant(C\count($names) > 0, 'none');
      ^^^^^^^^^ @function.builtin
                  ^^^^^ @function
                                     ^^^^^^ @string
    } catch (Exception $e) {
      ^^^^^ @keyword.control.exception
             ^^^^^^^^^ @type
                       ^^ @variable
      print $e;
      ^^^^^ @keyword
    } finally {
      ^^^^^^^ @keyword.control.exception
      unset($i);
      ^^^^^ @keyword
    }
    $pair = tuple(true, (float)$i);
    ^^^^^ @variable
            ^^^^^ @type.builtin
                  ^^^^ @constant.builtin.boolean
    list($a, $_) = $pair;
    ^^^^ @keyword
         ^^ @variable
             ^^ @variable.builtin
    $total = $a ? -$a : ~$first << 2;
    ^^^^^^ @variable
                  ^ @operator
                      ^ @operator
                                ^^ @operator
    $fun = function(int $x): int use ($a) { return $x ** 2; };
    ^^^^ @variable
                        ^^ @variable.parameter
                                                      ^^ @operator
    $matcher = re"/^[a-z]+$/";
    ^^^^^^^^ @variable
               ^^ @string.special
                 ^^ @string.regexp
                   ^ @operator
                     ^ @constant.character
                       ^ @constant.character
                          ^ @operator
                           ^^ @string.regexp
    $label = Field#Name;
    ^^^^^^ @variable
    $tree = Sql`$a + 1`;
    ^^^^^ @variable
            ^^^ @type
               ^ @punctuation.special
    $text = <<<EOT
    ^^^^^ @variable
            ^^^ @operator
               ^^^ @string
Dear $name, {$order->total()} pesos
^^^^ @string
     ^^^^^ @variable
          ^ @string
            ^ @punctuation.special
             ^^^^^^ @variable
                            ^ @punctuation.special
                              ^^^^^ @string
EOT;
    yield $key => $fun($a);
    ^^^^^ @keyword.control.return
                  ^^^^ @function
    return $this->type;
                  ^^^^ @variable.other.member
  }
}

final xhp class card extends element {
      ^^^ @keyword.storage.modifier
                ^^^^ @type
                             ^^^^^^^ @type
  attribute string title @required, enum {'a', 'b'} kind = 'a';
  ^^^^^^^^^ @keyword.storage.type
                   ^^^^^ @attribute
                         ^^^^^^^^^ @attribute
                                               ^^^ @string
                                                    ^^^^ @attribute
  children (:head, body*);
  ^^^^^^^^ @keyword.storage.type
            ^ @tag
             ^^^^ @tag
                   ^^^^ @tag
                       ^ @operator
  category %flow;
  ^^^^^^^^ @keyword.storage.type
           ^^^^^ @label

  public function render(): node {
                  ^^^^^^ @function.method
                            ^^^^ @type
    return
      <div class="card" {...$this} id={$this->:title}>
       ^^^ @tag
           ^^^^^ @attribute
                 ^^^^^^ @string
                                   ^^ @attribute
                                               ^^^^^ @tag
        <!-- the title -->
        ^^^^ @comment.block
             ^^^ @comment.block
                 ^^^^^ @comment.block
                       ^^^ @comment.block
        Hello {$this->name}
        <ui:button />
         ^^ @tag
            ^^^^^^ @tag
                   ^ @punctuation.bracket
      </div>;
  }
}
