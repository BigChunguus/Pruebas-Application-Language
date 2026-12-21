page 50342 "My Address"
{
    PageType = Card;
    Caption = 'Address Provider Exercise';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Selection)
            {
                Caption = 'Address Selection';

                field(SendTo; SendTo)
                {
                    ApplicationArea = All;
                    Caption = 'Send To';
                    ToolTip = 'Select which address provider to use.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowAddress)
            {
                ApplicationArea = All;
                Caption = 'Show Address';
                ToolTip = 'Displays the address from the selected implementation.';
                Image = Addresses;

                trigger OnAction()
                var
                    AddressProvider: Interface IAddressProvider;
                begin
                    GetAddressProvider(AddressProvider);
                    Message(AddressProvider.GetAddress());
                end;
            }
            action(SendToHome)
            {
                ApplicationArea = All;
                Caption = 'Send to Home';
                ToolTip = 'Select the private address implementation.';
                Image = Home;

                trigger OnAction()
                begin
                    SendTo := SendTo::Private;
                end;
            }
            action(SendToWork)
            {
                ApplicationArea = All;
                Caption = 'Send to Work';
                ToolTip = 'Select the company address implementation.';
                Image = WorkCenter;

                trigger OnAction()
                begin
                    SendTo := SendTo::Company;
                end;
            }
        }
    }

    local procedure GetAddressProvider(var AddressProvider: Interface IAddressProvider)
    var
        CompanyAddressProvider: Codeunit "Company Address Provider";
        PrivateAddressProvider: Codeunit "Private Address Provider";
    begin
        // The enum choice determines which implementation satisfies the interface.
        if SendTo = SendTo::Company then
            AddressProvider := CompanyAddressProvider
        else
            AddressProvider := PrivateAddressProvider;
    end;

    var
        SendTo: Enum "Address Destination";
}
