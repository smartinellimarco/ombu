class A {
    val b: Any?
               ^ 4 eof
        get() {
            return c
        }

    /** c */
    val d: P?
             ^ 4 eof
        get() = (e.f() as? G)?.h

    var i: Int = 0
                  ^ 4 eof
        private set

    var j: Int
              ^ 4 eof
        get() = 1
        set(value) {
            k = value
        }

    val l: String
                 ^ 4 eof
        get() = "a"
    val m = 1
}
