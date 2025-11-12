with Ada.Text_IO; use Ada.Text_IO;

package CompuertaProtegida is

   type Estado_Compuerta is (Abierta, Cerrada);

   protected type Compuerta is
      procedure Iniciar;
      procedure Abrir;
      procedure Cerrar;
      function Esta_Abierta return Boolean;
   private
      Estado : Estado_Compuerta := Cerrada;
   end Compuerta;

end CompuertaProtegida;
