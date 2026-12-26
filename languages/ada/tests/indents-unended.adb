package body B is

   generic
      type C is private;
      type D is private;
                        ^ 6
   procedure E;

   function F return G is
   begin
      return H : G do
         I (H);
      end return;
   end F;

end B;
