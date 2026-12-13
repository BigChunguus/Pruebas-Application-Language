page 50401 "Calculadora presupuestos Alba"
{
    PageType = Card;
    Caption = 'Calculadora presupuestos Alba';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(Datos)
            {
                Caption = 'Datos del presupuesto';

                field(PrecioUnitario; PrecioUnitario)
                {
                    ApplicationArea = All;
                    Caption = 'Precio unitario';
                    ToolTip = 'Introduce el precio de una unidad.';
                }

                field(Cantidad; Cantidad)
                {
                    ApplicationArea = All;
                    Caption = 'Cantidad';
                    ToolTip = 'Introduce el número de unidades.';
                }

                field(Transporte; Transporte)
                {
                    ApplicationArea = All;
                    Caption = 'Gastos de transporte';
                    ToolTip = 'Introduce los gastos de transporte de la línea.';
                }

                field(Descuento; Descuento)
                {
                    ApplicationArea = All;
                    Caption = 'Descuento (%)';
                    ToolTip = 'Introduce el porcentaje de descuento.';
                }

                field(IVA; IVA)
                {
                    ApplicationArea = All;
                    Caption = 'IVA (%)';
                    ToolTip = 'Introduce el porcentaje de IVA.';
                }

                field(Operacion; Operacion)
                {
                    ApplicationArea = All;
                    Caption = 'Operación';
                    ToolTip = 'Selecciona el cálculo que quieres realizar.';
                }

                field(BotonCalcular; TextoBotonCalcular)
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    Editable = false;
                    DrillDown = true;
                    Style = Strong;
                    ToolTip = 'Pulsa para calcular el resultado.';

                    trigger OnDrillDown()
                    begin
                        CalcularOperacion();
                    end;
                }
            }

            group(ResultadoPresupuesto)
            {
                Caption = 'Resultado';

                field(Resultado; Resultado)
                {
                    ApplicationArea = All;
                    Caption = 'Importe';
                    Editable = false;
                    Style = Strong;
                }
            }
        }
    }

    var
        PrecioUnitario: Decimal;
        Cantidad: Decimal;
        Transporte: Decimal;
        Descuento: Decimal;
        IVA: Decimal;
        Resultado: Decimal;
        Operacion: Option Subtotal,"Aplicar descuento","Calcular IVA","Precio final";
        TextoBotonCalcular: Label 'CALCULAR';

    local procedure CalcularSubtotal(): Decimal
    begin
        exit(PrecioUnitario * Cantidad + Transporte);
    end;

    local procedure ValidarDatos()
    begin
        // TODO: valida los datos generales de entrada.
        // - El precio no puede ser negativo.
        // - La cantidad debe ser mayor que cero.
        // - El transporte no puede ser negativo.
    end;

    local procedure CalcularOperacion()
    var
        Subtotal: Decimal;
    begin
        ValidarDatos();
        Subtotal := CalcularSubtotal();
        Resultado := 0;

        case Operacion of
            Operacion::Subtotal:
                Resultado := Subtotal;

            Operacion::"Aplicar descuento":
                // TODO: valida el descuento y aplica el porcentaje sobre el subtotal.
                begin
                    Resultado := Subtotal;
                end;

            Operacion::"Calcular IVA":
                // TODO: valida el IVA y aplica el porcentaje sobre el subtotal.
                begin
                    Resultado := Subtotal;
                end;

            Operacion::"Precio final":
                // TODO: aplica primero el descuento y después el IVA.
                begin
                    Resultado := Subtotal;
                end;
        end;

        // TODO: sustituye el texto por un mensaje que informe de la operación y el importe.
        CurrPage.Update(false);
    end;
}
