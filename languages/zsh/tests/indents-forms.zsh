for a (
  b
  c
) {
  d
}
foreach a (b c)
  d
end
repeat 3; do
  a
done
if [[ -n $a ]] {
  b
} elif (( c )) {
  d
} else {
  e
}
while (( i < 3 )) {
  a
}
case $a {
  b)
    c
    ;;
  (d|e)
    f
    ;|
}
() {
  a
} b
function a b {
  c
}
(( $+functions[a] )) ||
                       ^ 2 eof
a() {
  b
}
a=(
  ${b%c}
  *.d(N)
)
