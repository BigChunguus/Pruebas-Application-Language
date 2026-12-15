table 50502 "Registro control producción"
{
    Caption = 'Registro control producción';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Nº entrada"; Integer)
        {
            Caption = 'Nº entrada';
            AutoIncrement = true;
        }

        field(2; "Nº orden producción"; Code[20])
        {
            Caption = 'Nº orden producción';
            DataClassification = CustomerContent;
            TableRelation = "Production Order"."No.";
        }

        field(3; "Nº producto"; Code[20])
        {
            Caption = 'Nº producto';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }

        field(4; "Cantidad prevista"; Decimal)
        {
            Caption = 'Cantidad prevista';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(5; "Fecha validación"; Date)
        {
            Caption = 'Fecha validación';
            DataClassification = CustomerContent;
        }

        field(6; Usuario; Code[50])
        {
            Caption = 'Usuario';
            DataClassification = EndUserIdentifiableInformation;
        }

        field(7; "Validación correcta"; Boolean)
        {
            Caption = 'Validación correcta';
            DataClassification = CustomerContent;
        }

        field(8; Observaciones; Text[500])
        {
            Caption = 'Observaciones';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Nº entrada")
        {
            Clustered = true;
        }

        key(Orden; "Nº orden producción")
        {
        }

        key(Producto; "Nº producto")
        {
        }
    }
}
