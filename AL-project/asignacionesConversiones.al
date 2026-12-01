codeunit 50100 "Asignaciones Conversiones"
{
    // Procedimiento que realiza asignaciones y conversiones de tipos de datos.
    procedure AsignarYConvertir()
    var
        // Declara variables de diferentes tipos de datos.
        MiEntero: Integer;
        MiDecimal: Decimal;
        MiTexto: Text[50];
        MiBooleano: Boolean;
        Descripcion: Text[100];
        Codigo: Code[100];
    begin
        // Asigna un valor entero.
        MiEntero := 10;

        // Convierte el entero a decimal.
        MiDecimal := Decimal(MiEntero);

        // Convierte el decimal a texto.
        MiTexto := Format(MiDecimal);

        // Asigna un valor booleano basado en una condición.
        MiBooleano := (MiEntero > 5);

        // Muestra un mensaje con los valores asignados y convertidos.
        Message('Entero: %1, Decimal: %2, Texto: %3, Booleano: %4',
                MiEntero, MiDecimal, MiTexto, MiBooleano);

        // Asigna valores a las variables de tipo Text y Code.
        Descripcion := 'Este es un ejemplo de asignación y conversión.';
        Codigo := Descripcion;

    end;
}