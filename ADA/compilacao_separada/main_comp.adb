with Ada.Text_IO;
with Operacoes;

procedure Main_Comp is
begin
   Ada.Text_IO.Put_Line ("Dobro de 21:" & Integer'Image (Operacoes.Dobrar (21)));
end Main_Comp;
