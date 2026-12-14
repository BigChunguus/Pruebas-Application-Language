page 50503 "Lista control producción"
{
    PageType = List;
    SourceTable = "Registro control producción";
    Caption = 'Registro control producción';
    ApplicationArea = All;
    UsageCategory = History;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Nº orden producción"; Rec."Nº orden producción")
                {
                    ApplicationArea = All;
                }

                field("Nº producto"; Rec."Nº producto")
                {
                    ApplicationArea = All;
                }

                field("Cantidad prevista"; Rec."Cantidad prevista")
                {
                    ApplicationArea = All;
                }

                field("Fecha validación"; Rec."Fecha validación")
                {
                    ApplicationArea = All;
                }

                field(Usuario; Rec.Usuario)
                {
                    ApplicationArea = All;
                }

                field("Validación correcta"; Rec."Validación correcta")
                {
                    ApplicationArea = All;
                }

                field(Observaciones; Rec.Observaciones)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
