// Codeunit que contiene el procedimiento para trabajar con enumeraciones.
codeunit 50101 OpcionesEnumeraciones
{
    // Procedimiento que selecciona un color y muestra un mensaje.
    procedure SeleccionarColor()
    var
        // Declara una variable de tipo Option para almacenar el color favorito.
        MiColorFavorito: Option Color;
    begin
        // Asigna un valor a la variable.
        MiColorFavorito := MiColorFavorito::Color;

        // Muestra un mensaje con el valor seleccionado.
        Message('Mi color favorito es %1', MiColorFavorito);
    end;
}