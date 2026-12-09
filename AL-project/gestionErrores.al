
codeunit 50209 "Gestion Errores TryFunction"
{
    // Este trigger se ejecuta al iniciar la codeunit.
    trigger OnRun()
    var
        OperacionCorrecta: Boolean;
    begin
        // Ejecutamos el método de prueba y comprobamos su resultado.
        if MyTryMethod() then begin

            // Se ejecuta si no se ha producido ningún error.
            Message('La operación se ha realizado correctamente.');

        end else begin

            // Se ejecuta si el método de prueba ha detectado un error.
            Message('Se ha producido un error.');

            // Obtenemos y mostramos el mensaje de error original.
            Message('Detalle del error: %1', GetLastErrorText());
        end;
    end;

    // El atributo TryFunction permite capturar errores de ejecución.
    [TryFunction]
    local procedure MyTryMethod()
    var
        Numero: Integer;
        Resultado: Integer;
    begin
        // Asignamos un valor a la variable.
        Numero := 10;

        // Provocamos un error intencionadamente:
        // no se puede dividir un número entre cero.
        Resultado := Numero div 0;

        // Esta línea no llegará a ejecutarse.
        Message('Resultado: %1', Resultado);
    end;
}
