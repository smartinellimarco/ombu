package body a is
  function "-" (l, r : UNSIGNED) return UNSIGNED
  is
    subtype c is natural range 1 downto 0;
    variable b : integer;
  begin
    if (b = 'X') then
      assert NO_WARNING
        report "a"
        severity warning;
      return 1;
    end if;
    -- c
    return 2;
  end "-";

  function d (
    l : UNSIGNED;
    r : NATURAL := e)
                     ^ 2 eof
    return UNSIGNED;

  -- f
  function g (l : UNSIGNED)
                           ^ 2 eof
    return UNSIGNED
  is
  begin
    return l;
  end function g;
end package body a;
