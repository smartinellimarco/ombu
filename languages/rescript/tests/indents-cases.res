type a =
  | B({
      c: int,
    })
  | D(int)

external f: int => int =
  "f"

let g = x =>
  switch x {
  | B({c}) => {
      name: c,
      age: 1,
    }
  | {
      d,
      e,
    } =>
    d
    e
  | F
  | G =>
    call(
      1,
    )
  | H => call(
      1,
    )
  }

let h = switch x {
| 2 =>
  b
| 3 => <div>
    c
  </div>
| 4 => c
}

let i =
  <>
    <a />
    <B
      c=1
    />
  </>

await a
->b
->c

let j = await a
  ->b
  ->c

try {
  k
} catch {
| L => m
} finally {
  n
}
