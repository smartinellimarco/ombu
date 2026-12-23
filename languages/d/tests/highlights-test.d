module app;
^ @keyword.storage.type
       ^^^ @namespace

import std.stdio;
^ @keyword.control.import
       ^^^ @namespace

struct Point
^ @keyword.storage.type
       ^^^^^ @type
{
    int x = 1;
    ^^^ @type.builtin
        ^ @variable.other.member
            ^ @constant.numeric.integer
}

int add(int a, double b)
    ^^^ @function
            ^ @variable.parameter
{
    foreach (i; 0 .. 10)
    ^^^^^^^ @keyword.control.repeat
                ^ @constant.numeric.integer
    {
        if (a > 1 && b < 2.5)
        ^^ @keyword.control.conditional
                  ^^ @operator
                         ^^^ @constant.numeric.float
            writeln("a\n", 'c', true, null);
            ^^^^^^^ @function
                    ^^ @string
                           ^^^ @constant.character
                                ^^^^ @constant.builtin.boolean
                                      ^^^^ @constant.builtin
    }
    return a;
    ^^^^^^ @keyword.control.return
}
