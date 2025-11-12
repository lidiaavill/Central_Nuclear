with Ada.Text_IO; use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with CompuertaProtegida; use CompuertaProtegida;
with TemperaturaProtegida; use TemperaturaProtegida;

procedure Main is
   -- ============================================
   -- TAREA DE CONTROL DEL REACTOR
   -- ============================================
   task type ControlReactor (
      ID_Reactor : Integer;
      Temp : access TemperaturaProtegida.Temperatura;
      Comp : access CompuertaProtegida.Compuerta
   );

   task body ControlReactor is
      Periodo : constant Time_Span := Seconds(2);
      Siguiente : Time;
      TemperaturaLeida : Integer;
   begin
      Siguiente := Clock;
      loop
         -- Simulamos la lectura del sensor (tarda 0.1s según enunciado)
         delay 0.1;

         -- Leer temperatura
         Temp.Leer(TemperaturaLeida);

         -- Lógica de decisión
         if TemperaturaLeida < 1500 then
            -- CASO 1: Temperatura normal
            Put_Line("Reactor" & Integer'Image(ID_Reactor) &
                     ": Temperatura normal (" & Integer'Image(TemperaturaLeida) & "º)");

         elsif TemperaturaLeida >= 1500 and TemperaturaLeida < 1750 then
            -- CASO 2: Temperatura alta
            Put_Line("Reactor" & Integer'Image(ID_Reactor) &
                     ": Temperatura alta (" & Integer'Image(TemperaturaLeida) &
                     "º), abriendo compuerta");
            Comp.Abrir;

            loop
               delay 1.0;  -- Enfriamiento durante 1 segundo
               Temp.Modificar(-50);  -- Baja 50º por segundo
               Temp.Leer(TemperaturaLeida);
               exit when TemperaturaLeida < 1500;
            end loop;

            Comp.Cerrar;
            Put_Line("Reactor" & Integer'Image(ID_Reactor) &
                     ": Temperatura normalizada");

         else
            -- CASO 3: Temperatura crítica (>= 1750º)
            Put_Line("¡¡¡REACTOR" & Integer'Image(ID_Reactor) &
                     " CRÍTICO!!! (" & Integer'Image(TemperaturaLeida) & "º)");
            Comp.Abrir;

            loop
               delay 1.0;
               Temp.Modificar(-50);
               Temp.Leer(TemperaturaLeida);
               exit when TemperaturaLeida < 1500;
            end loop;

            Comp.Cerrar;
            Put_Line("Reactor" & Integer'Image(ID_Reactor) &
                     ": Temperatura normalizada desde estado crítico");
         end if;

         -- Esperar hasta el siguiente periodo
         Siguiente := Siguiente + Periodo;
         delay until Siguiente;
      end loop;
   end ControlReactor;

   -- ============================================
   -- VARIABLES
   -- ============================================
   Temp1 : aliased TemperaturaProtegida.Temperatura;
   Comp1 : aliased CompuertaProtegida.Compuerta;  --Declarado como aliased

-- ============================================
-- PROGRAMA PRINCIPAL
-- ============================================
begin
   Put_Line("=== Control de Reactores ===");

   --Inicializar la compuerta
   Comp1.Iniciar;

   declare
      --Pasar Comp1'Access a la tarea
      Reactor1 : ControlReactor(1, Temp1'Access, Comp1'Access);
   begin
      delay 30.0;  -- Dejar correr el sistema 30 segundos
   end;

   Put_Line("=== Sistema detenido ===");
end Main;
