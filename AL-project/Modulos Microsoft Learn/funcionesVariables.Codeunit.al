
codeunit 50208 "Funciones Variables"
{
    procedure ProbarFuncionesVariables()
    var
        // Variables para probar Clear y ClearAll.
        MiTexto: Text[50];
        MiNumero: Integer;
        MiBooleano: Boolean;

        // Variables para probar Evaluate.
        TextoNumero: Text[20];
        NumeroConvertido: Integer;

        // Variables para probar Format.
        NumeroOriginal: Integer;
        TextoConvertido: Text[20];
    begin
        // --------------------------------------------------
        // 1. CLEAR
        // --------------------------------------------------

        // Asignamos un valor inicial a la variable.
        MiTexto := 'Hola Business Central';

        // Mostramos el contenido antes de borrar la variable.
        Message('Antes de Clear: %1', MiTexto);

        // Restablecemos la variable a su valor predeterminado.
        Clear(MiTexto);

        // Mostramos el contenido después de borrarla (vacío).
        Message('Después de Clear: "%1"', MiTexto);


        // --------------------------------------------------
        // 2. CLEARALL
        // --------------------------------------------------

        // Asignamos valores a varias variables.
        MiTexto := 'Texto de prueba';
        MiNumero := 100;
        MiBooleano := true;

        // Restablecemos todas las variables del objeto
        // a sus valores predeterminados.
        ClearAll();

        // Comprobamos que las variables se han reiniciado.
        Message(
            'Después de ClearAll:\Texto: "%1"\Número: %2\Booleano: %3',
            MiTexto,
            MiNumero,
            MiBooleano
        );


        // --------------------------------------------------
        // 3. EVALUATE
        // --------------------------------------------------

        // Guardamos un número como texto.
        TextoNumero := '250';

        // Convertimos el texto a un número entero.
        if Evaluate(NumeroConvertido, TextoNumero) then
            Message('Texto "%1" convertido a Integer: %2', TextoNumero, NumeroConvertido)
        else
            Message('No se pudo convertir el texto a número');


        // --------------------------------------------------
        // 4. FORMAT
        // --------------------------------------------------

        // Asignamos un valor numérico.
        NumeroOriginal := 350;

        // Convertimos el número a texto.
        TextoConvertido := Format(NumeroOriginal);

        // Mostramos el resultado de la conversión.
        Message(
            'Número original: %1\Texto convertido: %2',
            NumeroOriginal,
            TextoConvertido
        );
    end;
}
