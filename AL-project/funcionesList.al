
codeunit 50206 "Funciones Listas"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones de listas.
    procedure ProbarFuncionesListas()
    var
        // Listas utilizadas en los diferentes ejemplos.
        MiListaEnteros: List of [Integer];
        MiListaTextos: List of [Text];
        NuevaListaTextos: List of [Text];

        // Variables auxiliares.
        MiNumero: Integer;
        MiTexto: Text;
        Posicion: Integer;
        Existe: Boolean;
        Contador: Integer;
    begin
        // --------------------------------------------------
        // 1. ADD: Añadir elementos al final de una lista.
        // --------------------------------------------------

        // Añade tres números a la lista.
        MiListaEnteros.Add(5);
        MiListaEnteros.Add(2);
        MiListaEnteros.Add(3);

        Message('ADD: Se han añadido 3 elementos.');


        // --------------------------------------------------
        // 2. CONTAINS: Comprobar si existe un elemento.
        // --------------------------------------------------

        // Comprueba si el número 5 está en la lista.
        Existe := MiListaEnteros.Contains(5);
        Message('CONTAINS: ¿Existe el número 5? %1', Existe);


        // --------------------------------------------------
        // 3. GET: Obtener un elemento por su posición.
        // --------------------------------------------------

        // Obtiene el tercer elemento de la lista.
        MiNumero := MiListaEnteros.Get(3);
        Message('GET: Elemento de la posición 3: %1', MiNumero);


        // --------------------------------------------------
        // 4. SET: Modificar un elemento de la lista.
        // --------------------------------------------------

        // Añade varios textos a la lista.
        MiListaTextos.Add('HELLO ');
        MiListaTextos.Add('DYNAMICS ');
        MiListaTextos.Add('BUSINESS ');
        MiListaTextos.Add('CENTRAL');

        // Sustituye el segundo elemento por otro texto.
        MiListaTextos.Set(2, 'DYNAMICS 365 ');

        MiTexto := MiListaTextos.Get(2);
        Message('SET: Segundo elemento: %1', MiTexto);


        // --------------------------------------------------
        // 5. INSERT: Insertar un elemento en una posición.
        // --------------------------------------------------

        // Inserta el texto '365' en la tercera posición.
        // Los elementos posteriores se desplazan.
        MiListaTextos.Insert(3, '365 ');

        MiTexto := MiListaTextos.Get(3);
        Message('INSERT: Tercer elemento: %1', MiTexto);


        // --------------------------------------------------
        // 6. REMOVE: Eliminar la primera aparición de un valor.
        // --------------------------------------------------

        // Elimina la primera aparición de 'HELLO '.
        if MiListaTextos.Remove('HELLO ') then
            Message('REMOVE: Elemento eliminado correctamente.');


        // --------------------------------------------------
        // 7. REMOVEAT: Eliminar un elemento por su posición.
        // --------------------------------------------------

        // Elimina el segundo elemento de la lista.
        if MiListaTextos.RemoveAt(2) then
            Message('REMOVEAT: Elemento de la posición 2 eliminado.');


        // --------------------------------------------------
        // 8. COUNT: Obtener el número de elementos.
        // --------------------------------------------------

        // Devuelve el número actual de elementos de la lista.
        Contador := MiListaTextos.Count();
        Message('COUNT: Número de elementos: %1', Contador);


        // --------------------------------------------------
        // 9. ADDRANGE: Añadir varios elementos a la vez.
        // --------------------------------------------------

        // Añade cuatro textos a la lista de una sola vez.
        NuevaListaTextos.AddRange(
            'HELLO ',
            'DYNAMICS 365 ',
            'BUSINESS ',
            'CENTRAL'
        );

        Message('ADDRANGE: Se han añadido 4 elementos.');


        // --------------------------------------------------
        // 10. GETRANGE: Obtener varios elementos de una lista.
        // --------------------------------------------------

        // Obtiene dos elementos empezando por la posición 2.
        MiListaTextos := NuevaListaTextos.GetRange(2, 2);

        // Muestra los elementos de la nueva lista.
        for Contador := 1 to MiListaTextos.Count() do begin
            Message('GETRANGE [%1]: %2', Contador, MiListaTextos.Get(Contador));
        end;


        // --------------------------------------------------
        // 11. REMOVERANGE: Eliminar varios elementos.
        // --------------------------------------------------

        // Elimina dos elementos empezando por la posición 2.
        if NuevaListaTextos.RemoveRange(2, 2) then
            Message('REMOVERANGE: Elementos eliminados correctamente.');


        // --------------------------------------------------
        // 12. INDEXOF: Buscar la primera posición de un elemento.
        // --------------------------------------------------

        // Prepara una lista con números repetidos.
        MiListaEnteros.Clear();
        MiListaEnteros.Add(5);
        MiListaEnteros.Add(2);
        MiListaEnteros.Add(1);
        MiListaEnteros.Add(5);

        // Devuelve la primera posición donde aparece el número 5.
        Posicion := MiListaEnteros.IndexOf(5);
        Message('INDEXOF: Primera aparición del 5: %1', Posicion);


        // --------------------------------------------------
        // 13. LASTINDEXOF: Buscar la última posición de un elemento.
        // --------------------------------------------------

        // Devuelve la última posición donde aparece el número 5.
        Posicion := MiListaEnteros.LastIndexOf(5);
        Message('LASTINDEXOF: Última aparición del 5: %1', Posicion);


        // --------------------------------------------------
        // 14. REVERSE: Invertir el orden de los elementos.
        // --------------------------------------------------

        // Invierte el orden de los elementos de la lista.
        MiListaTextos := NuevaListaTextos;
        MiListaTextos.Reverse();

        // Muestra los elementos después de invertirlos.
        for Contador := 1 to MiListaTextos.Count() do begin
            Message('REVERSE [%1]: %2', Contador, MiListaTextos.Get(Contador));
        end;
    end;
}
