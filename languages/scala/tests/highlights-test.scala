package app
^ @keyword.storage.type

import scala.collection.mutable
^ @keyword.control.import

abstract class Point(val x: Int, y: Double) extends Shape {
^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^^^^^ @type
                            ^^^ @type.builtin
                                            ^^^^^^^ @keyword
                                                    ^^^^^ @type
  private val limit = 10
  ^^^^^^^ @keyword.storage.modifier
          ^^^ @keyword.storage.type
                      ^^ @constant.numeric.integer

  def add[T](other: T): Int = {
  ^^^ @keyword.function
      ^^^ @function.method
             ^^^^^ @variable.parameter
                    ^ @type.parameter
    for (i <- 0 until limit) {
    ^^^ @keyword.control.repeat
           ^^ @operator
      if (i == 1 && this != null) {
      ^^ @keyword.control.conditional
                    ^^^^ @variable.builtin
                            ^^^^ @constant.builtin
        println(s"value: $x\n")
        ^^^^^^^ @function.builtin
                  ^^^^^ @string
      }
    }
    other match {
          ^^^^^ @keyword.control.conditional
      case 'a' => 1.5
      ^^^^ @keyword.control.conditional
           ^^^ @constant.character
                  ^^^ @constant.numeric.float
      case _ => throw new Exception("bad", true)
                ^^^^^ @keyword.control.exception
                      ^^^ @keyword.operator
                                    ^^^^^ @string
                                           ^^^^ @constant.builtin.boolean
    }
  }
}
