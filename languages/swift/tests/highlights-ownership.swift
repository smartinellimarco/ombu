final class A {
^^^^^ @keyword.storage.modifier
      ^^^^^ @keyword.storage.type
  func f(_ x: sending B, y: borrowing C) {
              ^^^^^^^ @keyword.storage.modifier
                            ^^^^^^^^^ @keyword.storage.modifier
    let z = consume x
            ^^^^^^^ @keyword.operator
    g(copy z, nil)
      ^^^^ @keyword.operator
              ^^^ @constant.builtin
    guard case .a = z else { return }
    ^^^^^ @keyword.control.conditional
          ^^^^ @keyword.control.conditional
  }
}
