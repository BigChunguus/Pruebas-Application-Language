
codeunit 50413 "Gestión formación empleados"
{
    // Se calcula y guarda el presupuesto de formación del empleado.
    procedure CalcularPresupuesto(var Empleado: Record Employee)
    var
        PresupuestoBase: Decimal;
        PresupuestoTotal: Decimal;
    begin
        ValidarEmpleado(Empleado);

        // Se determina el presupuesto base según el nivel.
        case Empleado."Nivel formación" of
            Empleado."Nivel formación"::Basico:
                PresupuestoBase := 150;

            Empleado."Nivel formación"::Intermedio:
                PresupuestoBase := 300;

            Empleado."Nivel formación"::Avanzado:
                PresupuestoBase := 500;
        end;

        // Se aplica la fórmula del presupuesto.
        PresupuestoTotal := PresupuestoBase;
        PresupuestoTotal += Empleado."Puntuación evaluación" * 20;
        PresupuestoTotal += Empleado."Horas formación" * 5;

        // Bonificación por una puntuación de 8 o superior.
        if Empleado."Puntuación evaluación" >= 8 then
            PresupuestoTotal += 100;

        // Se guarda el resultado en el empleado.
        Empleado.Validate("Presupuesto formación", PresupuestoTotal);
        Empleado.Modify(true);
    end;

    // Se comprueba que los datos del empleado sean válidos.
    procedure ValidarEmpleado(Empleado: Record Employee)
    begin

        if Empleado."Horas formación" < 0 then
            Error('Las horas de formación no pueden ser negativas.');

        if Empleado."Presupuesto formación" < 0 then
            Error('El presupuesto de formación no puede ser negativo.');

        if (Empleado."Puntuación evaluación" < 0) or
           (Empleado."Puntuación evaluación" > 10) then
            Error('La puntuación debe estar comprendida entre 0 y 10.');

        if Empleado."Fecha última evaluación" > Today then
            Error('La fecha de evaluación no puede ser futura.');
    end;


    // Se construye un resumen con los datos de formación del empleado.
    procedure ObtenerResumen(Empleado: Record Employee): Text
    var
        NombreCompleto: Text;
        Resumen: Text;
    begin
        NombreCompleto := Empleado."First Name" + ' ' + Empleado."Last Name";

        Resumen := StrSubstNo(
            'RESUMEN DE FORMACIÓN\ \Empleado: %1\Número: %2\Nivel: %3\Horas de formación: %4\Puntuación: %5\Última evaluación: %6\Presupuesto: %7 €',
            NombreCompleto,
            Empleado."No.",
            Format(Empleado."Nivel formación"),
            Format(Empleado."Horas formación"),
            Format(Empleado."Puntuación evaluación"),
            Format(Empleado."Fecha última evaluación"),
            Format(Empleado."Presupuesto formación")
        );

        exit(Resumen);
    end;
}

// ErrorField, TestField, TextConstant
