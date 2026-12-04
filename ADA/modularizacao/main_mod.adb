with Ada.Text_IO;
with Sensores;
with Sensores.Calibracao;
use type Sensores.Temperatura; -- Torna visiveis os operadores de Temperatura (ex.: "-") sem abrir todo o pacote

procedure Main_Mod is
   Temp_C     : Sensores.Temperatura := 25.0;
   Temp_Ajust : Sensores.Temperatura;
   Temp_K     : Sensores.Temperatura;
begin
   Temp_Ajust := Sensores.Calibracao.Ajustar (Temp_C, -0.5);
   Temp_K     := Sensores.Celsius_Para_Kelvin (Temp_Ajust);
   Ada.Text_IO.Put_Line ("Kelvin:" & Sensores.Temperatura'Image (Temp_K));
end Main_Mod;
