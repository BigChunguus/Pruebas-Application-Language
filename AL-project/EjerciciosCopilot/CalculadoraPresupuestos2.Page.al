
page 50402 "Calculadora pres Alba.C"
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
        // Variables de entrada del presupuesto.
        PrecioUnitario: Decimal;
        Cantidad: Decimal;
        Transporte: Decimal;
        Descuento: Decimal;
        IVA: Decimal;

        // Variable donde almacenamos el resultado.
        Resultado: Decimal;

        // Operaciones disponibles.
        Operacion: Option Subtotal,"Aplicar descuento","Calcular IVA","Precio final";

        // Texto que representa el botón de cálculo.
        TextoBotonCalcular: Label 'CALCULAR';

    // Calcula el subtotal: precio por cantidad más transporte.
    local procedure CalcularSubtotal(): Decimal
    begin
        exit(PrecioUnitario * Cantidad + Transporte);
    end;

    // Comprueba que los datos generales sean correctos.
    local procedure ValidarDatos()
    begin
        // El precio unitario no puede ser negativo.
        if PrecioUnitario < 0 then
            Error('El precio unitario no puede ser negativo.');

        // La cantidad debe ser superior a cero.
        if Cantidad <= 0 then
            Error('La cantidad debe ser mayor que cero.');

        // Los gastos de transporte no pueden ser negativos.
        if Transporte < 0 then
            Error('Los gastos de transporte no pueden ser negativos.');
    end;

    // Comprueba que el descuento esté entre 0 y 100.
    local procedure ValidarDescuento()
    begin
        if (Descuento < 0) or (Descuento > 100) then
            Error('El descuento debe estar comprendido entre 0 y 100.');
    end;

    // Comprueba que el IVA esté entre 0 y 100.
    local procedure ValidarIVA()
    begin
        if (IVA < 0) or (IVA > 100) then
            Error('El IVA debe estar comprendido entre 0 y 100.');
    end;

    // Ejecuta la operación seleccionada.
    local procedure CalcularOperacion()
    var
        Subtotal: Decimal;
        ImporteDescuento: Decimal;
        ImporteIVA: Decimal;
    begin
        // Primero validamos los datos generales.
        ValidarDatos();

        // Calculamos el subtotal.
        Subtotal := CalcularSubtotal();

        // Reiniciamos el resultado.
        Resultado := 0;

        case Operacion of

            // Devuelve el subtotal sin aplicar descuentos ni IVA.
            Operacion::Subtotal:
                Resultado := Subtotal;

            // Aplica el descuento sobre el subtotal.
            Operacion::"Aplicar descuento":
                begin
                    ValidarDescuento();

                    ImporteDescuento := Subtotal * Descuento / 100;

                    Resultado := Subtotal - ImporteDescuento;
                end;

            // Añade el IVA al subtotal.
            Operacion::"Calcular IVA":
                begin
                    ValidarIVA();

                    ImporteIVA := Subtotal * IVA / 100;

                    Resultado := Subtotal + ImporteIVA;
                end;

            // Aplica primero el descuento y después el IVA.
            Operacion::"Precio final":
                begin
                    ValidarDescuento();
                    ValidarIVA();

                    // Calculamos cuánto dinero se descuenta.
                    ImporteDescuento := Subtotal * Descuento / 100;

                    // Restamos el descuento al subtotal.
                    Resultado := Subtotal - ImporteDescuento;

                    // Calculamos el IVA sobre el importe descontado.
                    ImporteIVA := Resultado * IVA / 100;

                    // Sumamos el IVA para obtener el precio final.
                    Resultado := Resultado + ImporteIVA;
                end;
        end;

        // Actualizamos la página para mostrar el resultado.
        CurrPage.Update(false);

        // Informamos al usuario de la operación realizada.
        Message(
            'Operación realizada: %1\Importe resultante: %2',
            Format(Operacion),
            Resultado);
    end;
}
