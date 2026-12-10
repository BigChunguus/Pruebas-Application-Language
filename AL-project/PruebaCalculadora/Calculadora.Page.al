
page 50311 "Calculadora avanzada"
{
    PageType = Card;
    Caption = 'Calculadora avanzada';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(Entrada)
            {
                Caption = 'Calculadora';

                field(PrimerNumero; PrimerNumero)
                {
                    ApplicationArea = All;
                    Caption = 'Primer número';
                    ToolTip = 'Introduce el primer número de la operación.';
                }

                field(Operacion; Operacion)
                {
                    ApplicationArea = All;
                    Caption = 'Operación';
                    ToolTip = 'Selecciona la operación que quieres realizar.';
                }

                field(SegundoNumero; SegundoNumero)
                {
                    ApplicationArea = All;
                    Caption = 'Segundo número';
                    ToolTip = 'Introduce el segundo número de la operación.';
                }

                // Control que funciona como botón para calcular.
                field(BotonCalcular; TextoBotonCalcular)
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    Editable = false;
                    DrillDown = true;
                    Style = Strong;
                    ToolTip = 'Pulsa aquí para calcular el resultado.';

                    trigger OnDrillDown()
                    begin
                        CalcularOperacion();
                    end;
                }
            }

            group(Resultados)
            {
                Caption = 'Resultado';

                field(Resultado; Resultado)
                {
                    ApplicationArea = All;
                    Caption = 'Resultado';
                    Editable = false;
                    Style = Strong;
                }
            }
        }
    }

    var
        // Variables para almacenar los números introducidos.
        PrimerNumero: Decimal;
        SegundoNumero: Decimal;

        // Variable para almacenar el resultado.
        Resultado: Decimal;

        // Operaciones disponibles.
        Operacion: Option Sumar,Restar,Multiplicar,Dividir,Porcentaje,Descuento,Incremento,Potencia,RaizCuadrada,Factorial,ValorAbsoluto,Media;

        // Texto que se mostrará como botón.
        TextoBotonCalcular: Label 'CALCULAR';

    // Procedimiento principal que ejecuta la operación seleccionada.
    local procedure CalcularOperacion()
    var
        Contador: Decimal;
    begin
        // Reinicia el resultado
        Resultado := 0;

        case Operacion of

            Operacion::Sumar:
                Resultado := PrimerNumero + SegundoNumero;

            Operacion::Restar:
                Resultado := PrimerNumero - SegundoNumero;

            Operacion::Multiplicar:
                Resultado := PrimerNumero * SegundoNumero;

            Operacion::Dividir:
                begin
                    if SegundoNumero = 0 then
                        Error('No se puede dividir entre cero.');

                    Resultado := PrimerNumero / SegundoNumero;
                end;

            Operacion::Porcentaje:
                Resultado := PrimerNumero * SegundoNumero / 100;

            Operacion::Descuento:
                begin
                    if (SegundoNumero < 0) or (SegundoNumero > 100) then
                        Error('El descuento debe estar entre 0 y 100.');

                    Resultado := PrimerNumero - (PrimerNumero * SegundoNumero / 100);
                end;

            Operacion::Incremento:
                begin
                    if (SegundoNumero < 0) or (SegundoNumero > 100) then
                        Error('El incremento debe estar entre 0 y 100.');

                    Resultado := PrimerNumero + (PrimerNumero * SegundoNumero / 100);
                end;

            Operacion::Potencia:
                Resultado := Power(PrimerNumero, SegundoNumero);

            Operacion::RaizCuadrada:
                begin
                    if PrimerNumero < 0 then
                        Error('No se puede calcular la raíz cuadrada de un número negativo.');

                    Resultado := Power(PrimerNumero, 0.5);
                end;

            Operacion::Factorial:
                begin
                    if PrimerNumero < 0 then
                        Error('No se puede calcular el factorial de un número negativo.');

                    if PrimerNumero <> Round(PrimerNumero, 1, '=') then
                        Error('El factorial solo admite números enteros.');

                    if PrimerNumero > 27 then
                        Error('El número máximo permitido para el factorial es 27.');

                    Resultado := 1;
                    Contador := 1;

                    while Contador <= PrimerNumero do begin
                        Resultado := Resultado * Contador;
                        Contador := Contador + 1;
                    end;
                end;

            Operacion::ValorAbsoluto:
                begin
                    if PrimerNumero < 0 then
                        Resultado := -PrimerNumero
                    else
                        Resultado := PrimerNumero;
                end;

            Operacion::Media:
                Resultado := (PrimerNumero + SegundoNumero) / 2;
        end;

        // Actualiza la página para mostrar el resultado.
        CurrPage.Update(false);
    end;
}
