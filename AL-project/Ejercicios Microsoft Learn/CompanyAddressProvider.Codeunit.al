codeunit 50340 "Company Address Provider" implements IAddressProvider
{
    procedure GetAddress(): Text
    begin
        exit('Company address, Denmark 2800');
    end;
}
