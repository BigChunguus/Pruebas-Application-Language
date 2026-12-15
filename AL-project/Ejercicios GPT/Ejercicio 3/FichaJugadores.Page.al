
page 50452 "Ficha Jugadores"
{
    PageType = Card;
    SourceTable = Jugadores;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Ficha de jugador';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Información del jugador';

                field("ID"; Rec."ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'ID antiguo';
                    ToolTip = 'Identificador numérico original del jugador.';
                }

                field("Nombre"; Rec."Nombre")
                {
                    ApplicationArea = All;
                    ToolTip = 'Nombre del jugador.';
                }

                field("Posición"; Rec."Posición")
                {
                    ApplicationArea = All;
                    ToolTip = 'Posición del jugador.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActualizarEstadisticas)
            {
                Caption = 'Actualizar estadísticas';
                ApplicationArea = All;
                Image = Refresh;
                ToolTip = 'Actualiza la información del jugador.';

                trigger OnAction()
                begin
                    Rec.Modify(true);
                    CurrPage.Update(false);

                    Message(
                        'Estadísticas actualizadas para el jugador %1.',
                        Rec."Nombre");
                end;
            }
        }
    }
}
