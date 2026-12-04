package Sensores is
   type Temperatura is new Float;
   function Celsius_Para_Kelvin (C : Temperatura) return Temperatura;
private
   Offset_Kelvin : constant Temperatura := 273.15;
end Sensores;