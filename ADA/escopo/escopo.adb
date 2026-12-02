with Ada.Text_IO; use Ada.Text_IO;

procedure Escopo is
   X : Integer := 10;
begin
   Put_Line ("Externo antes:" & Integer'Image (X));

   declare
      X : Integer := 20;
   begin
      Put_Line ("Interno:" & Integer'Image (X));
   end;

   Put_Line ("Externo depois:" & Integer'Image (X));
end Escopo;
