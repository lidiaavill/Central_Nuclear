with Ada.Text_IO; use Ada.Text_IO;

package body TemperaturaProtegida is

   protected body TemperaturaProtegida is

      -- Inicializar la temperatura a 1450º
      procedure Iniciar is
      begin
         Temp_Actual := 1450.0;
         Dato_Disponible := False;
         Put_Line("Temperatura inicializada a 1450º");
      end Iniciar;

      -- Leer la temperatura (con barrera de sincronización)
      entry Leer(Temp : out Temperatura) when Dato_Disponible is
      begin
         Temp := Temp_Actual;
         Dato_Disponible := False;  -- Consumir el dato
      end Leer;

      -- Simular lectura del sensor (tarda 0.1 segundos)
      procedure Timer is
      begin
         -- Simular el tiempo de lectura del sensor
         delay 0.1;

         -- Marcar que hay un dato disponible
         Dato_Disponible := True;

         -- Para debug (opcional)
         -- Put_Line("Temperatura leída: " & Temperatura'Image(Temp_Actual));
      end Timer;

   end TemperaturaProtegida;

end TemperaturaProtegida;
