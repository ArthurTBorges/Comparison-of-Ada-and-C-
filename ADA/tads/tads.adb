with Ada.Text_IO; use Ada.Text_IO;

procedure Main_TADs is

   -- 1. DEFINICAO DO TAD VIA PACKAGE 
   package Cofre_Pkg is
      type Cofre is limited private;

      procedure Inicializar (C : out Cofre; Saldo_Inicial : Float);
      procedure Depositar (C : in out Cofre; Valor : Float);
      function Sacar (C : in out Cofre; Valor : Float) return Boolean;
      function Consultar_Saldo (C : Cofre) return Float;

   private
      -- Representacao interna inacessivel ao codigo cliente
      type Cofre is record
         Saldo : Float := 0.0;
      end record;
   end Cofre_Pkg;

   -- 2. IMPLEMENTACAO DO TAD 
   package body Cofre_Pkg is
      procedure Inicializar (C : out Cofre; Saldo_Inicial : Float) is
      begin
         if Saldo_Inicial >= 0.0 then
            C.Saldo := Saldo_Inicial;
         else
            C.Saldo := 0.0;
         end if;
      end Inicializar;

      procedure Depositar (C : in out Cofre; Valor : Float) is
      begin
         if Valor > 0.0 then
            C.Saldo := C.Saldo + Valor;
         end if;
      end Depositar;

      function Sacar (C : in out Cofre; Valor : Float) return Boolean is
      begin
         if Valor > 0.0 and then C.Saldo >= Valor then
            C.Saldo := C.Saldo - Valor;
            return True;
         end if;
         return False;
      end Sacar;

      function Consultar_Saldo (C : Cofre) return Float is
      begin
         return C.Saldo;
      end Consultar_Saldo;
   end Cofre_Pkg;

   use Cofre_Pkg;
   Meu_Cofre : Cofre;
   Sucesso   : Boolean;
begin
   Inicializar (Meu_Cofre, 200.0);
   Depositar (Meu_Cofre, 50.0);
   Sucesso := Sacar (Meu_Cofre, 80.0);

   
   Put_Line ("[Saque Validado] " & Boolean'Image (Sucesso));
   Put_Line ("[Saldo Protegido] " & Float'Image (Consultar_Saldo (Meu_Cofre)));
end Main_TADs;