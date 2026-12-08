
codeunit 50205 "Funciones Arrays"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones de arrays.
    procedure ProbarFuncionesArrays()
    var
        // Arrays utilizados en los diferentes ejemplos.
        MiArray: array[10] of Integer;
        ArrayOrigen: array[10] of Integer;
        ArrayDestino: array[5] of Integer;
        ArrayTexto: array[4] of Text[30];

        // Variables auxiliares.
        Longitud: Integer;
        Dimension: Integer;
        Cantidad: Integer;
        Contador: Integer;
    begin
        // --------------------------------------------------
        // 1. ARRAYLEN: Obtener la longitud de un array.
        // --------------------------------------------------

        // Obtiene el número total de elementos declarados.
        Longitud := ArrayLen(MiArray);
        Message('LONGITUD DEL ARRAY: %1', Longitud);

        // Asigna valores a algunos elementos del array.
        MiArray[1] := 10;
        MiArray[2] := 20;
        MiArray[3] := 30;

        // La longitud sigue siendo 10 aunque solo haya 3 elementos asignados.
        Longitud := ArrayLen(MiArray);
        Message('LONGITUD DESPUÉS DE ASIGNAR VALORES: %1', Longitud);


        // --------------------------------------------------
        // 2. COMPRESSARRAY: Eliminar espacios vacíos de un array.
        // --------------------------------------------------

        // Introduce varios nombres dejando posiciones vacías.
        ArrayTexto[1] := 'Paris';
        ArrayTexto[2] := 'Rome';
        ArrayTexto[3] := '';
        ArrayTexto[4] := 'New York City';

        // Mueve los elementos no vacíos al principio del array.
        // Devuelve el número de elementos no vacíos.
        Cantidad := CompressArray(ArrayTexto);

        Message('ELEMENTOS NO VACÍOS: %1', Cantidad);

        // Muestra el contenido del array después de comprimirlo.
        for Contador := 1 to ArrayLen(ArrayTexto) do begin
            Message('ARRAY TEXTO [%1]: %2', Contador, ArrayTexto[Contador]);
        end;


        // --------------------------------------------------
        // 3. COPYARRAY: Copiar elementos de un array a otro.
        // --------------------------------------------------

        // Rellena el array de origen con números del 1 al 10.
        for Contador := 1 to ArrayLen(ArrayOrigen) do begin
            ArrayOrigen[Contador] := Contador;
        end;

        // Copia los últimos cinco elementos del array de origen.
        // Empieza en la posición 6 y copia 5 elementos.
        CopyArray(ArrayDestino, ArrayOrigen, 6, 5);

        // Muestra los elementos copiados en el array de destino.
        for Contador := 1 to ArrayLen(ArrayDestino) do begin
            Message('ARRAY DESTINO [%1]: %2', Contador, ArrayDestino[Contador]);
        end;
    end;
}
