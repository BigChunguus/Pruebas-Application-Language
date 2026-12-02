
page 50214 "Instrucciones Repetitivas"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Instrucciones Repetitivas';

    layout
    {
        area(Content)
        {
            group(Entrada)
            {
                Caption = 'Entrada';

                field(NumeroVueltas; NumeroVueltas)
                {
                    ApplicationArea = All;
                    Caption = 'Número de vueltas';
                    ToolTip = 'Indica cuántas veces se repetirá el bucle.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(BucleFor)
            {
                ApplicationArea = All;
                Caption = 'FOR - Ascendente';
                Image = Calculate;

                trigger OnAction()
                var
                    Contador: Integer;
                    Total: Integer;
                begin
                    // Repetimos el código desde 1 hasta NumeroVueltas.
                    for Contador := 1 to NumeroVueltas do begin
                        Total := Total + 3;
                    end;

                    Message('El resultado del FOR es: %1', Total);
                end;
            }

            action(BucleForDownto)
            {
                ApplicationArea = All;
                Caption = 'FOR DOWNTO - Descendente';
                Image = Calculate;

                trigger OnAction()
                var
                    Contador: Integer;
                    Total: Integer;
                begin
                    // Contamos desde NumeroVueltas hasta 1.
                    for Contador := NumeroVueltas downto 1 do begin
                        Total := Total + Contador;
                    end;

                    Message('El resultado del FOR DOWNTO es: %1', Total);
                end;
            }

            action(BucleForeach)
            {
                ApplicationArea = All;
                Caption = 'FOREACH - Colección';
                Image = Calculate;

                trigger OnAction()
                var
                    ListaNumeros: List of [Integer];
                    Numero: Integer;
                    Total: Integer;
                begin
                    // Añadimos elementos a una lista.
                    ListaNumeros.Add(10);
                    ListaNumeros.Add(20);
                    ListaNumeros.Add(30);

                    // Recorremos todos los elementos de la lista.
                    foreach Numero in ListaNumeros do begin
                        Total := Total + Numero;
                    end;

                    Message('El resultado del FOREACH es: %1', Total);
                end;
            }

            action(BucleWhile)
            {
                ApplicationArea = All;
                Caption = 'WHILE - Mientras';
                Image = Calculate;

                trigger OnAction()
                var
                    Contador: Integer;
                    Total: Integer;
                begin
                    // Repetimos mientras Contador sea menor que NumeroVueltas.
                    while Contador < NumeroVueltas do begin
                        Contador := Contador + 1;
                        Total := Total + Contador;
                    end;

                    Message('El resultado del WHILE es: %1', Total);
                end;
            }

            action(BucleRepeat)
            {
                ApplicationArea = All;
                Caption = 'REPEAT - UNTIL';
                Image = Calculate;

                trigger OnAction()
                var
                    Contador: Integer;
                    Total: Integer;
                begin
                    // Ejecutamos primero y comprobamos después la condición.
                    repeat
                        Contador := Contador + 1;
                        Total := Total + Contador;
                    until Contador >= NumeroVueltas;

                    Message('El resultado del REPEAT es: %1', Total);
                end;
            }

            action(BucleBreak)
            {
                ApplicationArea = All;
                Caption = 'BREAK - Detener';
                Image = Stop;

                trigger OnAction()
                var
                    Contador: Integer;
                    Total: Integer;
                begin
                    // Detenemos el bucle cuando el total supera 8.
                    for Contador := 1 to 10 do begin
                        if Total > 8 then
                            break;

                        Total := Total + 3;
                    end;

                    Message('El bucle se ha detenido. Total: %1', Total);
                end;
            }
        }
    }

    var
        NumeroVueltas: Integer;
}
