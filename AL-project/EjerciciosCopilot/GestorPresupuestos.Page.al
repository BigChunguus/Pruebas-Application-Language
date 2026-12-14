page 50405 "Gestor presupuestos Alba"
{
    PageType = Card;
    Caption = 'Gestor avanzado de presupuestos Alba';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(DatosCliente)
            {
                Caption = 'Datos del cliente';

                field(NombreCliente; NombreCliente)
                {
                    ApplicationArea = All;
                    Caption = 'Cliente';
                }

                field(TipoCliente; TipoCliente)
                {
                    ApplicationArea = All;
                    Caption = 'Tipo de cliente';
                }
            }

            group(DatosPresupuesto)
            {
                Caption = 'Datos del presupuesto';

                field(PrecioUnitario; PrecioUnitario)
                {
                    ApplicationArea = All;
                    Caption = 'Precio unitario';
                }

                field(Cantidad; Cantidad)
                {
                    ApplicationArea = All;
                    Caption = 'Cantidad';
                }

                field(Transporte; Transporte)
                {
                    ApplicationArea = All;
                    Caption = 'Gastos de transporte';
                }

                field(DescuentoComercial; DescuentoComercial)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento comercial (%)';
                }

                field(IVA; IVA)
                {
                    ApplicationArea = All;
                    Caption = 'IVA (%)';
                }

                field(FechaPresupuesto; FechaPresupuesto)
                {
                    ApplicationArea = All;
                    Caption = 'Fecha del presupuesto';
                }

                field(DiasValidez; DiasValidez)
                {
                    ApplicationArea = All;
                    Caption = 'Días de validez';
                }

                field(Operacion; Operacion)
                {
                    ApplicationArea = All;
                    Caption = 'Operación';
                }

                field(BotonCalcular; TextoBotonCalcular)
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    Editable = false;
                    DrillDown = true;
                    Style = Strong;

                    trigger OnDrillDown()
                    begin
                        EjecutarOperacion();
                    end;
                }
            }

            group(ResultadoPresupuesto)
            {
                Caption = 'Resultado';

                field(Subtotal; Subtotal)
                {
                    ApplicationArea = All;
                    Caption = 'Subtotal';
                    Editable = false;
                }

                field(DescuentoComercialImporte; DescuentoComercialImporte)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento comercial';
                    Editable = false;
                }

                field(DescuentoVolumenPorcentaje; DescuentoVolumenPorcentaje)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento volumen (%)';
                    Editable = false;
                }

                field(DescuentoVolumenImporte; DescuentoVolumenImporte)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento por volumen';
                    Editable = false;
                }

                field(DescuentoClientePorcentaje; DescuentoClientePorcentaje)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento cliente (%)';
                    Editable = false;
                }

                field(DescuentoClienteImporte; DescuentoClienteImporte)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento por cliente';
                    Editable = false;
                }

                field(BaseImponible; BaseImponible)
                {
                    ApplicationArea = All;
                    Caption = 'Base imponible';
                    Editable = false;
                    Style = Strong;
                }

                field(ImporteIVA; ImporteIVA)
                {
                    ApplicationArea = All;
                    Caption = 'IVA';
                    Editable = false;
                }

                field(Total; Total)
                {
                    ApplicationArea = All;
                    Caption = 'Total';
                    Editable = false;
                    Style = Strong;
                }

                field(FechaVencimiento; FechaVencimiento)
                {
                    ApplicationArea = All;
                    Caption = 'Fecha de vencimiento';
                    Editable = false;
                }

                field(Clasificacion; Clasificacion)
                {
                    ApplicationArea = All;
                    Caption = 'Clasificación';
                    Editable = false;
                }
            }
        }
    }

    var
        NombreCliente: Text[100];
        TipoCliente: Option Particular,Profesional,VIP;
        PrecioUnitario: Decimal;
        Cantidad: Decimal;
        Transporte: Decimal;
        DescuentoComercial: Decimal;
        IVA: Decimal;
        FechaPresupuesto: Date;
        DiasValidez: Integer;
        Operacion: Option "Calcular linea","Calcular presupuesto completo","Calcular vencimiento";

        Subtotal: Decimal;
        DescuentoComercialImporte: Decimal;
        DescuentoVolumenPorcentaje: Decimal;
        DescuentoVolumenImporte: Decimal;
        DescuentoClientePorcentaje: Decimal;
        DescuentoClienteImporte: Decimal;
        BaseImponible: Decimal;
        ImporteIVA: Decimal;
        Total: Decimal;
        FechaVencimiento: Date;
        Clasificacion: Option "","Cliente pequeño","Cliente mediano","Cliente grande";
        TextoBotonCalcular: Label 'CALCULAR';

    local procedure ValidarDatosGenerales()
    begin
        // TODO: validar nombre, precio, cantidad y transporte.
    end;

    local procedure ValidarDatosDeImportes()
    begin
        // TODO: validar descuento comercial e IVA.
    end;

    local procedure ValidarDatosDeValidez()
    begin
        // TODO: validar fecha y días de validez.
    end;

    local procedure CalcularSubtotal(): Decimal
    begin
        // TODO: calcular precio unitario por cantidad.
        exit(0);
    end;

    local procedure ObtenerDescuentoVolumen(): Decimal
    begin
        // TODO: devolver el porcentaje según la cantidad.
        exit(0);
    end;

    local procedure ObtenerDescuentoCliente(): Decimal
    begin
        // TODO: devolver el porcentaje según TipoCliente.
        exit(0);
    end;

    local procedure CalcularDescuento(Base: Decimal; Porcentaje: Decimal): Decimal
    begin
        // TODO: aplicar el porcentaje sobre Base.
        exit(0);
    end;

    local procedure CalcularPresupuestoCompleto()
    begin
        // TODO: ejecutar todos los cálculos económicos y la fecha de vencimiento.
    end;

    local procedure CalcularVencimiento(): Date
    begin
        // TODO: sumar los días de validez a la fecha del presupuesto.
        exit(0D);
    end;

    local procedure ClasificarCliente()
    begin
        // TODO: clasificar el presupuesto según Total.
    end;

    local procedure EjecutarOperacion()
    begin
        // TODO: seleccionar la operación y mostrar el mensaje final.
    end;
}
