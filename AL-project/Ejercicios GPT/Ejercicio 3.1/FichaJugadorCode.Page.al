page 50455 "Ficha Jugador CODE"
{
    PageType = Card;
    SourceTable = "Jugadores CODE";
    Caption = 'Ficha de jugador CODE';
    ApplicationArea = All;
    UsageCategory = Documents;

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
                    ToolTip = 'Identificador asignado automáticamente mediante la serie JUGADORES.';
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                    ToolTip = 'Nombre del jugador.';
                }
                field(Posicion; Rec.Posicion)
                {
                    ApplicationArea = All;
                    ToolTip = 'Posición del jugador.';
                }
            }
        }
    }
}
