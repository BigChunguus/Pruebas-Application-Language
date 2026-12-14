
pageextension 50411 "Ficha empleados formación" extends "Employee Card"
{
    layout
    {
        addlast(Content)
        {
            group(Formacion)
            {
                Caption = 'Formación';

                field("Nivel formación"; Rec."Nivel formación")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica el nivel de formación del empleado.';
                }

                field("Horas formación"; Rec."Horas formación")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica las horas de formación realizadas.';
                }

                field("Puntuación evaluación"; Rec."Puntuación evaluación")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica la puntuación obtenida en la evaluación, de 0 a 10.';
                }

                field("Fecha última evaluación"; Rec."Fecha última evaluación")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indica la fecha de la última evaluación.';
                }

                field("Presupuesto formación"; Rec."Presupuesto formación")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Muestra el presupuesto calculado para el empleado.';
                }
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(CalcularPresupuesto)
            {
                Caption = 'Calcular presupuesto';
                ApplicationArea = All;
                ToolTip = 'Calcula el presupuesto de formación del empleado.';

                trigger OnAction()
                var
                    GestionFormacion: Codeunit "Gestión formación empleados";
                begin
                    GestionFormacion.CalcularPresupuesto(Rec);
                    CurrPage.Update(false);
                end;
            }

            action(ValidarFormacion)
            {
                Caption = 'Validar formación';
                ApplicationArea = All;
                ToolTip = 'Comprueba que los datos de formación sean correctos.';

                trigger OnAction()
                var
                    GestionFormacion: Codeunit "Gestión formación empleados";
                begin
                    GestionFormacion.ValidarEmpleado(Rec);

                    Message('Los datos de formación son correctos.');
                end;
            }

            action(MostrarResumen)
            {
                Caption = 'Mostrar resumen';
                ApplicationArea = All;
                ToolTip = 'Muestra un resumen de la formación del empleado.';

                trigger OnAction()
                var
                    GestionFormacion: Codeunit "Gestión formación empleados";
                begin
                    Message(GestionFormacion.ObtenerResumen(Rec));
                end;
            }
        }
    }
}
