with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Funcoes_Valores is

   -- 1. TIPO ACCESS-TO-SUBPROGRAM 
   type Operacao_Binaria is access function (X, Y : Integer) return Integer;

   function Somar (A, B : Integer) return Integer is
   begin
      return A + B;
   end Somar;

   function Multiplicar (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiplicar;

   -- 2. SUBPROGRAMA DE ORDEM SUPERIOR (Recebe funcao como argumento)
   procedure Executar_E_Exibir
     (Op   : Operacao_Binaria;
      V1   : Integer;
      V2   : Integer;
      Nome : String)
   is
      Res : constant Integer := Op (V1, V2);
   begin
      Put_Line ("[" & Nome & "] Resultado =" & Integer'Image (Res));
   end Executar_E_Exibir;

   -- 3. ESCOPO ANINHADO COM 'ACCESS 
   procedure Demonstrar_Aninhada (Fator : Integer) is
      function Escalar (X, Y : Integer) return Integer is
      begin
         return (X + Y) * Fator;
      end Escalar;
   begin
      Executar_E_Exibir (Escalar'Access, 3, 4, "Aninhada/Access");
   end Demonstrar_Aninhada;

begin
   -- Uso do atributo 'Access (nao existem lambdas anonimas nativas em Ada 2012)
   Executar_E_Exibir (Somar'Access, 5, 7, "Access Somar");
   Executar_E_Exibir (Multiplicar'Access, 5, 7, "Access Multiplicar");
   Demonstrar_Aninhada (10);
end Main_Funcoes_Valores;