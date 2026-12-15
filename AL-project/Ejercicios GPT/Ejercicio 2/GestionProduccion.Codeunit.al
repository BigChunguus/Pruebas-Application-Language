codeunit 50504 "Gestión producción"
{
    procedure ValidarOrden(Orden: Record "Production Order"; var Observaciones: Text[500]): Boolean
    var
        Producto: Record Item;
        ListaMateriales: Record "Production BOM Header";
        Ruta: Record "Routing Header";
        EsValida: Boolean;
    begin
        EsValida := true;
        Clear(Observaciones);

        if Orden.Quantity <= 0 then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'La cantidad debe ser superior a cero.');
        end;

        if not Producto.Get(Orden."Source No.") then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'No existe el producto indicado en la orden.');
        end else begin
            if not Producto."Producto fabricado" then begin
                EsValida := false;
                AgregarObservacion(Observaciones, 'El producto no está marcado como fabricado internamente.');
            end;

            if Producto."Production BOM No." = '' then begin
                EsValida := false;
                AgregarObservacion(Observaciones, 'El producto no tiene una lista de materiales asignada.');
            end else
                if not ListaMateriales.Get(Producto."Production BOM No.") then begin
                    EsValida := false;
                    AgregarObservacion(Observaciones, 'No existe la lista de materiales asignada al producto.');
                end else
                    if ListaMateriales.Status <> ListaMateriales.Status::Certified then begin
                        EsValida := false;
                        AgregarObservacion(Observaciones, 'La lista de materiales del producto no está certificada.');
                    end;
        end;

        if Orden."Routing No." = '' then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'La orden no tiene una ruta de producción asignada.');
        end else
            if not Ruta.Get(Orden."Routing No.") then begin
                EsValida := false;
                AgregarObservacion(Observaciones, 'No existe la ruta asignada a la orden.');
            end else
                if Ruta.Status <> Ruta.Status::Certified then begin
                    EsValida := false;
                    AgregarObservacion(Observaciones, 'La ruta de producción de la orden no está certificada.');
                end;

        if (Orden."Starting Date" <> 0D) and (Orden."Ending Date" <> 0D) and
           (Orden."Ending Date" < Orden."Starting Date")
        then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'La fecha de fin no puede ser anterior a la fecha de inicio.');
        end;

        if EsValida then
            Observaciones := 'Validación correcta.';

        exit(EsValida);
    end;

    procedure RegistrarResultadoValidacion(Orden: Record "Production Order"; EsValida: Boolean; Observaciones: Text[500])
    var
        RegistroControl: Record "Registro control producción";
    begin
        RegistroControl.Init();
        RegistroControl.Validate("Nº orden producción", Orden."No.");
        RegistroControl.Validate("Nº producto", Orden."Source No.");
        RegistroControl.Validate("Cantidad prevista", Orden.Quantity);
        RegistroControl.Validate("Fecha validación", Today);
        RegistroControl.Validate(Usuario, CopyStr(UserId(), 1, MaxStrLen(RegistroControl.Usuario)));
        RegistroControl.Validate("Validación correcta", EsValida);
        RegistroControl.Validate(Observaciones, Observaciones);
        RegistroControl.Insert(true);
    end;

    procedure ObtenerResumen(NoOrden: Code[20]): Text
    var
        RegistroControl: Record "Registro control producción";
        TotalControles: Integer;
        ControlesCorrectos: Integer;
    begin
        RegistroControl.SetRange("Nº orden producción", NoOrden);
        TotalControles := RegistroControl.Count();

        if TotalControles = 0 then
            exit(StrSubstNo('La orden %1 todavía no tiene controles registrados.', NoOrden));

        RegistroControl.SetRange("Validación correcta", true);
        ControlesCorrectos := RegistroControl.Count();

        exit(StrSubstNo(
            'Controles de la orden %1: %2 en total, %3 correctos y %4 con incidencias.',
            NoOrden,
            TotalControles,
            ControlesCorrectos,
            TotalControles - ControlesCorrectos));
    end;

    local procedure AgregarObservacion(var Observaciones: Text[500]; NuevaObservacion: Text[100])
    begin
        if Observaciones = '' then
            Observaciones := NuevaObservacion
        else
            Observaciones := CopyStr(
                StrSubstNo('%1; %2', Observaciones, NuevaObservacion),
                1,
                MaxStrLen(Observaciones));
    end;
}
