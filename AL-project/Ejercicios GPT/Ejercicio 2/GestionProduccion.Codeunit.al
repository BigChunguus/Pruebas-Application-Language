codeunit 50504 "Gestión producción"
{
    procedure ValidarOrden(
        NoOrden: Code[20];
        NoProducto: Code[20];
        Cantidad: Decimal;
        FechaInicio: Date;
        FechaFin: Date): Boolean
    var
        Producto: Record Item;
        RegistroControl: Record "Registro control producción";
        EsValida: Boolean;
        Observaciones: Text[250];
    begin
        EsValida := true;

        if Cantidad <= 0 then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'La cantidad debe ser superior a cero.');
        end;

        if (FechaInicio <> 0D) and (FechaFin <> 0D) and (FechaFin < FechaInicio) then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'La fecha de fin no puede ser anterior a la fecha de inicio.');
        end;

        if not Producto.Get(NoProducto) then begin
            EsValida := false;
            AgregarObservacion(Observaciones, 'No existe el producto indicado.');
        end else
            if not Producto."Producto fabricado" then begin
                EsValida := false;
                AgregarObservacion(Observaciones, 'El producto no está marcado como fabricado internamente.');
            end;

        if EsValida then
            Observaciones := 'Validación básica correcta.';

        RegistroControl.Init();
        RegistroControl.Validate("Nº orden producción", NoOrden);
        RegistroControl.Validate("Nº producto", NoProducto);
        RegistroControl.Validate("Cantidad prevista", Cantidad);
        RegistroControl.Validate("Fecha validación", Today);
        RegistroControl.Validate(Usuario, CopyStr(UserId(), 1, MaxStrLen(RegistroControl.Usuario)));
        RegistroControl.Validate("Validación correcta", EsValida);
        RegistroControl.Validate("Observaciones", Observaciones);
        RegistroControl.Insert(true);

        exit(EsValida);
    end;

    procedure ObtenerResumen(NoProducto: Code[20]): Text
    var
        RegistroControl: Record "Registro control producción";
    begin
        RegistroControl.SetRange("Nº producto", NoProducto);
        exit(StrSubstNo(
            'Controles registrados para el producto %1: %2.',
            NoProducto,
            RegistroControl.Count()));
    end;

    local procedure AgregarObservacion(var Observaciones: Text[250]; NuevaObservacion: Text[100])
    begin
        if Observaciones = '' then
            Observaciones := NuevaObservacion
        else
            Observaciones := StrSubstNo('%1; %2', Observaciones, NuevaObservacion);
    end;
}
