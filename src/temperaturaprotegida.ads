with Ada.Text_IO; use Ada.Text_IO;

package CompuertaProtegida is

   type Estado_Compuerta is (Abierta, Cerrada);

   protected type Tipo_Compuerta is
      procedure Iniciar;
      procedure Abrir;
      procedure Cerrar;
      function EstaAbierta return Boolean;
   private
      Estado : Estado_Compuerta := Cerrada;
   end Tipo_Compuerta;

end CompuertaProtegida;
