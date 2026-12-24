@test "a b" {
  run -42 c --d=-3 e 42 \| f
  [ "$status" -eq 42 ]
}

@test "c (d)" { # e
  if f; then
    skip "g"
  fi
}
