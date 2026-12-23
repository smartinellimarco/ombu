namespace A;
^^^^^^^^^^^^ @definition.module
          ^ @name
// b
^ @comment.around +1
^ @fold +1
^^^^ @comment.inside
// c
^^^^ @comment.inside
type D = shape('e' => int, 'f' => string);
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
               ^^^^^^^^^^^ @entry.around
                      ^^^ @entry.inside
                           ^^^^^^^^^^^^^ @entry.around
                                  ^^^^^^ @entry.inside

<<G>>
^ @class.around +15
^ @definition.class +15
class H<Ti, Tj> {
      ^ @name
        ^^ @parameter.inside
        ^^^ @parameter.around
            ^^ @parameter.around
            ^^ @parameter.inside
                ^ @class.inside +14
                ^ @fold +14
  const int K = 1;
            ^ @name
            ^^^^^ @definition.constant
  private int $l = 2;
              ^^ @name
              ^^^^^^ @definition.field

  public function testM(int $n, vec<int> $o): void {
  ^ @definition.method +9
  ^ @function.around +9
  ^ @test.around +9
                  ^^^^^ @name
                        ^^^^^^ @parameter.inside
                        ^^^^^^^ @parameter.around
                                ^^^^^^^^^^^ @parameter.around
                                ^^^^^^^^^^^ @parameter.inside
                                    ^^^ @parameter.around
                                    ^^^ @parameter.inside
                                                   ^ @fold +9
                                                   ^ @function.inside +9
                                                   ^ @test.inside +9
    $p = dict['a' => 1, 'b' => vec[3, 4]];
              ^^^^^^^^^ @entry.around
                     ^ @entry.inside
                        ^^^^^^^^^^^^^^^^ @entry.around
                               ^^^^^^^^^ @entry.inside
                                   ^ @entry.inside
                                   ^^ @entry.around
                                      ^ @entry.around
                                      ^ @entry.inside
    $q = shape('e' => 1, 'f' => 'r');
               ^^^^^^^^^ @entry.around
                      ^ @entry.inside
                         ^^^^^^^^^^ @entry.around
                                ^^^ @entry.inside
    $s = $t ==> $t(tuple(1, 2));
         ^^ @parameter.around
         ^^ @parameter.inside
         ^^^^^^^^^^^^^^^^^^^^^^ @function.around
                ^^^^^^^^^^^^^^^ @function.inside
                   ^^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^^ @parameter.inside
                         ^ @entry.inside
                         ^^ @entry.around
                            ^ @entry.around
                            ^ @entry.inside
    return
      <div>
      ^ @fold +3
      ^ @xml-element.around +3
           ^ @xml-element.inside +3
        <br />
        ^^^^^^ @xml-element.around
        u
      </div>;
  }
}

enum V: int {
^ @class.around +2
^ @definition.enum +2
^ @fold +2
     ^ @name
  W = 1;
  ^ @name
  ^^^^^^ @definition.constant
  ^^^^^^ @entry.around
      ^ @entry.inside
}

interface X {}
^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^ @definition.interface
          ^ @name
            ^^ @class.inside
trait Y {}
^^^^^^^^^^ @class.around
^^^^^^^^^^ @definition.class
      ^ @name
        ^^ @class.inside
function z(): void {}
^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^ @function.around
         ^ @name
                   ^^ @function.inside
