page 50115 "Basic Translation Page"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Basic Translation Page';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field(CustomerName; CustomerName)
                {
                    ApplicationArea = All;
                    Caption = 'Customer Name';
                    ToolTip = 'Specifies the customer name.';
                }
            }
        }
    }

    var
        CustomerName: Text[100];
}
