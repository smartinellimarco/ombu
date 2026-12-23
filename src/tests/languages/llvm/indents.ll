define i32 @a(i32 %b) {
c:
  switch i32 %b, label %d [
    i32 0, label %e
  ]
d:
  ret i32 %b
}
