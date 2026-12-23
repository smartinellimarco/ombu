FIRRTL version 4.0.0
circuit Store :%[[
  {
    "class": "a"
  }
]]
  layer Check, bind :
    layer Deep, bind :

  public module Store :
    input clock : Clock
    output out : UInt<8>

    reg count : UInt<8>, clock with :
      reset => (clear, UInt<8>(0))
    when full :
      connect out, count
      when clear :
        skip
    else :
      connect out, UInt<8>(1)

    mem items :
      data-type => UInt<8>
      depth => 4

    match value :
      Some(x) :
        connect out, x

      None :
        skip

  module Other :
    input a : UInt<1>
