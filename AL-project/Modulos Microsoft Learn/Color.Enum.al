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
