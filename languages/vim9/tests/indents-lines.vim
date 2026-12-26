vim9script

var list: list<number> = [
  1, # a
  2,
]

var dict = {
  a: 1,
  b: {
    c: 2,
  },
  d: a
    ? 1
    : 2,
  e:
    'a',
  f: () => true
    && G(),
}

var text: string = 'V'
  .. 'i' # a
  # b
  .. 'm'

const M: number = ms
  ->split('[:.]')[0]
  ->str2nr()

echo a
  + b

list
  ->map((_, v) => v * 2)
  ->filter((_, v): bool =>
    v > 2
    && v < 9)
  ->sort()

foo(list, (k, v) => {
  const x = get(list, k, 0)
  return x > 0
})

foo(list, (k, v) =>
  v > 0)

def Bar(
    a: number,
    b = '-',
    ): string
  return a .. b
enddef

def Baz(a: number,
    b = '-'
    ): string
  return a .. b
enddef

if a
    && b
    || c
  echo 1
elseif getline(1, 10)
    ->max() > 1'000
  echo 2
endif

if (
    a
    )
  echo 1
endif

for x in d
    ->items()
    ->sort((a, b) => b[1] - a[1])
  echo x
endfor

for [a: string, b: string]
    in c
    ->split(',')
  echo a
endfor

for x in [
    1,
    2,
    ]
  echo x
endfor

while a
    || b
  break
endwhile

syn region Text
      \ start='foo'
      #\ comment
      \ end='bar'

if a
  exe 'a'
        \ .. 'b'
        \ .. 'c'
  echo 1
endif

var x =
  1 +
  2 *
  3
x +=
  a =~
  b
x = a ?
  b :
  c

if a &&
    b ==
    c
  return a ..
    b
endif

while a ||
    b
  F(a,
    b)
endwhile

var Get: func(number): number = (a) =>
  a + 1
