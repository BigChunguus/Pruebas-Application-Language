
codeunit 50210 "Funciones Dialogo"
{
    // Punto de entrada de la codeunit.
    trigger OnRun()
    var
        // Opciones que aparecerán en el menú.
        Opciones: Text;
        OpcionSeleccionada: Integer;
    begin
        // Definimos las opciones disponibles.
        Opciones := 'Mostrar mensaje,Mostrar error,Confirmar acción,Mostrar progreso';

        // Mostramos un menú para elegir qué ejemplo ejecutar.
        OpcionSeleccionada := StrMenu(Opciones, 1, 'Ejemplos de interacción');

        // Ejecutamos el procedimiento correspondiente a la opción elegida.
        case OpcionSeleccionada of
            1:
                MostrarMensaje();
            2:
                MostrarError();
            3:
                ConfirmarAccion();
            4:
                MostrarProgreso();
        end;
    end;

    // --------------------------------------------------
    // 1. MESSAGE
    // --------------------------------------------------

    local procedure MostrarMensaje()
    var
        MensajeInformativo: Label 'El proceso se ha completado correctamente.';
    begin
        // Muestra un mensaje informativo al usuario.
        Message(MensajeInformativo);
    end;

    // --------------------------------------------------
    // 2. ERROR
    // --------------------------------------------------

    local procedure MostrarError()
    var
        MensajeError: Label 'No se puede continuar porque se ha producido un error.';
    begin
        // Muestra un error y detiene la ejecución del procedimiento.
        Error(MensajeError);
    end;

    // --------------------------------------------------
    // 3. CONFIRM
    // --------------------------------------------------

    local procedure ConfirmarAccion()
    var
        Respuesta: Boolean;
        MensajeConfirmacion: Label '¿Desea continuar con la operación?';
        MensajeAceptado: Label 'Ha confirmado la operación.';
        MensajeCancelado: Label 'Ha cancelado la operación.';
    begin
        // Pregunta al usuario si desea continuar.
        // El segundo parámetro indica la respuesta predeterminada.
        Respuesta := Confirm(MensajeConfirmacion, true);

        // Comprobamos la respuesta del usuario.
        if Respuesta then
            Message(MensajeAceptado)
        else
            Message(MensajeCancelado);
    end;

    // --------------------------------------------------
    // 4. DIALOG - VENTANA DE PROGRESO
    // --------------------------------------------------

    local procedure MostrarProgreso()
    var
        VentanaProgreso: Dialog;
        Contador: Integer;
        MensajeProgreso: Label 'Procesando registros...\Estado: #1########';
        MensajeFinalizado: Label 'El procesamiento ha terminado.';
    begin
        // Abrimos una ventana que muestra el progreso.
        // #1 indica el campo que actualizaremos.
        VentanaProgreso.Open(MensajeProgreso);

        // Simulamos el procesamiento de 100 registros.
        for Contador := 1 to 100 do begin

            // Actualizamos el valor mostrado en la ventana.
            VentanaProgreso.Update(1, Contador);
        end;

        // Cerramos la ventana de progreso.
        VentanaProgreso.Close();

        // Informamos al usuario de que hemos terminado.
        Message(MensajeFinalizado);
    end;
}
