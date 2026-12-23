resource "x" "web" {
  a = {
    b = 1
  }
  c = [
    1,
    2,
  ]
  d {
    e = f(
      1,
      2
    )
  }
  s = <<EOT
a
EOT
}
