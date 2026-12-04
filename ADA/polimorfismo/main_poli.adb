with Ada.Text_IO; use Ada.Text_IO;

procedure Main_Poli is

   -- 1. AD-HOC (Sobrecarga de subprogramas)
   function Formatar (V : Integer) return String is
   begin
      return "Int:" & Integer'Image (V);
   end Formatar;

   function Formatar (V : Float) return String is
   begin
      return "Float:" & Float'Image (V);
   end Formatar;

   -- 2. INCLUSAO (Dinamico / Aberto: tagged, interface, overriding e 'Class)
   package Hierarquia is
      type Registravel is interface;
      function Nome (Self : Registravel) return String is abstract;

      type Sensor is abstract tagged null record;
      function Ler (Self : Sensor) return Float is abstract;

      -- Heranca de tipo tagged + implementacao de interface (multiplos subtipos)
      type Termometro is new Sensor and Registravel with null record;
      overriding function Ler (Self : Termometro) return Float;
      overriding function Nome (Self : Termometro) return String;

      type Barometro is new Sensor and Registravel with null record;
      overriding function Ler (Self : Barometro) return Float;
      overriding function Nome (Self : Barometro) return String;
   end Hierarquia;

   package body Hierarquia is
      overriding function Ler (Self : Termometro) return Float is
      begin
         return 25.4;
      end Ler;

      overriding function Nome (Self : Termometro) return String is
      begin
         return "Termometro";
      end Nome;

      overriding function Ler (Self : Barometro) return Float is
      begin
         return 1013.2;
      end Ler;

      overriding function Nome (Self : Barometro) return String is
      begin
         return "Barometro";
      end Nome;
   end Hierarquia;

   use Hierarquia;

   -- Despacho dinamico em tempo de execucao via T'Class
   procedure Processar_Aberto (S : Sensor'Class) is
   begin
      Put_Line ("[Inclusao/'Class] " & Formatar (Ler (S)));
   end Processar_Aberto;

   procedure Imprimir_Etiqueta (R : Registravel'Class) is
   begin
      Put_Line ("[Interface/'Class] " & Nome (R));
   end Imprimir_Etiqueta;

   -- 3. BASEADO EM VALORES (Fechado / Sem heranca / Stack: Registro Variante)
   type Categoria is (Temp, Pressao);
   type Sensor_Valor (Kind : Categoria := Temp) is record
      case Kind is
         when Temp    => Graus : Float;
         when Pressao => Hpa   : Integer;
      end case;
   end record;

   procedure Processar_Valor (S : Sensor_Valor) is
   begin
      case S.Kind is
         when Temp    => Put_Line ("[Valor] " & Formatar (S.Graus));
         when Pressao => Put_Line ("[Valor] " & Formatar (S.Hpa));
      end case;
   end Processar_Valor;

   -- 4. PARAMETRICO (Estatico: Unidade Generica com instanciacao explicita)
   generic
      type T is private;
      with procedure Executar (Item : T);
   procedure Rodar_Generico (Dado : T);

   procedure Rodar_Generico (Dado : T) is
   begin
      Executar (Dado);
   end Rodar_Generico;

   procedure Rodar_Sensor_Valor is new Rodar_Generico
     (T => Sensor_Valor, Executar => Processar_Valor);

   T1 : Termometro;
   B1 : Barometro;
   V1 : Sensor_Valor := (Kind => Temp, Graus => 22.0);
   V2 : Sensor_Valor := (Kind => Pressao, Hpa => 1012);
begin
   Imprimir_Etiqueta (T1);  -- Despacho dinamico via interface Registravel'Class
   Processar_Aberto (T1);   -- Despacho dinamico via Sensor'Class -> Termometro.Ler
   Imprimir_Etiqueta (B1);  -- Despacho dinamico via interface Registravel'Class
   Processar_Aberto (B1);   -- Despacho dinamico via Sensor'Class -> Barometro.Ler

   Rodar_Sensor_Valor (V1); -- Generico + Registro Variante + Sobrecarga Float
   Rodar_Sensor_Valor (V2); -- Generico + Registro Variante + Sobrecarga Integer
end Main_Poli;
