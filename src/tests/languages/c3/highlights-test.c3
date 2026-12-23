module test::app;
^ @keyword.storage.type
             ^^^ @namespace

import std::io;
^ @keyword.control.import
            ^^ @namespace

const int LIMIT = 10;
^ @keyword.storage.modifier
      ^^^ @type.builtin
          ^^^^^ @constant
                  ^^ @constant.numeric.integer

struct Point
^ @keyword.storage.type
       ^^^^^ @type
{
    float x;
    ^^^^^ @type.builtin
          ^ @variable.other.member
}

fn int Point.add(Point* self, int n = 2)
^ @keyword.function
       ^^^^^ @type
             ^^^ @function.method
                                  ^ @variable.parameter
{
    foreach (i, x : list)
    ^^^^^^^ @keyword.control.repeat
    {
        if (n == 1 && self != null)
        ^^ @keyword.control.conditional
                   ^^ @operator
                              ^^^^ @constant.builtin
        {
            io::printn("a\n");
            ^^ @namespace
                ^^^^^^ @function
                       ^^ @string
                         ^^ @constant.character.escape
        }
    }
    return n;
    ^^^^^^ @keyword.control.return
           ^ @variable.parameter
}
