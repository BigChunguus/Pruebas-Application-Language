
page 50213 "Condicionales"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Instrucciones Condicionales';

    layout
    {
        area(Content)
        {
            group(Entrada)
            {
                Caption = 'Entrada';

                field(Numero1; Numero1)
                {
                    ApplicationArea = All;
                    Caption = 'Primer número';
                    ToolTip = 'Introduce el primer número.';
                }

                field(Numero2; Numero2)
                {
                    ApplicationArea = All;
                    Caption = 'Segundo número';
                    ToolTip = 'Introduce el segundo número.';
                }

                field(Operacion; Operacion)
                {
                    ApplicationArea = All;
                    Caption = 'Operación';
                    ToolTip = 'Selecciona la operación que deseas realizar.';
                }
            }

            group(Salida)
            {
                Caption = 'Resultado';

                field(Resultado; Resultado)
                {
                    ApplicationArea = All;
                    Caption = 'Resultado';
                    Editable = false;
                    ToolTip = 'Muestra el resultado de la operación.';
                }

                field(Mensaje; Mensaje)
                {
                    ApplicationArea = All;
                    Caption = 'Evaluación';
                    Editable = false;
                    ToolTip = 'Indica si el resultado es positivo, negativo o cero.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Ejecutar)
            {
                ApplicationArea = All;
                Caption = 'Ejecutar';
                Image = ExecuteBatch;
                ToolTip = 'Realiza la operación seleccionada.';

                trigger OnAction()
                begin
                    // IF: comprobamos que los números sean diferentes.
                    if Numero1 <> Numero2 then
                        Message('Los números son diferentes.');

                    // CASE: seleccionamos la operación.
                    case Operacion of
                        Operacion::Suma:
                            Resultado := Numero1 + Numero2;

                        Operacion::Resta:
                            Resultado := Numero1 - Numero2;

                        Operacion::Multiplicacion:
                            Resultado := Numero1 * Numero2;

                        Operacion::Division:
                            begin
                                // Comprobamos que no se divida entre cero.
                                if Numero2 <> 0 then
                                    Resultado := Numero1 div Numero2
                                else begin
                                    Message('No se puede dividir entre cero.');
                                    exit;
                                end;
                            end;
                    end;

                    // IF-THEN-ELSE: evaluamos el resultado.
                    if Resultado > 0 then
                        Mensaje := 'Positivo'
                    else
                        if Resultado < 0 then
                            Mensaje := 'Negativo'
                        else
                            Mensaje := 'Cero';

                    // Operador ternario: asignamos un mensaje.
                    Mensaje := Resultado > 0 ? 'Resultado positivo' : 'Resultado cero o negativo';

                    Message('El resultado es %1', Resultado);
                end;
            }
        }
    }

    var
        Numero1: Integer;
        Numero2: Integer;
        Resultado: Integer;
        Mensaje: Text[50];
        Operacion: Option Suma,Resta,Multiplicacion,Division;
}
