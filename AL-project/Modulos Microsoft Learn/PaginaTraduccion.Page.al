page 50115 "Basic Translation Page"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Ejemplo básico de traducción';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Información general';

                field(CustomerName; CustomerName)
                {
                    ApplicationArea = All;
                    Caption = 'Nombre del cliente';
                    ToolTip = 'Indica el nombre del cliente.';
                }
            }
        }
    }

    var
        CustomerName: Text[100];
}
