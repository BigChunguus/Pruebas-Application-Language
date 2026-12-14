
tableextension 50410 "Empleados formación" extends Employee
{
    fields
    {
        field(50400; "Horas formación"; Decimal)
        {
            Caption = 'Horas de formación';
            DataClassification = CustomerContent;
        }

        field(50401; "Presupuesto formación"; Decimal)
        {
            Caption = 'Presupuesto de formación';
            DataClassification = CustomerContent;
        }

        field(50402; "Puntuación evaluación"; Decimal)
        {
            Caption = 'Puntuación de evaluación';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(50403; "Fecha última evaluación"; Date)
        {
            Caption = 'Fecha de última evaluación';
            DataClassification = CustomerContent;
        }

        field(50404; "Nivel formación"; Enum "Nivel formación")
        {
            Caption = 'Nivel de formación';
            DataClassification = CustomerContent;
        }
    }
}
