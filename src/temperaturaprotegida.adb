with Ada.Text_IO; use Ada.Text_IO;

package body TemperaturaProtegida is
   protected body Temperatura is
      procedure Escribir(Valor : Integer) is
      begin
         Temp := Valor;
         Put_Line("Temperatura escrita: " & Integer'Image(Valor) & "º");
      end Escribir;

      procedure Leer(Valor : out Integer) is
      begin
         Valor := Temp;
      end Leer;

      procedure Modificar(Cambio : Integer) is
      begin
         Temp := Temp + Cambio;
      end Modificar;
   end Temperatura;
end TemperaturaProtegida;
