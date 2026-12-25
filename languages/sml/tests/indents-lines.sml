signature A = sig
  val a :
(*       ^ 4 eof
    b ->
(*      ^ 4 eof
    c ->
(*      ^ 4 eof
    d
  datatype e =
(*            ^ 6 eof
      F
    | G
end

structure H = struct
  val _ =
(*       ^ 4 eof
    i

  fun j k =
(*         ^ 4 eof
    if k then l else
      m ^
      n

  fun o p =
(*         ^ 4 eof
    case p of
      Q => r
    | S (t, u) =>
(*               ^ 8 eof
        v
end
