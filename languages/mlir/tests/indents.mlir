module @store {
  func.func @count(
                   ^ 4 eof
      %items: tensor<4xf32>,
      %n: index) -> f32 {
    %zero = arith.constant 0.0 : f32
    scf.for %i = %zero to %n step %one {
      "store.show"(%i) ({
        "store.done"() : () -> ()
      }) {
        name = "a"
      } : (index) -> ()
    }
    cf.br ^bb1

  ^bb1:
    %map = store.map [
      1,
      2
    ]
    return %zero : f32

  ^bb2(%left: index):
    return %left : index
  }

  func.func @show(%items: tensor<4xf32>,
                  %n: index) -> f32 {
    return
  }
}

{-#
  resources: {
    a: "0x08"
  }
#-}
