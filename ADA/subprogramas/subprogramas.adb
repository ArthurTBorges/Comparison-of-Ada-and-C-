with Ada.Text_IO; use Ada.Text_IO;

procedure Subprogramas is
   procedure Incrementa (X : in out Integer; Passo : in Integer := 1) is
   begin
      X := X + Passo;
   end Incrementa;

   procedure Divide (A, B : in Integer; Q, R : out Integer) is
   begin
      Q := A / B;
      R := A mod B;
   end Divide;

   function Quadrado (X : Integer) return Integer is (X * X);     

   type Operacao is access function (X : Integer) return Integer;
   function Aplica (F : Operacao; X : Integer) return Integer is (F (X));

   V, Q, R : Integer;
begin
   V := 10;
   Incrementa (V);                              
   Incrementa (X => V, Passo => 5);             
   Put_Line ("V =" & Integer'Image (V));
   Divide (17, 5, Q, R);
   Put_Line ("17 / 5 =" & Integer'Image (Q) & " resto" & Integer'Image (R));
   Put_Line ("Quadrado(7) =" & Integer'Image (Quadrado (7)));
   Put_Line ("Aplica =" & Integer'Image (Aplica (Quadrado'Access, 6)));
end Subprogramas;
