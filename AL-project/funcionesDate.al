
codeunit 50203 "Funciones Fechas"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones de fechas.
    procedure ProbarFuncionesFechas()
    var
        // Variables utilizadas en los diferentes ejemplos.
        MiFecha: Date;
        NuevaFecha: Date;
        ParteFecha: Integer;
        FechaActual: Date;
        HoraActual: Time;
        FechaTrabajo: Date;
    begin
        // --------------------------------------------------
        // 1. TODAY, TIME Y WORKDATE: Obtener fechas y horas.
        // --------------------------------------------------

        // Obtiene la fecha actual del sistema.
        FechaActual := Today();
        Message('FECHA ACTUAL: %1', FechaActual);

        // Obtiene la hora actual del sistema.
        HoraActual := Time();
        Message('HORA ACTUAL: %1', HoraActual);

        // Obtiene la fecha de trabajo configurada en Business Central.
        FechaTrabajo := WorkDate();
        Message('FECHA DE TRABAJO: %1', FechaTrabajo);


        // --------------------------------------------------
        // 2. DATE2DMY: Obtener día, mes y año de una fecha.
        // --------------------------------------------------

        // Asigna una fecha concreta para realizar las pruebas.
        MiFecha := DMY2Date(17, 4, 2020);

        // Obtiene el día del mes (1-31).
        ParteFecha := Date2DMY(MiFecha, 1);
        Message('DÍA DEL MES: %1', ParteFecha);

        // Obtiene el número del mes (1-12).
        ParteFecha := Date2DMY(MiFecha, 2);
        Message('MES: %1', ParteFecha);

        // Obtiene el año completo.
        ParteFecha := Date2DMY(MiFecha, 3);
        Message('AÑO: %1', ParteFecha);


        // --------------------------------------------------
        // 3. DATE2DWY: Obtener día de la semana, semana y año.
        // --------------------------------------------------

        // Obtiene el día de la semana (lunes = 1, domingo = 7).
        ParteFecha := Date2DWY(MiFecha, 1);
        Message('DÍA DE LA SEMANA: %1', ParteFecha);

        // Obtiene el número de la semana del año (1-53).
        ParteFecha := Date2DWY(MiFecha, 2);
        Message('NÚMERO DE SEMANA: %1', ParteFecha);

        // Obtiene el año de la fecha.
        ParteFecha := Date2DWY(MiFecha, 3);
        Message('AÑO: %1', ParteFecha);


        // --------------------------------------------------
        // 4. CALCDATE: Calcular nuevas fechas.
        // --------------------------------------------------

        // Añade una semana a la fecha indicada.
        NuevaFecha := CalcDate('1W', MiFecha);
        Message('AÑADIR UNA SEMANA: %1', NuevaFecha);

        // Añade 10 días a la fecha indicada.
        NuevaFecha := CalcDate('10D', MiFecha);
        Message('AÑADIR 10 DÍAS: %1', NuevaFecha);

        // Añade un mes a la fecha indicada.
        NuevaFecha := CalcDate('1M', MiFecha);
        Message('AÑADIR UN MES: %1', NuevaFecha);

        // Añade un trimestre a la fecha indicada.
        NuevaFecha := CalcDate('1Q', MiFecha);
        Message('AÑADIR UN TRIMESTRE: %1', NuevaFecha);

        // Añade un año a la fecha indicada.
        NuevaFecha := CalcDate('1Y', MiFecha);
        Message('AÑADIR UN AÑO: %1', NuevaFecha);

        // Resta una semana a la fecha indicada.
        NuevaFecha := CalcDate('-1W', MiFecha);
        Message('RESTAR UNA SEMANA: %1', NuevaFecha);

        // Resta un mes a la fecha indicada.
        NuevaFecha := CalcDate('-1M', MiFecha);
        Message('RESTAR UN MES: %1', NuevaFecha);

        // Si no se indica una fecha, utiliza la fecha actual del sistema.
        NuevaFecha := CalcDate('1W');
        Message('UNA SEMANA DESDE HOY: %1', NuevaFecha);
    end;
}
