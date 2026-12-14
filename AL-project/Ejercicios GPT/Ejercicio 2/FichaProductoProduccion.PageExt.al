pageextension 50501 "Ficha producto producción" extends "Item Card"
{
    layout
    {
        addlast(Content)
        {
            group(Produccion)
            {
                Caption = 'Producción';

                field("Producto fabricado"; Rec."Producto fabricado")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica si el producto se fabrica internamente.';
                }

                field("Tiempo fabricación estimado"; Rec."Tiempo fabricación estimado")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica el tiempo estimado de fabricación por unidad.';
                }

                field("Lote obligatorio"; Rec."Lote obligatorio")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica si el producto debe controlarse mediante lotes.';
                }

                field("Coste objetivo"; Rec."Coste objetivo")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica el coste objetivo por unidad.';
                }
            }
        }
    }
}
