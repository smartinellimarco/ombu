package body A is
   type B is record
      C : D;
   end record;
   procedure E
      (F : G)
   is
      H : I;
   begin
      if F = 1 then
         J;
      elsif F = 2 then
         K;
      else
         L;
      end if;
      case F is
         when 1 =>
            M;
--                                       ^ 12
         when others =>
            null;
      end case;
      while N loop
         O;
      end loop;
   exception
      when P =>
         null;
   end E;
end A;
