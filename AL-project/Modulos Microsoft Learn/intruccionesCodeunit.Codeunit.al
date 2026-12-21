
/// <summary>
/// Demuestra el uso de comentarios, documentación XML,
/// regiones de código e instrucciones compuestas.
/// </summary>
codeunit 50110 Instrucciones
{
    // #region Variables
    var
        Numero1: Integer;
        Numero2: Integer;
        Resultado: Integer;
    // #endregion Variables

    /// <summary>
    /// Calcula la suma de dos números y muestra el resultado.
    /// </summary>
    procedure CalcularSuma()
    begin
        // Asignamos valores iniciales a las variables.
        Numero1 := 10;
        Numero2 := 20;

        #region Calculo
        // Calculamos la suma mediante una instrucción compuesta.
        begin
            Resultado := Numero1 + Numero2;
            Message('El resultado es %1', Resultado);
        end;
        #endregion Calculo
    end;

    /// <summary>
    /// Restablece todas las variables a sus valores iniciales.
    /// </summary>
    procedure ReiniciarValores()
    begin
        /*
            Restablecemos todas las variables.
            Este es un comentario de varias líneas.
        */
        Numero1 := 0;
        Numero2 := 0;
        Resultado := 0;
    end;
}
