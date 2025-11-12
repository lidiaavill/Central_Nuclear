with Ada.Text_IO; use Ada.Text_IO;

package body CompuertaProtegida is
   protected body Compuerta is
      procedure Iniciar is
      begin
         Estado := Cerrada;
         Put_Line("Compuerta inicializada (Cerrada)");
      end Iniciar;

      procedure Abrir is
      begin
         if Estado = Cerrada then
            delay 0.1;  -- Simula el tiempo que tarda el actuador
            Estado := Abierta;
            Put_Line("Compuerta ABIERTA");
         end if;
      end Abrir;

      procedure Cerrar is
      begin
         if Estado = Abierta then
            delay 0.1;  -- Simula el tiempo que tarda el actuador
            Estado := Cerrada;
            Put_Line("Compuerta CERRADA");
         end if;
      end Cerrar;

      function Esta_Abierta return Boolean is
      begin
         return Estado = Abierta;
      end Esta_Abierta;
   end Compuerta;
end CompuertaProtegida;
