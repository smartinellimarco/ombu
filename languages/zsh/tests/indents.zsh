hello() {
  if [[ -n $1 ]]; then
    echo one
  elif true; then
    echo two
  else
    echo three
  fi
  for x in a b; do
    echo $x
  done
  names=(
    one
    two
  )
  case $x in
    a)
      echo one
      ;;
  esac
  while true; do
    break
  done
}
{
  one
} always {
  two
}
rsync -a \
  one \
  two
