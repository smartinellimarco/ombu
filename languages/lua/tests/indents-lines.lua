local a = b
           ^ 0 eof
    and c
  or d

local e = f
           ^ 0 eof
  or g

local h =
  i(j)

local function k()
  if
    l
    or m
  then
      ^ 2 eof
    return n,
      o
  elseif
    p
    and q
  then
    return p
      .. q
  end

  for _, r in
    ipairs(s)
  do
    t(
      u == v
            ^ 6 eof
        or w,
      x
    )
  end

  while
    y
    and z
  do
    a = {
      b = c
           ^ 6 eof
        or d,
    }
  end

  e = (
    f
    or g
  )
  h()
end
