# doc
^^^^^ @comment.line.documentation
module Kemal
^^^^^^ @keyword.storage.type
       ^^^^^ @namespace
  class Bee(T) < Cat
  ^^^^^ @keyword.storage.type
        ^^^ @type
            ^ @type.parameter
               ^ @operator
                 ^^^ @type
    include Dog
    ^^^^^^^ @keyword.control.import
    getter name : String, x = 1
    ^^^^^^ @function.builtin
           ^^^^ @variable.other.member
                ^ @punctuation.delimiter
                  ^^^^^^ @type
                          ^ @variable.other.member
                            ^ @operator
                              ^ @constant.numeric.integer
    @zed = 2.5
    ^^^^ @variable.other.member
           ^^^ @constant.numeric.float
    LIMIT = 3
    ^^^^^ @constant
    def initialize(@name : String, *args, b = 1, &block : Int32 -> Nil) : Nil forall U
    ^^^ @keyword.function
        ^^^^^^^^^^ @function
                                   ^ @operator
                                    ^^^^ @variable.parameter
                                                  ^^^^^ @variable.parameter
                                                                ^^ @operator
                                                                              ^^^^^^ @keyword.storage.modifier
                                                                                     ^ @type.parameter
      super
      ^^^^^ @variable.builtin
      foo.bar(1, k: 2) { |x| x + 1 }
         ^ @punctuation.delimiter
          ^^^ @function.method
                 ^ @variable.parameter
                          ^ @variable.parameter
                             ^ @variable.parameter
                               ^ @operator
      if a == nil && !b
      ^^ @keyword.control.conditional
           ^^ @operator
              ^^^ @constant.builtin
                  ^^ @operator
                     ^ @operator
        puts "a#{x}\n"
        ^^^^ @function.builtin
               ^^ @punctuation.special
                  ^ @punctuation.special
                   ^^ @constant.character.escape
      elsif c
      ^^^^^ @keyword.control.conditional
        raise "x"
        ^^^^^ @keyword.control.exception
      else
      ^^^^ @keyword.control.conditional
        return
        ^^^^^^ @keyword.control.return
      end
      ^^^ @keyword.control.conditional
      begin
      ^^^^^ @keyword
        yield 1
        ^^^^^ @keyword.control.return
      rescue ex : Foo
      ^^^^^^ @keyword.control.exception
      end
      case x
      ^^^^ @keyword.control.conditional
      when 1 then :a
      ^^^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
                  ^^ @string.special.symbol
      else 'c'
           ^^^ @string
      end
      s = <<-TEXT
          ^^^^^^^ @label
        select 1
        ^^^^^^^^ @string
      TEXT
      a = /a+/i
          ^^ @string.regexp
              ^ @string.special
      Bee(Int32).new(1)
                 ^^^ @function.method
      typeof(x)
      ^^^^^^ @keyword.operator
      a[0]
       ^ @punctuation.bracket
      while true
      ^^^^^ @keyword.control.repeat
            ^^^^ @constant.builtin.boolean
        break
        ^^^^^ @keyword.control.repeat
      end
      c.is_a?(Foo)
        ^^^^^ @keyword.operator
    end
    ^^^ @keyword.function
    private def self.go; end
    ^^^^^^^ @keyword.storage.modifier
                ^^^^ @variable.builtin
                     ^^ @function
    macro m(x)
    ^^^^^ @keyword.function
          ^ @function.macro
      {% if a %} def {{x.id}}; end {% end %}
      ^^ @keyword.directive
                     ^^ @keyword.directive
    end
  end
  enum Eel
  ^^^^ @keyword.storage.type
       ^^^ @type
    Fox
    ^^^ @type.enum.variant
  end
  @[Link("x")]
  ^^ @attribute
    ^^^^ @attribute
  lib Lib
  ^^^ @keyword.storage.type
      ^^^ @namespace
    fun f(x : Int32) : Void
    ^^^ @keyword.function
        ^ @function
          ^ @variable.parameter
  end
  alias Xyz = Yak | Zed
  ^^^^^ @keyword.storage.type
                  ^ @operator
end
# note
^^^^^^ @comment.line
b = c[d || return nil]
           ^^^^^^ @keyword.control.return
                  ^^^ @constant.builtin
e && next
     ^^^^ @keyword.control.repeat
