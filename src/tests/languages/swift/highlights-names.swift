import Foundation
^^^^^^ @keyword.control.import
       ^^^^^^^^^^ @namespace
/// a
^^^^^ @comment.line.documentation
@attr
^ @attribute
 ^^^^ @attribute
public final class Foo<T>: Bar {
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.modifier
             ^^^^^ @keyword.storage.type
                   ^^^ @type
                       ^ @type.parameter
                           ^^^ @type
  private let a: Int? = 1.5
  ^^^^^^^ @keyword.storage.modifier
          ^^^ @keyword.storage.type
              ^ @variable.other.member
                 ^^^ @type.builtin
                    ^ @operator
                      ^ @operator
                        ^^^ @constant.numeric.float
  weak var b: Baz { get { return nil } }
  ^^^^ @keyword.storage.modifier
       ^^^ @keyword.storage.type
           ^ @variable.other.member
              ^^^ @type
                    ^^^ @keyword
                          ^^^^^^ @keyword.control.return
                                 ^^^ @constant.builtin
  init(c: Int) { self.a = c }
  ^^^^ @constructor
       ^ @variable.parameter
                 ^^^^ @variable.builtin
                     ^ @punctuation.delimiter
                      ^ @variable.other.member
                          ^ @variable.parameter
  static func run(to d: String...) async throws -> [T] {
  ^^^^^^ @keyword.storage.modifier
         ^^^^ @keyword.function
              ^^^ @function.method
                  ^^ @variable.parameter
                     ^ @variable.parameter
                                   ^^^^^ @keyword.control
                                         ^^^^^^ @keyword.control.exception
                                                    ^ @type.parameter
    let x = try await Foo(c: 0x1f)
    ^^^ @keyword.storage.type
        ^ @variable
            ^^^ @keyword.control.exception
                ^^^^^ @keyword.control
                      ^^^ @constructor
                          ^ @variable.parameter
                             ^^^^ @constant.numeric.integer
    if x == true && x is Bar { print("a \(x.a)") }
    ^^ @keyword.control.conditional
       ^ @variable
         ^^ @operator
            ^^^^ @constant.builtin.boolean
                 ^^ @operator
                      ^^ @keyword.operator
                         ^^^ @type
                               ^^^^^ @function.builtin
                                        ^^ @punctuation.special
                                            ^ @variable.other.member
                                             ^ @punctuation.special
    guard let y = x else { fatalError() }
    ^^^^^ @keyword.control.conditional
                    ^^^^ @keyword.control.conditional
                           ^^^^^^^^^^ @function.builtin
    for z in d { continue }
    ^^^ @keyword.control.repeat
          ^^ @keyword.control.repeat
             ^ @variable.parameter
                 ^^^^^^^^ @keyword.control.repeat
    switch x { case .red: break; default: break }
    ^^^^^^ @keyword.control.conditional
               ^^^^ @keyword.control.conditional
                     ^^^ @type.enum.variant
                          ^^^^^ @keyword.control.repeat
                                 ^^^^^^^ @keyword.control.conditional
                                          ^^^^^ @keyword.control.repeat
    do { throw E() } catch { }
    ^^ @keyword.control.exception
         ^^^^^ @keyword.control.exception
               ^ @constructor
                     ^^^^^ @keyword.control.exception
    d.map { $0 + 1 }
      ^^^ @function.method
            ^^ @variable.builtin
               ^ @operator
    d.map { e in e as? Int }
            ^ @variable.parameter
              ^^ @keyword
                 ^ @variable.parameter
                   ^^^ @keyword.operator
    return .go()
            ^^ @function.method
  }
}
enum Color { case red }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^^ @keyword.storage.type
                  ^^^ @type.enum.variant
#if DEBUG
^^^^ @keyword.directive
// note
^^^^^^^ @comment.line
