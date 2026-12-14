
pageextension 50412 "Lista empleados formación" extends "Employee List"
{
    layout
    {
        addlast(Control1)
        {
            field("Nivel formación"; Rec."Nivel formación")
            {
                ApplicationArea = All;
                ToolTip = 'Muestra el nivel de formación del empleado.';
            }

            field("Horas formación"; Rec."Horas formación")
            {
                ApplicationArea = All;
                ToolTip = 'Muestra las horas de formación del empleado.';
            }

            field("Presupuesto formación"; Rec."Presupuesto formación")
            {
                ApplicationArea = All;
                ToolTip = 'Muestra el presupuesto de formación del empleado.';
            }
        }
    }
}
