with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Parametros is

   -- 1. PARAMETROS FORMAIS E VALOR DEFAULT
   function Calcular_Frete
     (Peso       : Float;
      Distancia  : Float;
      Taxa_Extra : Float := 0.0) return Float
   is
   begin
      return (Peso * 1.5) + (Distancia * 0.25) + Taxa_Extra;
   end Calcular_Frete;

   -- 2. MULTIPLOS VALORES DEFAULT
   function Criar_Conexao
     (Porta   : Integer := 8080;
      Timeout : Integer := 30;
      Seguro  : Boolean := True) return String
   is
   begin
      return "Porta:" & Integer'Image (Porta) &
             " | Timeout:" & Integer'Image (Timeout) &
             " | TLS:" & Boolean'Image (Seguro);
   end Criar_Conexao;

   F1, F2, F3 : Float;
begin
   -- Chamada posicional omitindo parametro com valor default
   F1 := Calcular_Frete (10.0, 100.0);

   -- Chamada com correspondencia nomeada (ordem livre)
   F2 := Calcular_Frete (Taxa_Extra => 15.0, Distancia => 100.0, Peso => 10.0);

   -- Chamada mista: posicional seguida de nomeada (o inverso gera erro de compilacao)
   F3 := Calcular_Frete (10.0, Taxa_Extra => 5.0, Distancia => 100.0);

   Put_Line ("[Posicional + Default] " & Float'Image (F1));
   Put_Line ("[Nomeada] " & Float'Image (F2));
   Put_Line ("[Mista] " & Float'Image (F3));

   -- Associacao nomeada permite pular parametros intermediarios com default
   Put_Line ("[Default Seletivo] " & Criar_Conexao (Timeout => 60));
end Main_Parametros;