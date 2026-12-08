
codeunit 50207 "Funciones Sistema"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones del sistema.
    procedure ProbarFuncionesSistema()
    var
        // Variables utilizadas en los diferentes ejemplos.
        MiUsuario: Text;
        MiEmpresa: Text;
        FechaActual: Date;
        HoraActual: Time;
        FechaTrabajo: Date;
        NuevaFechaTrabajo: Date;
    begin
        // --------------------------------------------------
        // 1. USERID: Obtener el usuario que ejecuta el código.
        // --------------------------------------------------

        // Devuelve el identificador del usuario actual.
        MiUsuario := UserId();
        Message('USUARIO ACTUAL: %1', MiUsuario);


        // --------------------------------------------------
        // 2. COMPANYNAME: Obtener el nombre de la empresa.
        // --------------------------------------------------

        // Devuelve el nombre de la empresa en la que estamos trabajando.
        MiEmpresa := CompanyName();
        Message('EMPRESA ACTUAL: %1', MiEmpresa);


        // --------------------------------------------------
        // 3. TODAY: Obtener la fecha actual del sistema.
        // --------------------------------------------------

        // Devuelve la fecha actual del sistema operativo.
        FechaActual := Today();
        Message('FECHA ACTUAL: %1', FechaActual);


        // --------------------------------------------------
        // 4. TIME: Obtener la hora actual del sistema.
        // --------------------------------------------------

        // Devuelve la hora actual del sistema operativo.
        HoraActual := Time();
        Message('HORA ACTUAL: %1', HoraActual);


        // --------------------------------------------------
        // 5. WORKDATE: Obtener la fecha de trabajo.
        // --------------------------------------------------

        // Obtiene la fecha de trabajo configurada en la sesión.
        FechaTrabajo := WorkDate();
        Message('FECHA DE TRABAJO ACTUAL: %1', FechaTrabajo);


        // --------------------------------------------------
        // 6. WORKDATE: Modificar la fecha de trabajo.
        // --------------------------------------------------

        // Asigna una nueva fecha de trabajo para la sesión actual.
        NuevaFechaTrabajo := DMY2Date(15, 12, 2026);
        WorkDate(NuevaFechaTrabajo);

        // Comprueba que la fecha de trabajo se ha actualizado.
        FechaTrabajo := WorkDate();
        Message('NUEVA FECHA DE TRABAJO: %1', FechaTrabajo);

        // Restaura la fecha de trabajo original.
        WorkDate(FechaTrabajo);
    end;
}
