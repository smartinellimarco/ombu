-- a
^^^^ @comment.around
^^^^ @comment.inside
entity b is
^ @class.around +2
^ @definition.class +2
^ @fold +2
       ^ @name
  port (c : in bit; d : out bit);
        ^^^^^^^^^^ @parameter.inside
        ^^^^^^^^^^^ @parameter.around
                    ^^^^^^^^^^^ @parameter.around
                    ^^^^^^^^^^^ @parameter.inside
end entity;
architecture e of b is
^ @class.around +6
^ @definition.class +6
^ @fold +6
             ^ @name
begin
^ @class.inside +4
  f : process (c) is
  ^ @name
  ^ @definition.function +3
  ^ @fold +3
  ^ @function.around +3
  begin
  ^ @function.inside +1
    d <= c;
  end process;
end architecture;
