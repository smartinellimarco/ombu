if ($x) then
  ls -l \
    a b
  if ($y) \
    exit 1
else if (y) then
  set l = ( \
    a \
    b \
  )
else
  foreach i ($l)
    @ i ++
  end
endif
while (1)
  switch ($i)
    case a:
      echo x | \
        sort
      breaksw
             ^ 6
    default:
      break
  endsw
end
usage:
cat << EOF
text
EOF
