-- Pacote filho hierarquico: estende Sensores sem recompilar o pai
-- e enxerga sua secao private.
package Sensores.Calibracao is
   function Ajustar (C, Desvio : Temperatura) return Temperatura;
end Sensores.Calibracao;
