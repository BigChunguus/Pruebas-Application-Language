codeunit 50100 HelloWorld
{
    var
        myInt, nextInt, thirdInt : Integer;
        isValid, doCheck : Boolean;

}
table 50100 MiPrimeraTabla
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ID"; Integer)
        {
            DataClassification = SystemMetadata;
        }
        field(2; "Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "ID")
        {
            Clustered = true;
        }
    }
}