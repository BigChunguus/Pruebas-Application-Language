page 50353 "Data Access Example"
{
    // La ficha no tiene SourceTable: los datos se consultan mediante variables Record.
    PageType = Card;
    Caption = 'Data Access Example';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(CustomerFilter)
            {
                Caption = 'Customer Filter';

                field(CustomerNo; CustomerNo)
                {
                    ApplicationArea = All;
                    Caption = 'Customer No.';
                    ToolTip = 'Enter a customer number to retrieve.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowCustomer)
            {
                ApplicationArea = All;
                Caption = 'Find Customer';
                ToolTip = 'Retrieves one customer by its primary key.';
                Image = Find;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    // Get busca una sola fila por clave primaria y devuelve si existe.
                    if not Customer.Get(CustomerNo) then
                        Error('Customer %1 was not found.', CustomerNo);

                    Message('Customer name: %1', Customer.Name);
                end;
            }
            action(CountCustomers)
            {
                ApplicationArea = All;
                Caption = 'Count Customers';
                ToolTip = 'Counts customers whose number starts with the entered value.';
                Image = Calculate;

                trigger OnAction()
                begin
                    Message('Matching customers: %1', CountMatchingCustomers());
                end;
            }
        }
    }

    local procedure CountMatchingCustomers(): Integer
    var
        Customer: Record Customer;
        CustomerCount: Integer;
    begin
        // SetFilter restringe FindSet; Next recorre el conjunto filtrado.
        Customer.SetFilter("No.", '%1*', CustomerNo);
        if Customer.FindSet() then
            repeat
                CustomerCount += 1;
            until Customer.Next() = 0;

        exit(CustomerCount);
    end;

    var
        CustomerNo: Code[20];
}
