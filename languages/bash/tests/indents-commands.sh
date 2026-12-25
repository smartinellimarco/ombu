cat <<EOF
    # its first line is the one that is further in
  one
EOF
a

b() {
  cat<<EOF
    # two

    $two
EOF
  c
}

cat <<-EOF
          ^ 2
	# in what opens it
EOF
local -r a \
  b=c
unset a \
  b
type f > /dev/null ||
                     ^ 2 eof
f() {
  g
}
