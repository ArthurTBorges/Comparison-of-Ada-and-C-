with Ada.Text_IO; use Ada.Text_IO;

procedure Comandos is
   Soma  : Integer := 0;
   Falha : exception;
begin
   for I in 1 .. 5 loop
      Soma := Soma + I;
   end loop;
   Put_Line ("Soma 1..5 =" & Integer'Image (Soma));

   declare                                     
      Contador : Integer := 0;
   begin
      loop
         Contador := Contador + 1;
         exit when Contador = 3;
      end loop;
      Put_Line ("Contador =" & Integer'Image (Contador));
   end;

   case Soma is                               
      when 0 .. 9   => Put_Line ("pequena");
      when 10 .. 99 => Put_Line ("media");
      when others   => Put_Line ("grande");
   end case;

   begin
      raise Falha;
   exception
      when Falha => Put_Line ("Falha tratada");
   end;

   goto Fim;
   Put_Line ("nunca executa");
   <<Fim>>
   Put_Line ("fim");
end Comandos;
