library ieee;
^^^^^^^ @keyword.control.import
        ^^^^ @namespace
use ieee.std_logic_1164.all;
^^^ @keyword.control.import
    ^^^^ @namespace
         ^^^^^^^^^^^^^^ @namespace
                        ^^^ @constant.builtin
entity counter is
^^^^^^ @keyword.storage.type
       ^^^^^^^ @type
               ^^ @keyword
  generic (SIZE : integer := 8);
  ^^^^^^^ @keyword
           ^^^^ @variable.parameter
                  ^^^^^^^ @type.builtin
                          ^^ @operator
                             ^ @constant.numeric.integer
  port (clk : in std_logic; q : out state_t);
  ^^^^ @keyword
        ^^^ @variable.parameter
              ^^ @keyword.storage.modifier
                 ^^^^^^^^^ @type.builtin
                                ^^^ @keyword.storage.modifier
end entity counter;
^^^ @keyword.storage.type
           ^^^^^^^ @type
architecture rtl of counter is
^^^^^^^^^^^^ @keyword.storage.type
             ^^^ @type
                 ^^ @keyword
                    ^^^^^^^ @type
  signal cnt : unsigned(7 downto 0) := (others => '0');
  ^^^^^^ @keyword.storage.type
         ^^^ @variable
                          ^^^^^^ @keyword.operator
                                        ^^^^^^ @constant.builtin
                                               ^^ @operator
                                                  ^^^ @constant.character
  type state_t is (idle, run);
  ^^^^ @keyword.storage.type
       ^^^^^^^ @type
                   ^^^^ @type.enum.variant
  type pair is record
               ^^^^^^ @keyword.storage.type
    a : bit;
    ^ @variable.other.member
  end record;
  ^^^ @keyword.storage.type
  constant K : integer := 16#FF#;
  ^^^^^^^^ @keyword.storage.type
           ^ @constant
                          ^^ @constant.numeric
                            ^^^^ @constant.numeric.integer
begin
^^^^^ @keyword
  p1 : process (clk) is
  ^^ @label
       ^^^^^^^ @keyword
    variable v : state_t;
    ^^^^^^^^ @keyword.storage.type
             ^ @variable
                 ^^^^^^^ @type
  begin
    if rising_edge(clk) then
    ^^ @keyword.control.conditional
       ^^^^^^^^^^^ @function.builtin
                        ^^^^ @keyword.control.conditional
      cnt <= x"AB";
      ^^^ @variable
          ^^ @operator
             ^ @constant.numeric
              ^^^^ @constant.numeric.integer
    elsif v > 3 and not b then
    ^^^^^ @keyword.control.conditional
                ^^^ @keyword.operator
                    ^^^ @keyword.operator
      v := v + 1;
             ^ @operator
    else
    ^^^^ @keyword.control.conditional
      null;
      ^^^^ @keyword
    end if;
    ^^^ @keyword.control.conditional
        ^^ @keyword.control.conditional
    case state is
    ^^^^ @keyword.control.conditional
      when idle => null;
      ^^^^ @keyword.control.conditional
           ^^^^ @type.enum.variant
                   ^^^^ @keyword
    end case;
    ^^^ @keyword.control.conditional
    for i in 0 to 3 loop
    ^^^ @keyword.control.repeat
          ^^ @keyword.control.repeat
               ^^ @keyword.operator
                    ^^^^ @keyword.control.repeat
      exit when i = 2;
      ^^^^ @keyword.control.repeat
           ^^^^ @keyword.control.conditional
    end loop;
    ^^^ @keyword.control.repeat
    wait until clk'event for 10 ns;
    ^^^^ @keyword
         ^^^^^ @keyword
                   ^^^^^ @attribute
                         ^^^ @keyword
                                ^^ @type.builtin
    assert false report "no" severity error;
    ^^^^^^ @keyword
           ^^^^^ @constant.builtin.boolean
                 ^^^^^^ @keyword
                        ^^^^ @string
                             ^^^^^^^^ @keyword
                                      ^^^^^ @constant.builtin
  end process p1;
              ^^ @label
  u1 : entity work.foo(rtl)
       ^^^^^^ @keyword.storage.type
                   ^^^ @type
                       ^^^ @type
    generic map (W => 1)
    ^^^^^^^ @keyword
            ^^^ @keyword
                 ^ @variable.parameter
    port map (a => cnt(0), b => open);
                   ^^^ @variable
                                ^^^^ @constant.builtin
  q <= a.b when en = '1' else '0';
         ^ @variable.other.member
           ^^^^ @keyword.control.conditional
                         ^^^^ @keyword.control.conditional
end architecture;
package body util is
^^^^^^^ @keyword.storage.type
        ^^^^ @keyword
             ^^^^ @namespace
  function sum(a, b : integer) return integer is
  ^^^^^^^^ @keyword.function
           ^^^ @function
               ^ @variable.parameter
                               ^^^^^^ @keyword.function
  begin
    return a;
    ^^^^^^ @keyword.control.return
           ^ @variable.parameter
  end function;
  ^^^ @keyword.function
end package body;
-- note
^^^^^^^ @comment.line
/* note */
^^^^^^^^^^ @comment.block
