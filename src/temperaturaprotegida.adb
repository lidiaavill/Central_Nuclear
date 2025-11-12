with Ada.Text_IO; use Ada.Text_IO;

package body TemperaturaProtegida is -- implementación del paquete

   protected body TemperaturaProtegida is

      -- Productor (Produce datos)
      procedure Iniciar is
      begin
         Temp_Actual := 1450.0;
         Dato_Disponible := False; --No hay dato disponible para leer
         Put_Line("Temperatura inicializada a 1450º");
      end Iniciar;

      -- Leer la temperatura (con barrera de sincronización)
      -- Consumidor (consume datos)
      entry Leer(Temp : out Temperatura) when Dato_Disponible is
      begin
         Temp := Temp_Actual;
         Dato_Disponible := False;  -- Consumir el dato
      end Leer;

      -- Marcar que hay un dato disponible para leer
      procedure Marca_Disponible is
      begin
         -- Marcar que hay un dato disponible
         Dato_Disponible := True;

         -- Para debug (opcional)
         Put_Line("Temperatura leída: " & Temperatura'Image(Temp_Actual));
      end Marca_Disponible;

    procedure Modificar(Delta : Temperatura) is
   begin
      Temp_Actual := Temp_Actual + Delta;
      end Modificar;

   end TemperaturaProtegida



end TemperaturaProtegida;
