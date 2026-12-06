with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Passagem is

   type Registro_Grande is record
      Id    : Integer;
      Valor : Float;
   end record;

   -- 1. MODOS DE DIRECAO: IN (leitura), OUT (escrita), IN OUT 
   -- Em Ada 2012, functions tambem podem ter parametros IN OUT e OUT 
   procedure Processar_Escalares
     (Entrada : in Integer;
      Saida   : out Integer;
      Alterar : in out Integer)
   is
   begin
      -- Entrada := Entrada + 1; -- Erro de compilacao: parametro 'in' eh constante
      Saida   := Entrada * 2;
      Alterar := Alterar + Entrada;
   end Processar_Escalares;

   -- 2. MECANISMO DE PASSAGEM 
   procedure Atualizar_Registro (Reg : in out Registro_Grande) is
   begin
      Reg.Valor := Reg.Valor * 1.1;
   end Atualizar_Registro;

   A : Integer := 10;
   B : Integer := 0;
   C : Integer := 5;
   R : Registro_Grande := (Id => 1, Valor => 100.0);
begin
   Processar_Escalares (A, B, C);
   Put_Line ("[Modo in] A =" & Integer'Image (A));
   Put_Line ("[Modo out] B =" & Integer'Image (B));
   Put_Line ("[Modo in out] C =" & Integer'Image (C));

   Atualizar_Registro (R);
   Put_Line ("[Composto in out] R.Valor =" & Float'Image (R.Valor));
end Main_Passagem;