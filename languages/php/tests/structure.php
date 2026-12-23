<?php
// a
^^^^ @comment.around
^^^^ @comment.inside
class A
^ @class.around +8
^ @definition.class +8
^ @fold +8
      ^ @name
{
^ @class.inside +7
    const B = 1;
          ^ @name
          ^^^^^ @definition.constant

    public function testF($a, $b)
    ^ @definition.method +3
    ^ @fold +3
    ^ @function.around +3
    ^ @test.around +3
                    ^^^^^ @name
                          ^^ @parameter.inside
                          ^^^ @parameter.around
                              ^^ @parameter.around
                              ^^ @parameter.inside
    {
    ^ @fold +2
    ^ @function.inside +2
    ^ @test.inside +2
        return g([1, 'k' => 2], $a);
                 ^^^^^^^^^^^^^ @parameter.inside
                 ^^^^^^^^^^^^^^ @parameter.around
                  ^ @entry.inside
                  ^^ @entry.around
                     ^^^^^^^^ @entry.around
                            ^ @entry.inside
                                ^^ @parameter.around
                                ^^ @parameter.inside
    }
}

enum E: int
^ @class.around +3
^ @definition.class +3
^ @fold +3
     ^ @name
{
^ @class.inside +2
    case C = 1;
    ^^^^^^^^^^^ @entry.around
    ^^^^^^^^^^^ @entry.inside
}

function f()
^ @definition.function +6
^ @fold +6
^ @function.around +6
         ^ @name
{
^ @fold +5
^ @function.inside +5
    return match (1) {
           ^ @fold +3
        1 => 2,
        ^^^^^^ @entry.around
             ^ @entry.inside
        default => 3,
        ^^^^^^^^^^^^ @entry.around
                   ^ @entry.inside
    };
}
