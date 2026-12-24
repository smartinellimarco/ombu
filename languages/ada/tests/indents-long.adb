with Ada.Text_IO;
private with Ada.Tags;

package body Files is

   overriding
   function Image
     (This : State;
      That : Integer)
                     ^ 5 eof
      return String
   is
     ^ 6 eof
     (if This.Ok
      then "a"
      else "b");

   function Is_Ok (This : State) return Boolean
   is (This.Ok
       and then This.More);

   type Outcome (OK : Boolean) is record
      case OK is
         when True =>
            A : B;
--                ^ 12
         when False =>
            null;
      end case;
   end record;

   overriding
   procedure Run (This : in out State; Args : AAA.Strings.Vector) is
      Now : constant String :=
                              ^ 9 eof
        Clock (This,
               That);
      type Kind is
        (One,
         Two);
      Origin : Data := (Kind => Archive,
                        Name =>
                               ^ 27 eof
                          "x");
   begin
      loop
         exit when This.Done
                            ^ 9 eof
           or else This.Failed;
      end loop;

      while This.More
                     ^ 6 eof
        and then not This.Done
      loop
         This.Next;
      end loop;

      if This.Ok
                ^ 9 eof
        and then This.More
      then
         Put_Line
                 ^ 9 eof
           ("a" & This.Image
            & "b");
      elsif Now = "" then
         Raise_Error ("a"
                      & "b");
      end if;

      Now := (case This.Kind is
                               ^ 9 eof
                 when One =>
                    "a",
                 when Two => "b");
      raise Program_Error with
                              ^ 6 eof
        "no";
   exception
      when E : others =>
         null;
   end Run;

end Files;
