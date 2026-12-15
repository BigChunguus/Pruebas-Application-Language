table 50450 "Jugadores"
{
    DataClassification = ToBeClassified;
    DataCaptionFields = "ID", "Nombre";

    fields
    {
        // Identificador antiguo / principal
        field(1; "ID"; Integer)
        {
            DataClassification = SystemMetadata;
            Caption = 'ID';
        }

        field(2; "Nombre"; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(3; "Posición"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        // Campo eliminado
        field(4; "ID nuevo"; Code[20])
        {
            DataClassification = CustomerContent;
            ObsoleteState = Removed;
            ObsoleteReason = 'Campo eliminado';
        }
    }

    keys
    {
        key(PK; "ID")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "ID" = 0 then begin
            NoSeries.TestAutomatic('JUGADORES');
            Evaluate("ID", NoSeries.GetNextNo('JUGADORES', WorkDate()));
        end;
    end;
}