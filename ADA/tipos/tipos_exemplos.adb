with Ada.Text_IO; use Ada.Text_IO;

procedure Exemplos_Ada_7_A_9 is
   type Dia_Do_Ano is range 1 .. 366;
   subtype Dia_Do_Ano_Comum is Dia_Do_Ano range 1 .. 365;
   Dia : constant Dia_Do_Ano_Comum := Dia_Do_Ano_Comum'First;

   type Pontos is range 0 .. 100;
   type Percentual is range 0 .. 100;
   subtype Nota_Baixa is Pontos range 0 .. 59;
   Prova : constant Nota_Baixa := 45;
   Taxa  : constant Percentual := Percentual (Prova);

   type Estado is (Parado, Ativo, Concluido);
   for Estado use (Parado => 0, Ativo => 16, Concluido => 32);
   for Estado'Size use 8;

   type Nibble is mod 2 ** 4;
   type Cabecalho is record
      Versao : Nibble;
      Codigo : Nibble;
   end record;
   for Cabecalho use record
      Versao at 0 range 0 .. 3;
      Codigo at 0 range 4 .. 7;
   end record;
   Registro : constant Cabecalho := (Versao => 2, Codigo => 9);

   type Vetor is array (Positive range <>) of Integer;
   type Matriz is array (1 .. 3, 1 .. 4) of Integer;
   Notas  : constant Vetor (3 .. 5) := (3 => 7, 4 => 9, 5 => 8);
   Grade  : constant Matriz := (1 => (1 => 7, others => 0),
                               others => (others => 0));
   Fatia  : constant Vetor := Notas (3 .. 4);

   type Ponto is record
      X : Integer;
      Y : Integer;
   end record;
   P : constant Ponto := (X => 2, Y => 5);

   subtype Limite is Natural range 0 .. 80;
   type Linha (Comprimento : Limite) is record
      Texto : String (1 .. Comprimento);
   end record;
   Titulo : constant Linha := (Comprimento => 3, Texto => "Ada");

   type Resultado (Sucesso : Boolean) is record
      case Sucesso is
         when True  => Valor : Integer;
         when False => Codigo_Erro : Natural;
      end case;
   end record;
   Acerto : constant Resultado := (Sucesso => True, Valor => 42);
   Falha  : constant Resultado := (Sucesso => False, Codigo_Erro => 1);

   procedure Atualizar is
      Valores : Vetor (3 .. 6) := (3 => 10, others => 0);
   begin
      Put ("Vetor apos incrementar:");
      for I in Valores'Range loop
         Valores (I) := Valores (I) + 1;
         Put (Integer'Image (Valores (I)));
      end loop;
      New_Line;
   end Atualizar;
begin
   Put_Line ("7. Tipos primitivos");
   Put_Line ("Primeiro dia:" & Dia_Do_Ano'Image (Dia));
   Put_Line ("Nota convertida:" & Percentual'Image (Taxa));
   Put_Line ("Posicao de Ativo:" & Integer'Image (Estado'Pos (Ativo)));
   Put_Line ("Literal na posicao 1: " & Estado'Image (Estado'Val (1)));

   New_Line;
   Put_Line ("8. Representacao dos tipos");
   Put_Line ("Tamanho do subtipo Estado em bits:" &
             Integer'Image (Estado'Size));
   Put_Line ("Versao:" & Nibble'Image (Registro.Versao) &
             " | Codigo:" & Nibble'Image (Registro.Codigo));
   Put_Line ("Bits iniciais dos campos:" &
             Integer'Image (Registro.Versao'First_Bit) & " e" &
             Integer'Image (Registro.Codigo'First_Bit));

   New_Line;
   Put_Line ("9. Tipos compostos");
   Put_Line ("Notas(4):" & Integer'Image (Notas (4)));
   Put_Line ("Comprimento da fatia:" & Integer'Image (Fatia'Length));
   Put_Line ("Grade(1,1):" & Integer'Image (Grade (1, 1)));
   Put_Line ("Ponto X:" & Integer'Image (P.X) &
             " | Y:" & Integer'Image (P.Y));
   Put_Line ("Titulo: " & Titulo.Texto);
   Atualizar;
   Put_Line ("Resultado de sucesso:" & Integer'Image (Acerto.Valor));
   Put_Line ("Codigo de erro:" & Integer'Image (Falha.Codigo_Erro));
end Exemplos_Ada_7_A_9;
