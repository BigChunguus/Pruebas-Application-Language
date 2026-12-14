tableextension 50500 "Producto producción" extends Item
{
    fields
    {
        field(50500; "Producto fabricado"; Boolean)
        {
            Caption = 'Producto fabricado';
            DataClassification = CustomerContent;
        }

        field(50501; "Tiempo fabricación estimado"; Decimal)
        {
            Caption = 'Tiempo fabricación estimado';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(50502; "Lote obligatorio"; Boolean)
        {
            Caption = 'Lote obligatorio';
            DataClassification = CustomerContent;
        }

        field(50503; "Coste objetivo"; Decimal)
        {
            Caption = 'Coste objetivo';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
    }
}
