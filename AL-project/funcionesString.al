
codeunit 50202 "Funciones Cadenas Texto"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones de texto.
    procedure ProbarFuncionesTexto()
    var
        // Variables utilizadas en los diferentes ejemplos.
        MiTexto: Text[100];
        MiTextoNuevo: Text[100];
        Subcadena: Text[50];
        Posicion: Integer;
        Longitud: Integer;
        LongitudMaxima: Integer;
        ListaTextos: List of [Text];
        TextoNumero: Text;
    begin
        // --------------------------------------------------
        // 1. STRPOS E INDEXOF: Buscar la posición de un texto.
        // --------------------------------------------------

        MiTexto := 'HelloWorldOfManyManyCharacters';

        // Devuelve la posición de la primera aparición de la letra 'l'.
        Posicion := StrPos(MiTexto, 'l');
        Message('STRPOS: %1', Posicion);

        // Hace lo mismo utilizando la función IndexOf.
        // IndexOf devuelve posiciones comenzando desde cero.
        Posicion := MiTexto.IndexOf('l');
        Message('INDEXOF: %1', Posicion);


        // --------------------------------------------------
        // 2. COPYSTR Y SUBSTRING: Extraer una parte del texto.
        // --------------------------------------------------

        // Extrae 10 caracteres comenzando desde la posición 5.
        MiTextoNuevo := CopyStr(MiTexto, 5, 10);
        Message('COPYSTR: %1', MiTextoNuevo);

        // Extrae una parte del texto utilizando Substring.
        // Substring utiliza índices que comienzan desde cero.
        Subcadena := MiTexto.Substring(4, 10);
        Message('SUBSTRING: %1', Subcadena);


        // --------------------------------------------------
        // 3. SELECTSTR Y SPLIT: Separar cadenas de texto.
        // --------------------------------------------------

        MiTexto := 'This,is a comma,separated,string';

        // Obtiene el segundo elemento separado por comas.
        Subcadena := SelectStr(2, MiTexto);
        Message('SELECTSTR: %1', Subcadena);

        // Divide el texto utilizando las comas como separadores.
        // Get(2) obtiene el segundo elemento de la lista.
        ListaTextos := MiTexto.Split(',');
        ListaTextos.Get(2, Subcadena);
        Message('SPLIT: %1', Subcadena);

        // Divide el texto utilizando comas y espacios.
        ListaTextos := MiTexto.Split(',', ' ');
        ListaTextos.Get(2, Subcadena);
        Message('SPLIT CON VARIOS SEPARADORES: %1', Subcadena);


        // --------------------------------------------------
        // 4. INSSTR: Insertar texto en una posición concreta.
        // --------------------------------------------------

        MiTexto := 'Press ENTER to continue.';

        // Inserta el texto 'or ESC ' en la posición 13.
        MiTextoNuevo := InsStr(MiTexto, 'or ESC ', 13);
        Message('INSSTR: %1', MiTextoNuevo);


        // --------------------------------------------------
        // 5. STRLEN Y MAXSTRLEN: Obtener longitudes del texto.
        // --------------------------------------------------

        MiTexto := 'HelloWorld';

        // Devuelve el número de caracteres que contiene el texto.
        Longitud := StrLen(MiTexto);

        // Devuelve la capacidad máxima de la variable.
        LongitudMaxima := MaxStrLen(MiTexto);

        Message('STRLEN: %1', Longitud);
        Message('MAXSTRLEN: %1', LongitudMaxima);

        // Copia un máximo de caracteres según la capacidad de destino.
        MiTextoNuevo := CopyStr(MiTexto, 5, MaxStrLen(MiTextoNuevo));
        Message('COPYSTR CON MAXSTRLEN: %1', MiTextoNuevo);


        // --------------------------------------------------
        // 6. LOWERCASE, UPPERCASE, TOLOWER Y TOUPPER.
        // --------------------------------------------------

        MiTexto := 'HelloWorld';

        // Convierte todos los caracteres a mayúsculas.
        Message('UPPERCASE: %1', UpperCase(MiTexto));

        // Convierte todos los caracteres a minúsculas.
        Message('LOWERCASE: %1', LowerCase(MiTexto));

        // Convierte el texto a mayúsculas utilizando ToUpper.
        Message('TOUPPER: %1', MiTexto.ToUpper());

        // Convierte el texto a minúsculas utilizando ToLower.
        Message('TOLOWER: %1', MiTexto.ToLower());


        // --------------------------------------------------
        // 7. INCSTR: Incrementar un número dentro de un texto.
        // --------------------------------------------------

        TextoNumero := 'Account no. 99 does not balance.';

        // Incrementa en uno el último número encontrado.
        MiTextoNuevo := IncStr(TextoNumero);
        Message('INCSTR: %1', MiTextoNuevo);


        // --------------------------------------------------
        // 8. OTRAS FUNCIONES DE LA CLASE STRING DE .NET.
        // --------------------------------------------------

        MiTexto := 'Hello World';

        // Comprueba si el texto contiene una palabra.
        Message('CONTAINS: %1', MiTexto.Contains('World'));

        // Comprueba si el texto termina con una palabra.
        Message('ENDSWITH: %1', MiTexto.EndsWith('World'));

        // Busca la posición de un carácter.
        Message('INDEXOFANY: %1', MiTexto.IndexOfAny('aeiou'));

        // Busca la última aparición de un carácter.
        Message('LASTINDEXOF: %1', MiTexto.LastIndexOf('l'));

        // Añade ceros a la izquierda hasta alcanzar 15 caracteres.
        Message('PADLEFT: %1', MiTexto.PadLeft(15, '0'));

        // Añade guiones a la derecha hasta alcanzar 15 caracteres.
        Message('PADRIGHT: %1', MiTexto.PadRight(15, '-'));

        // Elimina los caracteres desde la posición indicada.
        Message('REMOVE: %1', MiTexto.Remove(5, 6));

        // Sustituye una palabra por otra.
        Message('REPLACE: %1', MiTexto.Replace('World', 'AL'));

        // Comprueba si el texto comienza por una palabra.
        Message('STARTSWITH: %1', MiTexto.StartsWith('Hello'));

        // Extrae una parte del texto desde el índice indicado.
        Message('SUBSTRING: %1', MiTexto.Substring(6, 5));

        // Elimina los espacios iniciales y finales.
        MiTexto := '   Hola Mundo   ';
        Message('TRIM: %1', MiTexto.Trim());

        // Elimina los espacios del final.
        Message('TRIMEND: %1', MiTexto.TrimEnd());

        // Elimina los espacios del principio.
        Message('TRIMSTART: %1', MiTexto.TrimStart());
    end;
}
