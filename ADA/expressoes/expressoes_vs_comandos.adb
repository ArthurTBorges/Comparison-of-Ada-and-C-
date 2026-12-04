with Ada.Text_IO; use Ada.Text_IO;

procedure Expressoes_Vs_Comandos is
   function Cria return Integer is
   begin
      return Resultado : Integer := 42 do        
         Resultado := Resultado + 1;
      end return;
   end Cria;

   N  : Integer := 3;
   Ok : constant Boolean := N > 0;
   Y  : constant Integer := (if Ok then 1 else raise Constraint_Error);   
begin
   N := N + 1;
   if Ok then Put_Line ("if como comando"); end if;
   Put_Line ("if como expressao: Y =" & Integer'Image (Y));
   Put_Line ("Cria =" & Integer'Image (Cria));
end Expressoes_Vs_Comandos;
