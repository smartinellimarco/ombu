import gleam/io
^ @keyword.control.import
       ^ @namespace
            ^ @punctuation.delimiter
             ^ @namespace

import cat as kitten
^ @keyword.control.import
       ^ @namespace
           ^ @keyword
              ^ @namespace

import animal/cat.{Cat, stroke}
^ @keyword.control.import
       ^ @namespace
             ^ @punctuation.delimiter
                 ^ @punctuation.delimiter
                  ^ @punctuation.bracket
                   ^^^ @type.enum.variant
                      ^ @punctuation.delimiter
                        ^^^^^^ @function
                              ^ @punctuation.bracket
