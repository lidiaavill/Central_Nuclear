with System;
with Ada.Real_Time; use Ada.Real_Time;

package TemperaturaProtegida is

   -- Definición del tipo Temperatura
   type Temperatura is new Float range 0.0 .. 3000.0;

   -- Protected type para manejar la temperatura de forma segura
   protected type TemperaturaProtegida is
      pragma Interrupt_Priority(System.Interrupt_Priority'Last);

      -- Operaciones públicas
      procedure Iniciar;
      entry Leer(Temp : out Temperatura);
      procedure Timer;

   private
      -- Variables privadas
      Temp_Actual : Temperatura := 1450.0;
      Dato_Disponible : Boolean := False;
   end TemperaturaProtegida;

end TemperaturaProtegida;
