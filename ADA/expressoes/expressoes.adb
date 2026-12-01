with Ada.Text_IO; use Ada.Text_IO;

procedure Expressoes is
   type Vetor is array (1 .. 3) of Integer;
   V : Vetor := (10, 20, 30);                       
   W : Vetor := (1 => 1, others => 0);              
   N : Integer := 5;
   Abs_N : constant Integer := (if N >= 0 then N else -N);                  
   Dobro : constant Integer := (case N is when 0 => 0, when 1 .. 9 => N * 2, when others => N);
   Todos : constant Boolean := (for all I in V'Range => V (I) > 0);      
   Algum : constant Boolean := (for some I in V'Range => V (I) = 20);
   Idx   : Integer := 4;
begin
   Put_Line ("Abs_N =" & Integer'Image (Abs_N) & "  Dobro =" & Integer'Image (Dobro));
   Put_Line ("Todos > 0: " & Boolean'Image (Todos) & "  Algum = 20: " & Boolean'Image (Algum));
   Put_Line ("W(1) =" & Integer'Image (W (1)));
   Put_Line ("Curto-circuito: " & Boolean'Image (N /= 0 and then 10 / N > 1));
   begin
      Put_Line (Integer'Image (V (Idx)));           
   exception
      when Constraint_Error => Put_Line ("Constraint_Error: indice fora dos limites");
   end;
end Expressoes;
