with Ada.Text_IO; use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;

procedure main is

   -- ============================================
   -- TIPO PROTEGIDO PARA LA TEMPERATURA
   -- ============================================
   protected type TemperaturaProtegida is
      procedure escribir(valor: Integer);
      procedure leer(valor: out Integer);
   private
      temp : Integer := 1450;
   end TemperaturaProtegida;

   protected body TemperaturaProtegida is
      procedure escribir(valor: Integer) is
      begin
         temp := valor;
      end escribir;

      procedure leer(valor: out Integer) is
      begin
         -- SIN DELAY aquí (causaba el warning)
         valor := temp;
      end leer;
   end TemperaturaProtegida;

   -- ============================================
   -- TAREA DE CONTROL DEL REACTOR
   -- ============================================
   task type ControlReactor (temp: access TemperaturaProtegida);

   task body ControlReactor is
      id : Integer := 1;
      Periodo : constant Time_Span := Seconds(2);
      Siguiente : Time;
      temperaturaLeida : Integer;
   begin
      Siguiente := Clock;

      loop
         -- SIMULAMOS LA LECTURA DEL SENSOR AQUÍ (0.1s)
         delay 0.1;

         -- Leer temperatura
         temp.leer(temperaturaLeida);

         -- Mostrar temperatura
         Put_Line("Reactor" & Integer'Image(id) &
                  " - Temperatura:" & Integer'Image(temperaturaLeida) & "º");

         -- Esperar al siguiente período
         Siguiente := Siguiente + Periodo;
         delay until Siguiente;
      end loop;
   end ControlReactor;

   -- ============================================
   -- VARIABLES
   -- ============================================
   temp1 : aliased TemperaturaProtegida;

-- ============================================
-- PROGRAMA PRINCIPAL
-- ============================================
begin
   Put_Line("=== Control de Reactores ===");

   declare
      control1 : ControlReactor(temp1'Access);
   begin
      delay 30.0;
   end;

   Put_Line("=== Sistema detenido ===");
end main;
