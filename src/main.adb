with Ada.Text_IO; use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with TemperaturaProtegida; use TemperaturaProtegida;

procedure Main is

   -- Crear una instancia del objeto protegido
   Temp_Reactor : TemperaturaProtegida.TemperaturaProtegida;

   -- Tarea para simular el muestreo periódico
   task Muestreador;

   task body Muestreador is
      Periodo : constant Time_Span := Seconds(2);
      Siguiente : Time; --Momento del proximo muestreo
      Temp : Temperatura;
   begin
      Siguiente := Clock; --Instante inicial

      for I in 1..5 loop
         -- Simular la lectura del sensor (Timer)
         delay 0.1;

         Temp_Reactor.Marca_Disponible;

         -- Leer la temperatura
         Temp_Reactor.Leer(Temp);

         Put_Line("Muestreo " & Integer'Image(I) &
                  ": Temperatura = " & Temperatura'Image(Temp) & "º");

         -- Esperar al siguiente período
         Siguiente := Siguiente + Periodo;
         delay until Siguiente;
      end loop;

      Put_Line("Muestreador finalizado");
   end Muestreador;

begin
   Put_Line("=== Test de TemperaturaProtegida ===");
   Put_Line("Iniciando sistema...");
   Put_Line("====================================");

   -- Inicializar la temperatura
   Temp_Reactor.Iniciar;

   -- El programa espera a que termine la tarea Muestreador
end Main;
