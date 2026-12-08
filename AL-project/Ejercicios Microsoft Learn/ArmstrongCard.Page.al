
page 50113 "Armstrong Card"
{
    // Configuración general de la página.
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Números de Armstrong';

    layout
    {
        area(Content)
        {
            // No necesitamos controles visuales,
            // porque el resultado se mostrará en un mensaje.
        }
    }

    // Este trigger se ejecuta automáticamente al abrir la página.
    trigger OnOpenPage()
    var
        // Contadores y variables utilizadas en los cálculos.
        Counter1, Counter2, PowerNumber, Number, Result : Integer;

        // Guarda el número que estamos comprobando como texto.
        CounterText: Text[5];

        // Almacena el resultado final que mostraremos.
        ArmstrongNumbers, Newline : Text;

        // Lista donde guardaremos los números de Armstrong encontrados.
        ResultList: List of [Integer];

        // Caracteres utilizados para generar saltos de línea.
        Ch10, Ch13 : Char;
    begin
        // Definimos los caracteres de salto de línea.
        Ch10 := 10;
        Ch13 := 13;
        Newline := Format(Ch10) + Format(Ch13);

        // Recorremos todos los números desde 0 hasta 10000.
        for Counter1 := 0 to 10000 do begin

            // Convertimos el número actual a texto.
            CounterText := Format(Counter1);

            // Obtenemos el último dígito, que será el exponente.
            Evaluate(
                PowerNumber,
                CopyStr(CounterText, StrLen(CounterText), 1)
            );

            // Recorremos cada dígito del número actual.
            for Counter2 := 1 to StrLen(CounterText) do begin

                // Extraemos un dígito y lo convertimos a Integer.
                Evaluate(
                    Number,
                    CopyStr(CounterText, Counter2, 1)
                );

                // Elevamos el dígito al exponente y sumamos el resultado.
                Result += Power(Number, PowerNumber);
            end;

            // Si la suma coincide con el número original,
            // lo añadimos a la lista de números de Armstrong.
            if Result = Counter1 then
                ResultList.Add(Result);

            // Reiniciamos la suma para comprobar el siguiente número.
            Clear(Result);
        end;

        // Recorremos la lista y añadimos cada resultado al texto final.
        foreach Counter1 in ResultList do
            ArmstrongNumbers += Newline + Format(Counter1);

        // Mostramos todos los números encontrados en una ventana.
        Message(ArmstrongNumbers);
    end;
}
