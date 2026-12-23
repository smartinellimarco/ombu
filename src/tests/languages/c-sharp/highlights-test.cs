using System;
^ @keyword.control.import
            ^ @punctuation.delimiter

namespace Test
^ @keyword.storage.type
          ^^^^ @namespace
{
    public class Point : IShape
    ^^^^^^ @keyword.storage.modifier
           ^^^^^ @keyword.storage.type
                 ^^^^^ @type
                       ^ @punctuation.delimiter
                         ^^^^^^ @type
    {
        private const int Max = 10;
        ^^^^^^^ @keyword.storage.modifier
                ^^^^^ @keyword.storage.modifier
                      ^^^ @type.builtin
                          ^^^ @variable.other.member
                                ^^ @constant.numeric.integer

        public string Name { get; set; }
               ^^^^^^ @type.builtin
                      ^^^^ @variable.other.member
                             ^^^ @keyword

        public async Task<int> Run(string arg, double x = 1.5)
               ^^^^^ @keyword.storage.modifier
                     ^^^^ @type
                               ^^^ @function.method
                                          ^^^ @variable.parameter
                                                          ^^^ @constant.numeric.float
        {
            if (arg == null || !this.Ready)
            ^^ @keyword.control.conditional
                    ^^ @operator
                       ^^^^ @constant.builtin
                                ^^^^ @variable.builtin
                throw new ArgumentException("bad\n");
                ^^^^^ @keyword.control.exception
                      ^^^ @keyword.operator
                          ^^^^^^^^^^^^^^^^^ @constructor
                                            ^^^^ @string
                                                ^^ @constant.character.escape
            foreach (var c in arg)
            ^^^^^^^ @keyword.control.repeat
                           ^^ @keyword.control.repeat
                Console.WriteLine($"{c}", 'a', true);
                        ^^^^^^^^^ @function.method
                                          ^^^ @constant.character
                                               ^^^^ @constant.builtin.boolean
            return await Next();
            ^^^^^^ @keyword.control.return
                   ^^^^^ @keyword.control
                         ^^^^ @function
        }
    }
}
