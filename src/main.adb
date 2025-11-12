with Ada.Text_IO; use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with CompuertaProtegida; use CompuertaProtegida;

procedure Main is

   -- ============================================
   -- TIPO PROTEGIDO PARA LA TEMPERATURA
   -- ============================================
   protected type TemperaturaProtegida is
      procedure Escribir(Valor : Integer);
      procedure Leer(Valor : out Integer);
      procedure Modificar(Cambio : Integer);
   private
      Temp : Integer := 1450;
   end TemperaturaProtegida;

   protected body TemperaturaProtegida is
      procedure Escribir(Valor : Integer) is
      begin
         Temp := Valor;
      end Escribir;

      procedure Leer(Valor : out Integer) is
      begin
         Valor := Temp;
      end Leer;

      procedure Modificar(Cambio : Integer) is
      begin
         Temp := Temp + Cambio;
      end Modificar;
   end TemperaturaProtegida;

   -- ============================================
   -- TAREA DE CONTROL DEL REACTOR
   -- ============================================
   task type ControlReactor (
      Temp : access TemperaturaProtegida;
      Comp : access CompuertaProtegida.Compuerta
   );

   task body ControlReactor is
      Id : Integer := 1;
      Periodo : constant Time_Span := Seconds(2);
      Siguiente : Time;
      TemperaturaLeida : Integer;
   begin
      Siguiente := Clock;
      loop
         -- Simulamos la lectura del sensor
         delay 0.1;

         -- Leer temperatura
         Temp.Leer(TemperaturaLeida);

         -- Lógica de decisión
         if TemperaturaLeida < 1500 then
            Put_Line("Reactor" & Integer'Image(Id) &
                     ": Temperatura normal (" & Integer'Image(TemperaturaLeida) & "º)");

         elsif TemperaturaLeida >= 1500 and TemperaturaLeida < 1750 then
            Put_Line("Reactor" & Integer'Image(Id) &
                     ": Temperatura alta (" & Integer'Image(TemperaturaLeida) &
                     "º), abriendo compuerta");

            Comp.Abrir;

            loop
               delay 1.0;
               Temp.Modificar(-50);
               Temp.Leer(TemperaturaLeida);
               exit when TemperaturaLeida < 1500;
            end loop;

            Comp.Cerrar;
            Put_Line("Reactor" & Integer'Image(Id) & ": Temperatura normalizada");

         else
            Put_Line("¡¡¡REACTOR" & Integer'Image(Id) &
                     " CRÍTICO!!! (" & Integer'Image(TemperaturaLeida) & "º)");
            Comp.Abrir;

            loop
               delay 1.0;
               Temp.Modificar(-50);
               Temp.Leer(TemperaturaLeida);
               exit when TemperaturaLeida < 1500;
            end loop;

            Comp.Cerrar;
            Put_Line("Reactor" & Integer'Image(Id) &
                     ": Temperatura normalizada desde estado crítico");
         end if;

         Siguiente := Siguiente + Periodo;
         delay until Siguiente;
      end loop;
   end ControlReactor;

   -- ============================================
   -- VARIABLES
   -- ============================================
   Temp1 : aliased TemperaturaProtegida;
   Comp1 : aliased CompuertaProtegida.Compuerta;

-- ============================================
-- PROGRAMA PRINCIPAL
-- ============================================
begin
   Put_Line("=== Control de Reactores ===");

   declare
      Reactor1 : ControlReactor(Temp1'Access, Comp1'Access);
   begin
      delay 30.0;
   end;

   Put_Line("=== Sistema detenido ===");
end Main;
