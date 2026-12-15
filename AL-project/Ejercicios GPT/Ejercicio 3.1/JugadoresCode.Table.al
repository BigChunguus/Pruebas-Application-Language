table 50453 "Jugadores CODE"
{
    DataClassification = CustomerContent;
    DataCaptionFields = "ID", Nombre;
    DrillDownPageId = "Lista Jugadores CODE";
    LookupPageId = "Lista Jugadores CODE";

    fields
    {
        field(1; "ID"; Code[20])
        {
            DataClassification = SystemMetadata;
            Caption = 'ID';
            Editable = false;
        }
        field(2; Nombre; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Nombre';
        }
        field(3; Posicion; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Posición';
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
        if "ID" = '' then begin
            NoSeries.TestAutomatic('JUGADORES-CODE');
            "ID" := NoSeries.GetNextNo('JUGADORES-CODE', WorkDate());
        end;
    end;
}
