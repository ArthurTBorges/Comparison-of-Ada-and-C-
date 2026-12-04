package body Sensores.Calibracao is
   function Ajustar (C, Desvio : Temperatura) return Temperatura is
   begin
      return C + Desvio;
   end Ajustar;
end Sensores.Calibracao;
