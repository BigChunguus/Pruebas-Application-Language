
page 50451 "Pagina Jugadores"
{
    PageType = List;
    SourceTable = Jugadores;
    Caption = 'Jugadores';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Ficha Jugadores";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("ID"; Rec."ID")
                {
                    ApplicationArea = All;
                    Caption = 'ID antiguo';
                }

                field("Nombre"; Rec."Nombre")
                {
                    ApplicationArea = All;
                }

                field("Posición"; Rec."Posición")
                {
                    ApplicationArea = All;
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
