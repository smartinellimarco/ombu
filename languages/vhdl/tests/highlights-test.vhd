library ieee;
^ @keyword.control.import
        ^^^^ @namespace
use ieee.std_logic_1164.all;

entity counter is
^ @keyword.storage.type
               ^^ @keyword
  generic (width : integer := 8);
  ^^^^^^^ @keyword
                   ^^^^^^^ @type.builtin
                              ^ @constant.numeric.integer
  port (clk : in std_logic);
  ^^^^ @keyword
              ^^ @keyword.storage.modifier
                 ^^^^^^^^^ @type.builtin
end entity;

architecture rtl of counter is
  signal count : integer := 0;
  ^^^^^^ @keyword.storage.type
begin
  process (clk)
  ^^^^^^^ @keyword
  begin
    if rising_edge(clk) and true then
    ^^ @keyword.control.conditional
       ^^^^^^^^^^^ @function.builtin
                        ^^^ @keyword.operator
                            ^^^^ @constant.builtin.boolean
      for i in 0 to 3 loop
      ^^^ @keyword.control.repeat
                      ^^^^ @keyword.control.repeat
        count <= count + 1;
              ^^ @operator
                       ^ @operator
                         ^ @constant.numeric.integer
      end loop;
    end if;
  end process;
end architecture;
