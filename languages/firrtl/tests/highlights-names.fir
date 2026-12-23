; The store
^^^^^^^^^^^ @comment.line
FIRRTL version 4.0.0
^^^^^^ @keyword
       ^^^^^^^ @keyword
               ^^^^^ @constant.numeric.float
circuit Store :
^^^^^^^ @keyword
        ^^^^^ @namespace
  type Item = { valid : UInt<1>, flip `0` : UInt<8> }
  ^^^^ @keyword
       ^^^^ @type
            ^ @operator
                ^^^^^ @variable.other.member
                        ^^^^ @type.builtin
                             ^ @constant.numeric.integer
                                 ^^^^ @keyword.storage.modifier
                                      ^^^ @variable.other.member
                                            ^^^^ @type.builtin
                                                 ^ @constant.numeric.integer

  option Platform :
  ^^^^^^ @keyword
         ^^^^^^^^ @type.enum
    ASIC
    ^^^^ @type.enum.variant
    FPGA
    ^^^^ @type.enum.variant

  layer Check, bind, "checks" :
  ^^^^^ @keyword
        ^^^^^ @namespace
               ^^^^ @keyword.storage.modifier
                     ^^^^^^^^ @string
    layer Deep, inline :
    ^^^^^ @keyword
          ^^^^ @namespace
                ^^^^^^ @keyword.storage.modifier

  domain Clocks :
  ^^^^^^ @keyword
         ^^^^^^ @type
    name : String
    ^^^^ @variable.other.member
           ^^^^^^ @type.builtin

  extmodule Cell knownlayer Check.Deep requires "lib" :
  ^^^^^^^^^ @keyword
            ^^^^ @type
                 ^^^^^^^^^^ @keyword.storage.modifier
                            ^^^^^ @namespace
                                  ^^^^ @namespace
                                       ^^^^^^^^ @keyword.storage.modifier
                                                ^^^^^ @string
    input reset : AsyncReset
    ^^^^^ @keyword.storage.modifier
          ^^^^^ @variable.parameter
                  ^^^^^^^^^^ @type.builtin
    defname = cell
    ^^^^^^^ @variable.other.member
            ^ @operator
              ^^^^ @variable
    parameter WIDTH = 8
    ^^^^^^^^^ @keyword.storage.modifier
              ^^^^^ @variable.other.member
                    ^ @operator
                      ^ @constant.numeric.integer
    parameter RATE = 1.5E-3
    ^^^^^^^^^ @keyword.storage.modifier
              ^^^^ @variable.other.member
                   ^ @operator
                     ^^^^^^ @constant.numeric.float

  class Report :
  ^^^^^ @keyword
        ^^^^^^ @type
    output count : List<Integer>
    ^^^^^^ @keyword.storage.modifier
           ^^^^^ @variable.parameter
                   ^^^^ @type.builtin
                        ^^^^^^^ @type.builtin
    propassign count, List<Integer>(Integer(1), integer_add(a, b))
    ^^^^^^^^^^ @keyword.operator
               ^^^^^ @variable.parameter
                      ^^^^ @type.builtin
                           ^^^^^^^ @type.builtin
                                    ^^^^^^^ @type.builtin
                                            ^ @constant.numeric.integer
                                                ^^^^^^^^^^^ @function.builtin
                                                            ^ @variable
                                                               ^ @variable
    propassert Bool(true), "it is counted"
    ^^^^^^^^^^ @keyword.operator
               ^^^^ @type.builtin
                    ^^^^ @constant.builtin.boolean
                           ^^^^^^^^^^^^^^^ @string

  public module Store enablelayer Check : @[Store.scala 10:7]
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^ @keyword
                ^^^^^ @type
                      ^^^^^^^^^^^ @keyword.storage.modifier
                                  ^^^^^ @namespace
                                          ^^^^^^^^^^^^^^^^^^^ @attribute
    input clock : Clock domains [A]
    ^^^^^ @keyword.storage.modifier
          ^^^^^ @variable.parameter
                  ^^^^^ @type.builtin
                        ^^^^^^^ @keyword
                                 ^ @variable
    input read : const UInt<8>[4]
    ^^^^^ @keyword.storage.modifier
          ^^^^ @variable.parameter
                 ^^^^^ @keyword.storage.modifier
                       ^^^^ @type.builtin
                            ^ @constant.numeric.integer
                               ^ @constant.numeric.integer
    output seen : Probe<UInt<1>, Check>
    ^^^^^^ @keyword.storage.modifier
           ^^^^ @variable.parameter
                  ^^^^^ @type.builtin
                        ^^^^ @type.builtin
                             ^ @constant.numeric.integer
                                 ^^^^^ @type
    output state : {| Idle, Busy = 1 : UInt<8> |}
    ^^^^^^ @keyword.storage.modifier
           ^^^^^ @variable.parameter
                      ^^^^ @type.enum.variant
                            ^^^^ @type.enum.variant
                                 ^ @operator
                                   ^ @constant.numeric.integer
                                       ^^^^ @type.builtin
                                            ^ @constant.numeric.integer
    input A : Domain of Clocks
    ^^^^^ @keyword.storage.modifier
          ^ @variable.parameter
              ^^^^^^ @type.builtin
                     ^^ @keyword
                        ^^^^^^ @type

    wire item : Item
    ^^^^ @keyword
         ^^^^ @variable
                ^^^^ @type
    node next = add(item.valid, UInt<4>(0h2A)) @[Store.scala 12:3]
    ^^^^ @keyword
         ^^^^ @constant
              ^ @operator
                ^^^ @function.builtin
                    ^^^^ @variable
                         ^^^^^ @variable.other.member
                                ^^^^ @type.builtin
                                     ^ @constant.numeric.integer
                                        ^^^^ @constant.numeric.integer
                                               ^^^^^^^^^^^^^^^^^^^ @attribute
    node old = mux(eq(read[0], SInt("h-2a")), asUInt(item.0), next)
    ^^^^ @keyword
         ^^^ @constant
             ^ @operator
               ^^^ @function.builtin
                   ^^ @function.builtin
                      ^^^^ @variable.parameter
                           ^ @constant.numeric.integer
                               ^^^^ @type.builtin
                                    ^^^^^^ @constant.numeric.integer
                                              ^^^^^^ @function.builtin
                                                     ^^^^ @variable
                                                          ^ @variable.other.member
                                                              ^^^^ @constant
    node idle = {| Idle, Busy : UInt<8> |}(Idle)
    ^^^^ @keyword
         ^^^^ @constant
              ^ @operator
                   ^^^^ @type.enum.variant
                         ^^^^ @type.enum.variant
                                ^^^^ @type.builtin
                                     ^ @constant.numeric.integer
                                           ^^^^ @type.enum.variant
    regreset total : UInt<8>, clock, reset, UInt<8>(0)
    ^^^^^^^^ @keyword
             ^^^^^ @variable
                     ^^^^ @type.builtin
                          ^ @constant.numeric.integer
                              ^^^^^ @variable.parameter
                                     ^^^^^ @variable
                                            ^^^^ @type.builtin
                                                 ^ @constant.numeric.integer
                                                    ^ @constant.numeric.integer
    reg last : UInt, clock with :
    ^^^ @keyword
        ^^^^ @variable
               ^^^^ @type.builtin
                     ^^^^^ @variable.parameter
                           ^^^^ @keyword
      reset => (UInt<1>("h0"), last)
      ^^^^^ @keyword
            ^^ @operator
                ^^^^ @type.builtin
                     ^ @constant.numeric.integer
                        ^^^^ @constant.numeric.integer
                               ^^^^ @variable
    inst cell of Cell
    ^^^^ @keyword
         ^^^^ @variable
              ^^ @keyword
                 ^^^^ @type
    object report of Report
    ^^^^^^ @keyword
           ^^^^^^ @variable
                  ^^ @keyword
                     ^^^^^^ @type
    instchoice part of Cell, Platform :
    ^^^^^^^^^^ @keyword
               ^^^^ @variable
                    ^^ @keyword
                       ^^^^ @type
                             ^^^^^^^^ @type.enum
      FPGA => Cell
      ^^^^ @type.enum.variant
           ^^ @operator
              ^^^^ @type
    connect cell.reset, asAsyncReset(clock)
    ^^^^^^^ @keyword.operator
            ^^^^ @variable
                 ^^^^^ @variable.other.member
                        ^^^^^^^^^^^^ @function.builtin
                                     ^^^^^ @variable.parameter
    invalidate item
    ^^^^^^^^^^ @keyword.operator
               ^^^^ @variable
    define seen = probe(item.valid)
    ^^^^^^ @keyword.operator
           ^^^^ @variable.parameter
                ^ @operator
                  ^^^^^ @function.builtin
                        ^^^^ @variable
                             ^^^^^ @variable.other.member
    printf(clock, UInt<1>(1), "%d\n", next) : show
    ^^^^^^ @function.builtin
           ^^^^^ @variable.parameter
                  ^^^^ @type.builtin
                       ^ @constant.numeric.integer
                          ^ @constant.numeric.integer
                              ^^^ @string
                                 ^^ @constant.character.escape
                                   ^ @string
                                      ^^^^ @constant
                                              ^^^^ @label
    node on = intrinsic(circt_test<FORMAT = "a"> : UInt<1>, clock)
    ^^^^ @keyword
         ^^ @constant
            ^ @operator
              ^^^^^^^^^ @function.builtin
                        ^^^^^^^^^^ @function
                                   ^^^^^^ @variable.other.member
                                          ^ @operator
                                            ^^^ @string
                                                   ^^^^ @type.builtin
                                                        ^ @constant.numeric.integer
                                                            ^^^^^ @variable.parameter

    match state :
    ^^^^^ @keyword.control.conditional
          ^^^^^ @variable.parameter
      Busy(x) :
      ^^^^ @type.enum.variant
           ^ @variable
        connect item.valid, x
        ^^^^^^^ @keyword.operator
                ^^^^ @variable
                     ^^^^^ @variable.other.member
                            ^ @variable

    layerblock Check :
    ^^^^^^^^^^ @keyword
               ^^^^^ @namespace
      assert(clock, next, on, "full") : full
      ^^^^^^ @function.builtin
             ^^^^^ @variable.parameter
                    ^^^^ @constant
                          ^^ @constant
                              ^^^^^^ @string
                                        ^^^^ @label

  module Old :
  ^^^^^^ @keyword
         ^^^ @type
    cmem ram : UInt<8>[16]
    ^^^^ @keyword
         ^^^ @variable
               ^^^^ @type.builtin
                    ^ @constant.numeric.integer
                       ^^ @constant.numeric.integer
    infer mport slot = ram[UInt<1>("b1")], clock
    ^^^^^ @keyword.storage.modifier
          ^^^^^ @keyword
                ^^^^ @variable
                     ^ @operator
                       ^^^ @variable
                           ^^^^ @type.builtin
                                ^ @constant.numeric.integer
                                   ^^^^ @constant.numeric.integer
                                           ^^^^^ @variable
    mem.read.en <= UInt<1>(1)
    ^^^ @variable
        ^^^^ @variable.other.member
             ^^ @variable.other.member
                ^^ @operator
                   ^^^^ @type.builtin
                        ^ @constant.numeric.integer
                           ^ @constant.numeric.integer
    io.out <- slot
    ^^ @variable
       ^^^ @variable.other.member
           ^^ @operator
              ^^^^ @variable
    io.in is invalid
    ^^ @variable
       ^^ @variable.other.member
          ^^ @keyword.operator
             ^^^^^^^ @keyword.operator
    when io.on :
    ^^^^ @keyword.control.conditional
         ^^ @variable
            ^^ @variable.other.member
      skip
      ^^^^ @keyword.operator
    else when io.off :
    ^^^^ @keyword.control.conditional
         ^^^^ @keyword.control.conditional
              ^^ @variable
                 ^^^ @variable.other.member
      stop(clock, UInt(1), 0)
      ^^^^ @function.builtin
           ^^^^^ @variable
                  ^^^^ @type.builtin
                       ^ @constant.numeric.integer
                           ^ @constant.numeric.integer
    mem data :
    ^^^ @keyword
        ^^^^ @variable
      data-type => UInt<8>
      ^^^^^^^^^ @variable.other.member
                ^^ @operator
                   ^^^^ @type.builtin
                        ^ @constant.numeric.integer
      read-latency => 0
      ^^^^^^^^^^^^ @variable.other.member
                   ^^ @operator
                      ^ @constant.numeric.integer
      reader => r
      ^^^^^^ @variable.other.member
             ^^ @operator
                ^ @variable
      read-under-write => undefined
      ^^^^^^^^^^^^^^^^ @variable.other.member
                       ^^ @operator
                          ^^^^^^^^^ @constant.builtin

  formal check of Store, bound = 20 :
  ^^^^^^ @keyword
         ^^^^^ @function
               ^^ @keyword
                  ^^^^^ @type
                         ^^^^^ @variable.other.member
                               ^ @operator
                                 ^^ @constant.numeric.integer
    kinds = [1, {a = "b"}]
    ^^^^^ @variable.other.member
          ^ @operator
             ^ @constant.numeric.integer
                 ^ @variable.other.member
                   ^ @operator
                     ^^^ @string
