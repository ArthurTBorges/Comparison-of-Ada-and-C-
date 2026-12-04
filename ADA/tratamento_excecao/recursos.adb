with Ada.Text_IO; use Ada.Text_IO;

package body Recursos is
   overriding procedure Initialize (Obj : in out Guarda_Recurso) is
   begin
      Put_Line ("[Ada Controlled] Recurso adquirido, Id:" & Integer'Image (Obj.Id));
   end Initialize;

   overriding procedure Finalize (Obj : in out Guarda_Recurso) is
   begin
      Put_Line ("[Ada Controlled] Recurso liberado deterministicamente, Id:" & Integer'Image (Obj.Id));
   end Finalize;
end Recursos;
