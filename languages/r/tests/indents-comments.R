foo <- function(x) {
  # below
  bar <- function(a, b, c) { # after
    return(a + b + c)
  }
  return(
    # below
    bar( # after
      x,
      1,
      2
    )
  )
}

baz <- function(l) {
  # below
  inner(l, function(x) {

  })
}
