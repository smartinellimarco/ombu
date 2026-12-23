local a = {
  b = function()
    return 1
  end,
  c = {
    1,
  },
}

for d, e in pairs(a) do
  if d then
    continue
  elseif e then
    f(
      d,
      e
    )
  else
    g(function()
      h()
    end)
  end
end

type I = {
  j: number,
}

repeat
  local k = `a {b}`
until k
