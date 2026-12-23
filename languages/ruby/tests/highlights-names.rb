#!/usr/bin/env ruby
^^^^^^^^^^^^^^^^^^^ @keyword.directive
# frozen_string_literal: true
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
require "a"
^^^^^^^ @keyword.control.import
module Mod
^^^^^^ @keyword.storage.type
       ^^^ @namespace
  class Foo < Bar::Baz
  ^^^^^ @keyword.storage.type
        ^^^ @type
            ^ @operator
              ^^^ @type
                 ^^ @punctuation.delimiter
                   ^^^ @type
    include Enumerable
    ^^^^^^^ @function.builtin
    attr_reader :a
    ^^^^^^^^^^^ @function.builtin
                ^^ @string.special.symbol
    MAX = 10
    ^^^ @constant
          ^^ @constant.numeric.integer
    @@b = 1.5
    ^^^ @variable.other.member
          ^^^ @constant.numeric.float
    private
    ^^^^^^^ @keyword.storage.modifier
    def run(a, b = nil, *c, d: false, &e)
    ^^^ @keyword.function
        ^^^ @function.method
            ^ @variable.parameter
                   ^^^ @constant.builtin
                            ^ @variable.parameter
                               ^^^^^ @constant.builtin.boolean
      x = a + @y
      ^ @variable
          ^ @variable.parameter
              ^^ @variable.other.member
      foo unless x.size == $stdout
      ^^^ @function.method
          ^^^^^^ @keyword.control.conditional
                 ^ @variable
                   ^^^^ @function.method
                        ^^ @operator
                           ^^^^^^^ @variable.builtin
      puts "a #{x}\n", 'b'
      ^^^^ @function.builtin
                ^ @variable
                  ^^ @constant.character.escape
                       ^^^ @string
      { k: 1, :s => /a+/i, "q": self }
        ^ @string.special.symbol
         ^ @punctuation.delimiter
              ^^ @string.special.symbol
                 ^^ @operator
                              ^ @punctuation.delimiter
                                ^^^^ @variable.builtin
      [1].each do |i| yield i end
               ^^ @keyword
                  ^ @punctuation.bracket
                   ^ @variable.parameter
                    ^ @punctuation.bracket
                      ^^^^^ @keyword.control.return
                            ^ @variable.parameter
                              ^^^ @keyword
      raise Error, `ls` if block_given?
      ^^^^^ @keyword.control.exception
            ^^^^^ @type
                        ^^ @keyword.control.conditional
                           ^^^^^^^^^^^^ @function.builtin
    end
    ^^^ @keyword.function
    def self.go; super; end
        ^^^^ @variable.builtin
             ^^ @function.method
                 ^^^^^ @variable.builtin
                        ^^^ @keyword.function
    begin; rescue E => e; ensure; end
    ^^^^^ @keyword
           ^^^^^^ @keyword.control.exception
                    ^^ @operator
                       ^ @variable
                          ^^^^^^ @keyword.control.exception
    case x when 1 then 2 else 3 end
    ^^^^ @keyword.control.conditional
           ^^^^ @keyword.control.conditional
                  ^^^^ @keyword.control.conditional
                         ^^^^ @keyword.control.conditional
    while true do next end
    ^^^^^ @keyword.control.repeat
          ^^^^ @constant.builtin.boolean
               ^^ @keyword
                  ^^^^ @keyword.control.repeat
    return defined?(@a) && not __FILE__
    ^^^^^^ @keyword.control.return
           ^^^^^^^^ @keyword.operator
                        ^^ @operator
                           ^^^ @keyword.operator
                               ^^^^^^^^ @constant.builtin
    %w(a b).map(&:c)
       ^ @string
            ^^^ @function.method
  end
end
