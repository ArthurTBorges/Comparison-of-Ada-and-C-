with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Pgen is

   -- Unidade generica com contrato explicito (tipo, objeto e subprograma formal)
   generic
      type Elemento is private;
      Zero : in Elemento;
      with function "+" (Esquerda, Direita : Elemento) return Elemento is <>;
   package Acumulador is
      procedure Adicionar (Valor : Elemento);
      function Total return Elemento;
   end Acumulador;

   package body Acumulador is
      Soma : Elemento := Zero;

      procedure Adicionar (Valor : Elemento) is
      begin
         -- Validado antecipadamente contra o contrato antes de qualquer instanciacao
         Soma := Soma + Valor;
      end Adicionar;

      function Total return Elemento is
      begin
         return Soma;
      end Total;
   end Acumulador;

   -- Instanciacao explicita obrigatoria com 'new'
   package Acumulador_Int   is new Acumulador (Elemento => Integer, Zero => 0);
   package Acumulador_Float is new Acumulador (Elemento => Float,   Zero => 0.0);

begin
   Acumulador_Int.Adicionar (10);
   Acumulador_Int.Adicionar (25);
   Put_Line ("Total Int:" & Integer'Image (Acumulador_Int.Total));

   Acumulador_Float.Adicionar (12.5);
   Put_Line ("Total Float:" & Float'Image (Acumulador_Float.Total));
end Main_Pgen;
