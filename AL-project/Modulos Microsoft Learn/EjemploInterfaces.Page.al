page 50354 "Interface Example"
{
    // La página depende de una interfaz, no de una implementación concreta.
    PageType = Card;
    Caption = 'Address Provider Example';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Selection)
            {
                Caption = 'Address Selection';

                field(Destination; Destination)
                {
                    ApplicationArea = All;
                    Caption = 'Destination';
                    ToolTip = 'Select the company or private address provider.';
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
                ToolTip = 'Calls the selected IAddressProvider implementation.';
                Image = Addresses;

                trigger OnAction()
                var
                    AddressProvider: Interface IAddressProvider;
                begin
                    // La fábrica asigna una de las codeunits que implementa el contrato.
                    GetAddressProvider(AddressProvider);
                    Message(AddressProvider.GetAddress());
                end;
            }
        }
    }

    local procedure GetAddressProvider(var AddressProvider: Interface IAddressProvider)
    var
        CompanyAddressProvider: Codeunit "Company Address Provider";
        PrivateAddressProvider: Codeunit "Private Address Provider";
    begin
        if Destination = Destination::Company then
            AddressProvider := CompanyAddressProvider
        else
            AddressProvider := PrivateAddressProvider;
    end;

    var
        Destination: Enum "Address Destination";
}
