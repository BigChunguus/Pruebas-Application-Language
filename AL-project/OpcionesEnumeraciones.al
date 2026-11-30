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

// Enum que define los diferentes colores disponibles.
enum 50100 Color
{
    // Permite ampliar esta enumeración desde otras extensiones.
    Extensible = true;

    // Nombre descriptivo.
    Caption = 'Colores';

    // Primer valor.
    value(0; Red)
    {
        Caption = 'Rojo';
    }

    // Segundo valor.
    value(1; Green)
    {
        Caption = 'Verde';
    }

    // Tercer valor.
    value(2; Blue)
    {
        Caption = 'Azul';
    }
}