page 50454 "Lista Jugadores CODE"
{
    PageType = List;
    SourceTable = "Jugadores CODE";
    Caption = 'Jugadores CODE';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Ficha Jugador CODE";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
