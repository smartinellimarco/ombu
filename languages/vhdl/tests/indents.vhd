entity counter is
  generic (
    SIZE : integer := 8
  );
  port (
    clk : in std_logic;
    q   : out unsigned(SIZE - 1 downto 0)
  );
end entity counter;

architecture rtl of counter is
  signal cnt : unsigned(7 downto 0);
  type pair is record
    a : bit;
  end record;
  component foo is
    port (a : in bit);
  end component;
begin
  p1 : process (clk) is
    variable v : integer;
  begin
    if rising_edge(clk) then
      if rst = '1' then
        cnt <= a;
      elsif v > 3 then
        v := v + 1;
      else
        null;
      end if;
    end if;
    case state is
      when idle =>
        cnt <= a;
--                                      ^ 8
      when others =>
        null;
--                                      ^ 8
    end case;
    for i in 0 to 3 loop
      exit when i = 2;
    end loop;
  end process p1;
  u1 : entity work.foo(rtl)
                           ^ 2 eof
    generic map (W => 1)
    port map (
      a => cnt(0),
      b => open
    );
  g1 : for i in 0 to 3 generate
    q(i) <= cnt(i) when en = '1' else
      '0';
--                                      ^ 4
  end generate;
end architecture;

package body p is
  function sum(
    a : integer;
    b : integer
  ) return integer is
  begin
    return a + b;
  end function;
end package body;
