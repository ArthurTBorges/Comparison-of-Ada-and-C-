with Ada.Finalization;

package Recursos is
   -- Tipo controlado para limpeza deterministica ao sair do escopo (analogo ao RAII)
   type Guarda_Recurso is new Ada.Finalization.Controlled with record
      Id : Integer := 1;
   end record;

   overriding procedure Initialize (Obj : in out Guarda_Recurso);
   overriding procedure Finalize   (Obj : in out Guarda_Recurso);
end Recursos;
