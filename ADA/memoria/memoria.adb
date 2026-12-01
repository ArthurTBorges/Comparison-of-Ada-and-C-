with Ada.Text_IO; use Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Memoria is
   type No;
   type No_Acesso is access No;                 
   type No is record
      Valor   : Integer;
      Proximo : No_Acesso;
   end record;

   procedure Libera is new Ada.Unchecked_Deallocation (No, No_Acesso);

   type Int_Geral is access all Integer;        
   X : aliased Integer := 10;                  
   P : Int_Geral := X'Access;

   type Ptr_Pequeno is access Integer;
   for Ptr_Pequeno'Storage_Size use 1024;      

   N : No_Acesso := new No'(Valor => 1, Proximo => null);
begin
   Put_Line ("N.Valor ="  & Integer'Image (N.Valor));
   P.all := P.all + 1;
   Put_Line ("X via P ="  & Integer'Image (X));
   Put_Line ("Storage_Size do pool ="
             & Long_Long_Integer'Image (Long_Long_Integer (Ptr_Pequeno'Storage_Size)));
   Libera (N);
   Put_Line ("N = null apos Libera? " & Boolean'Image (N = null));
end Memoria;
