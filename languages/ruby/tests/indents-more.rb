foo
  .bar
  .baz do |x|
    y(x)
  end

foo(
  a,
  b: {
    c: 1
  }
)

unless a
  b
else
  c
end

while a
  b
end

case a
in [b, c]
  d
in e
  f
end

a = [
  1,
  2
]

x = <<~SQL
  select
    1
SQL

def f(
  a,
  b
)
  a &&
    b
end
