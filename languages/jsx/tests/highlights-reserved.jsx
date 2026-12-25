import { default as a, if as b } from "c";
^^^^^^ @keyword.control.import
                 ^^ @keyword.control.import
                    ^ @variable
                       ^^ @variable
                          ^^ @keyword.control.import
                             ^ @variable
                                 ^^^^ @keyword.control.import
                                      ^^^ @string
<label class="a" for="b" xlink:for="d">e</label>;
 ^^^^^ @tag
       ^^^^^ @attribute
             ^^^ @string
                 ^^^ @attribute
                     ^^^ @string
                         ^^^^^ @attribute
                               ^^^ @attribute
                                   ^^^ @string
                                          ^^^^^ @tag
<a.default class="a" />;
 ^ @variable
   ^^^^^^^ @constructor
           ^^^^^ @attribute
                 ^^^ @string
