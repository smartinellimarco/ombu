a() {
  b c &&
    d |
    e || f

  while g && h &&
    i &&
    j
  do
    k | l |
      m n | o |
      p
    q \
      r \
      s
  done

  for t in \
    u \
    v
  do
    w
  done

  case x in
    y | z)
      a
      ;;
    b) c ;;
    (d | "e")
      f && \
        g && \
        h
      ;;
    *)
      i
      ;;
  esac
}
