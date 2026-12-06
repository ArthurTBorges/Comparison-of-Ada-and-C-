with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Abstracao is

   -- 1. ABSTRACAO DE DADOS 
   type Coordenada is record
      X : Float;
      Y : Float;
   end record;

   -- 2. ABSTRACAO DE PROCESSO 
   procedure Deslocar (C : in out Coordenada; DX, DY : Float) is
   begin
      C.X := C.X + DX;
      C.Y := C.Y + DY;
   end Deslocar;

   function Formatar_Coordenada (C : Coordenada) return String is
   begin
      return "(" & Float'Image (C.X) & "," & Float'Image (C.Y) & ")";
   end Formatar_Coordenada;

   Ponto : Coordenada := (X => 2.0, Y => 3.0);
begin
   Put_Line ("[Estado Inicial] " & Formatar_Coordenada (Ponto));
   Deslocar (Ponto, 4.5, -1.5);
   Put_Line ("[Apos Abstracao Processo] " & Formatar_Coordenada (Ponto));
end Main_Abstracao;