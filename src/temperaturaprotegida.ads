with System;
with Ada.Real_Time; use Ada.Real_Time;

package TemperaturaProtegida is

   -- Definición del tipo Temperatura
   type Temperatura is new Float range 0.0 .. 3000.0;

   -- Protected type para manejar la temperatura de forma segura - establece la tempratura mas alta del sistema
   protected type TemperaturaProtegida is
      pragma Priority(System.Default_Priority);

      -- Operaciones públicas
      procedure Iniciar; --Iniciar temperatura
      entry Leer(Temp : out Temperatura); -- Permite sincronización con barrera
      procedure Marca_Disponible;

   private
      -- Variables privadas; solo accesibles dentro del protected
      Temp_Actual : Temperatura := 1450.0; -- Almacena temperatura actual del reactor
      Dato_Disponible : Boolean := False; -- Flag de sincronización
   end TemperaturaProtegida;

end TemperaturaProtegida;
