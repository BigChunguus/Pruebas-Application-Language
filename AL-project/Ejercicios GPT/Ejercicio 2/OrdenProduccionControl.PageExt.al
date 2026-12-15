pageextension 50505 "Control orden producción" extends "Production Order List"
{
    actions
    {
        addlast(Processing)
        {
            action(ValidarOrdenProduccion)
            {
                ApplicationArea = All;
                Caption = 'Validar orden producción';
                Image = Check;
                ToolTip = 'Comprueba los datos de producción y registra el resultado del control.';

                trigger OnAction()
                var
                    GestionProduccion: Codeunit "Gestión producción";
                    Observaciones: Text[500];
                    EsValida: Boolean;
                begin
                    EsValida := GestionProduccion.ValidarOrden(Rec, Observaciones);
                    GestionProduccion.RegistrarResultadoValidacion(Rec, EsValida, Observaciones);

                    if EsValida then
                        Message('La orden %1 es válida.\%2', Rec."No.", GestionProduccion.ObtenerResumen(Rec."No."))
                    else
                        Message(
                            'La orden %1 tiene incidencias: %2\%3',
                            Rec."No.",
                            Observaciones,
                            GestionProduccion.ObtenerResumen(Rec."No."));
                end;
            }

            action(ConsultarControlesProduccion)
            {
                ApplicationArea = All;
                Caption = 'Consultar controles';
                Image = History;
                ToolTip = 'Consulta el historial de controles de la orden seleccionada.';

                trigger OnAction()
                var
                    RegistroControl: Record "Registro control producción";
                    ListaControles: Page "Lista control producción";
                begin
                    RegistroControl.SetRange("Nº orden producción", Rec."No.");
                    ListaControles.SetTableView(RegistroControl);
                    ListaControles.Run();
                end;
            }
        }
    }
}
