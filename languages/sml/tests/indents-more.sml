structure A =
  struct
    datatype a =
        B
      | C of int
    datatype d = E
                  ^ 4 eof
               | F

    fun g x =
      h x
         ^ 4 eof
      | g y =
        h y

    val i = fn x =>
      x

    fun j k =
      let val l = 1
          val m = 2
      in
        if k
        then
          l
        else if l
        then m
        else n
      end

    val o = p (q,
               r)
    val s = {t = 1,
             u = 2}
    val v = case w of
              X => 1
            | Y => 2
  end
