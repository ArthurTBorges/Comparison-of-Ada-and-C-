package body Sensores is
   function Celsius_Para_Kelvin (C : Temperatura) return Temperatura is
   begin
      return C + Offset_Kelvin;
   end Celsius_Para_Kelvin;
end Sensores;