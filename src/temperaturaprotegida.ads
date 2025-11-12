package TemperaturaProtegida is
   protected type Temperatura is
      procedure Escribir(Valor : Integer);
      procedure Leer(Valor : out Integer);
      procedure Modificar(Cambio : Integer);
   private
      Temp : Integer := 1400;
   end Temperatura;
end TemperaturaProtegida;
