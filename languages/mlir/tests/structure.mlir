#map = affine_map<(d0) -> (d0)>
^^^^ @name
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
!item = i32
^^^^^ @name
^^^^^^^^^^^ @definition.type

module @store {
^ @class.around +15
^ @definition.module +15
       ^^^^^^ @name
              ^ @fold +15
  memref.global @table : memref<2xi32>
  ^ @class.inside +13
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
                ^^^^^^ @name

  // It counts them,
  ^ @comment.around +1
  ^ @comment.inside +1
  // one by one
  func.func @count(%items: tensor<4xf32> {a.b = 1}, %n: index) -> f32 {
  ^ @definition.function +9
  ^ @function.around +9
            ^^^^^^ @name
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.inside
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @parameter.around
                                          ^^^^^^^ @entry.around
                                          ^^^^^^^ @entry.inside
                                                    ^^^^^^^^^ @parameter.around
                                                    ^^^^^^^^^ @parameter.inside
                                                                      ^ @fold +9
    %zero = arith.constant 0.0 : f32
    ^ @function.inside +7
    scf.if %full {
                 ^ @fold +2
      scf.yield
    }
    return %zero : f32

  ^exit(%left: index):
        ^^^^^^^^^^^^ @parameter.around
        ^^^^^^^^^^^^ @parameter.inside
    func.return
  }
}
