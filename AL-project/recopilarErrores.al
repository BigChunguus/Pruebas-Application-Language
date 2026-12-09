
codeunit 50211 "Recopilar Errores"
{
    // Se ejecuta al iniciar la codeunit.
    trigger OnRun()
    begin
        // Ejecutamos las validaciones y recopilamos los posibles errores.
        EjecutarValidaciones();
    end;

    // Este atributo permite recopilar los errores en lugar de detener
    // la ejecución al encontrar el primero.
    [ErrorBehavior(ErrorBehavior::Collect)]
    local procedure EjecutarValidaciones()
    var
        Numero: Integer;
        ErrorRecopilado: ErrorInfo;
        MensajesError: Text;
    begin
        // Asignamos un número que incumple varias condiciones.
        Numero := -9;

        // Ejecutamos las comprobaciones.
        ValidarNumero(Numero);

        // Comprobamos si se ha recopilado algún error.
        if HasCollectedErrors() then begin

            // Recorremos todos los errores recopilados.
            foreach ErrorRecopilado in System.GetCollectedErrors() do begin

                // Añadimos cada mensaje a un texto, separado por saltos de línea.
                MensajesError += ErrorRecopilado.Message + '\';
            end;

            // Borramos los errores recopilados para evitar
            // que Business Central muestre también su propio diálogo.
            ClearCollectedErrors();

            // Mostramos todos los errores juntos.
            Message('Se han encontrado los siguientes errores:\%1', MensajesError);

        end else begin
            // Si no hay errores, mostramos un mensaje de éxito.
            Message('Todas las validaciones se han superado correctamente.');
        end;
    end;

    // Comprueba si el número cumple las condiciones establecidas.
    local procedure ValidarNumero(Numero: Integer)
    begin
        // Comprobamos si el número es impar.
        if Numero mod 2 <> 0 then
            Error(ErrorInfo.Create('El número debe ser par.', true));

        // Comprobamos si el número es mayor que cero.
        if Numero <= 0 then
            Error(ErrorInfo.Create('El número debe ser mayor que cero.', true));

        // Comprobamos si el número es divisible entre tres.
        if Numero mod 3 = 0 then
            Error(ErrorInfo.Create('El número no debe ser divisible entre tres.', true));
    end;
}
