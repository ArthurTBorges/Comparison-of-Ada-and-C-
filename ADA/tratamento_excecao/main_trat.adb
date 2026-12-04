with Ada.Text_IO;    use Ada.Text_IO;
with Ada.Exceptions; use Ada.Exceptions;
with Recursos;

procedure Main_Trat is
   -- 1. Mecanismo nativo: declaracao de excecao
   Divisao_Por_Zero : exception;

   function Dividir_Excecao (A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Divisao_Por_Zero with "Divisor nao pode ser zero";
      end if;
      return A / B;
   end Dividir_Excecao;

   -- Demonstra limpeza deterministica (Controlled) e repropagacao ('raise;')
   function Dividir_Intermediario (A, B : Float) return Float is
      Guarda : Recursos.Guarda_Recurso;
   begin
      Guarda.Id := 1;
      return Dividir_Excecao (A, B);
   exception
      when Divisao_Por_Zero =>
         Put_Line ("[Ada] Log intermediario; repropagando excecao...");
         raise;
   end Dividir_Intermediario;

   -- 2. Alternativa sem excecoes: Registro Variante (Result seguro na stack)
   type Resultado_Div (Sucesso : Boolean := True) is record
      case Sucesso is
         when True  => Valor : Float;
         when False => Codigo_Erro : Integer;
      end case;
   end record;

   function Dividir_Sem_Excecao (A, B : Float) return Resultado_Div is
   begin
      if B = 0.0 then
         return (Sucesso => False, Codigo_Erro => -1);
      end if;
      return (Sucesso => True, Valor => A / B);
   end Dividir_Sem_Excecao;

   R : Resultado_Div;
begin
   -- Uso com excecao nativa + Controlled + repropagacao
   begin
      Put_Line (Float'Image (Dividir_Intermediario (10.0, 0.0)));
   exception
      when E : Divisao_Por_Zero =>
         Put_Line ("Erro capturado: " & Exception_Message (E));
   end;

   -- Uso sem excecao (ideal para perfis criticos como No_Exceptions / Ravenscar)
   R := Dividir_Sem_Excecao (10.0, 0.0);
   if R.Sucesso then
      Put_Line ("Valor:" & Float'Image (R.Valor));
   else
      Put_Line ("Falha controlada, codigo:" & Integer'Image (R.Codigo_Erro));
   end if;
end Main_Trat;
