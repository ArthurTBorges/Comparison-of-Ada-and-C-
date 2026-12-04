with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Sob is

   package Geometria is
      type Ponto is tagged record
         X, Y : Float;
      end record;

      -- 1. Sobrecarga de metodos (operacoes primitivas)
      procedure Mover (P : in out Ponto; DX : Float);
      procedure Mover (P : in out Ponto; DX, DY : Float);

      -- 2. Sobrecarga de operador (+) (atribuicao ':=' nao pode ser sobrecarregada)
      function "+" (A, B : Ponto) return Ponto;
   end Geometria;

   package body Geometria is
      procedure Mover (P : in out Ponto; DX : Float) is
      begin
         P.X := P.X + DX;
      end Mover;

      procedure Mover (P : in out Ponto; DX, DY : Float) is
      begin
         P.X := P.X + DX;
         P.Y := P.Y + DY;
      end Mover;

      function "+" (A, B : Ponto) return Ponto is
      begin
         return (X => A.X + B.X, Y => A.Y + B.Y);
      end "+";
   end Geometria;

   use Geometria;

   -- 3. Sobrecarga de subprogramas livres (inclusive diferindo apenas pelo tipo de retorno)
   procedure Exibir (N : Integer) is
   begin
      Put_Line ("Inteiro:" & Integer'Image (N));
   end Exibir;

   procedure Exibir (V : Float) is
   begin
      Put_Line ("Float:" & Float'Image (V));
   end Exibir;

   procedure Exibir (P : Ponto) is
   begin
      Put_Line ("Ponto: (" & Float'Image (P.X) & "," & Float'Image (P.Y) & ")");
   end Exibir;

   function Valor_Padrao return Integer is
   begin
      return 10;
   end Valor_Padrao;

   function Valor_Padrao return Float is
   begin
      return 10.5;
   end Valor_Padrao;

   P1       : Ponto := (1.0, 2.0);
   P2       : Ponto := (3.0, 4.0);
   N_Padrao : Integer := Valor_Padrao; -- Resolvida pelo tipo de retorno Integer
   F_Padrao : Float   := Valor_Padrao; -- Resolvida pelo tipo de retorno Float
begin
   P1.Mover (5.0);        -- Chama Mover(Ponto, Float)
   P2.Mover (1.0, 2.0);   -- Chama Mover(Ponto, Float, Float)

   Exibir (N_Padrao);     -- Chama Exibir(Integer)
   Exibir (F_Padrao);     -- Chama Exibir(Float)
   Exibir (Float (42));   -- Sem coercao implicita em Ada: exige conversao explicita
   Exibir (P1 + P2);      -- Usa "+" sobrecarregado e chama Exibir(Ponto)
end Main_Sob;
