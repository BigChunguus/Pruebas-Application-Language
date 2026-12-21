codeunit 50341 "Private Address Provider" implements IAddressProvider
{
    procedure GetAddress(): Text
    begin
        exit('Home address, Denmark 2800');
    end;
}
