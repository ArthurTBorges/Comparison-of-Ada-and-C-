with Ada.Characters.Handling;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Exemplos_Ada_10_A_12 is
   procedure Normalizar is
      Original : constant String := "  Ada  ";
      Limpo    : constant String :=
        Ada.Characters.Handling.To_Upper
          (Ada.Strings.Fixed.Trim
             (Source => Original, Side => Ada.Strings.Both));
   begin
      Put_Line ("Texto normalizado: " & Limpo);
   end Normalizar;

   procedure Montar_Titulo is
      use Ada.Strings.Unbounded;
      Titulo : Unbounded_String := To_Unbounded_String ("Ada");
   begin
      Append (Titulo, " 95");
      Put_Line ("String de comprimento variavel: " & To_String (Titulo));
   end Montar_Titulo;

   procedure Mostrar_Strings is
      Nome       : constant String := "Ada";
      Primeira   : constant Character := Nome (Nome'First);
      Inicio     : constant String := Nome (1 .. 2);
      Quantidade : constant Natural := Nome'Length;
      Identidade : constant String := Nome & " 95";
   begin
      Put_Line ("10. Strings");
      Put_Line ("Primeiro caractere: " & Primeira);
      Put_Line ("Fatia: " & Inicio);
      Put_Line ("Comprimento:" & Natural'Image (Quantidade));
      Put_Line ("Concatenacao: " & Identidade);
      Normalizar;
      Montar_Titulo;
   end Mostrar_Strings;

   procedure Mostrar_Ponteiros is
      type Inteiro_Ptr is access Integer;
      procedure Liberar_Inteiro is
        new Ada.Unchecked_Deallocation (Integer, Inteiro_Ptr);
      P : Inteiro_Ptr := new Integer'(10);
      Q : Inteiro_Ptr := P;

      type Ref_Inteiro is access all Integer;
      type Ref_Leitura is access constant Integer;
      Contador : aliased Integer := 5;
      Limite   : aliased constant Integer := 10;
      Ref      : constant Ref_Inteiro := Contador'Access;
      Leitura  : constant Ref_Leitura := Limite'Access;

      type No;
      type Elo is access No;
      type No is record
         Valor   : Integer;
         Proximo : Elo := null;
      end record;
      procedure Liberar_No is new Ada.Unchecked_Deallocation (No, Elo);
      Inicio : Elo := new No'(Valor => 10, Proximo => null);
   begin
      Put_Line ("11. Ponteiros e referencias");
      Put_Line ("P.all antes:" & Integer'Image (P.all));
      Q.all := 20;
      Put_Line ("P.all depois da escrita por Q.all:" & Integer'Image (P.all));
      Q := null;
      Liberar_Inteiro (P);

      Ref.all := Ref.all + 1;
      Put_Line ("Contador apos escrita por Ref:" & Integer'Image (Contador));
      Put_Line ("Leitura da constante:" & Integer'Image (Leitura.all));
      Put_Line ("Valor no primeiro no:" & Integer'Image (Inicio.all.Valor));
      Put_Line ("Proximo e null: " & Boolean'Image (Inicio.all.Proximo = null));
      Liberar_No (Inicio);
   end Mostrar_Ponteiros;

   procedure Contar is
      Capacidade : constant := 100;
      subtype Quantidade is Natural range 0 .. Capacidade;

      Passo : constant Quantidade := 1;
      Total : Quantidade := 0;
   begin
      if Total <= Capacidade - Passo then
         Total := Total + Passo;
      end if;
      Put_Line ("Total apos aplicar o passo:" & Quantidade'Image (Total));
   end Contar;

   procedure Mostrar_Objetos is
      Contagem        : Natural := 0;
      Limite          : constant Natural := 100;
      Rotulo          : constant String := "Itens";
      Itens_Por_Caixa : constant := 12;
   begin
      Put_Line ("12. Variaveis e constantes");
      Contagem := Contagem + 1;
      Put_Line (Rotulo & ":" & Natural'Image (Contagem));
      Put_Line ("Limite:" & Natural'Image (Limite));
      Put_Line ("Itens por caixa:" & Natural'Image (Itens_Por_Caixa));
      Contar;
   end Mostrar_Objetos;
begin
   Mostrar_Strings;
   New_Line;
   Mostrar_Ponteiros;
   New_Line;
   Mostrar_Objetos;
end Exemplos_Ada_10_A_12;
