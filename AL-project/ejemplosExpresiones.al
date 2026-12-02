codeunit 50211 "Ejemplos Expresiones"
{
    trigger OnRun()
    var
        // Variables booleanas
        ClienteExiste: Boolean;
        MiBooleano: Boolean;
        BooleanoA: Boolean;
        BooleanoB: Boolean;

        // Variables de cadenas
        Nombre: Text[50];
        Apellido: Text[50];
        NombreCompleto: Text[100];

        // Variables aritméticas
        MiExpresion: Integer;
        Suma: Integer;
        Resta: Integer;
        Multiplicacion: Integer;
        Division: Decimal;
        DivisionEntera: Integer;
        Modulo: Integer;
        EjemploPrioridad: Integer;
        EjemploParentesis: Integer;

        // Variables relacionales
        NumeroA: Integer;
        NumeroB: Integer;
        EsIgual: Boolean;
        EsDistinto: Boolean;
        EsMayor: Boolean;
        EsMenor: Boolean;
        EsMayorOIgual: Boolean;
        EsMenorOIgual: Boolean;
        EstaEnConjunto: Boolean;

        // Variables lógicas
        ResultadoNOT: Boolean;
        ResultadoAND: Boolean;
        ResultadoOR: Boolean;
        ResultadoXOR: Boolean;

        // Otras variables
        NumeroNegativo: Integer;
        NumeroPositivo: Integer;
    begin
        // =========================================
        // 1. OPERADORES UNARIOS
        // =========================================

        ClienteExiste := true;

        // Operador NOT
        MiBooleano := NOT ClienteExiste;

        // Operador unario +
        NumeroPositivo := +10;

        // Operador unario -
        NumeroNegativo := -10;

        // =========================================
        // 2. OPERADORES DE CADENA
        // =========================================

        Nombre := 'Juan';
        Apellido := 'Perez';

        // Concatenación de cadenas
        NombreCompleto := Nombre + ' ' + Apellido;

        Message('Nombre completo: %1', NombreCompleto);

        // =========================================
        // 3. OPERADORES ARITMÉTICOS
        // =========================================

        // Suma
        Suma := 5 + 2;

        // Resta
        Resta := 5 - 2;

        // Multiplicación
        Multiplicacion := 5 * 2;

        // División normal
        Division := 5 / 2;

        // División entera
        DivisionEntera := 5 DIV 2;

        // Módulo: devuelve el resto
        Modulo := 5 MOD 2;

        // Prioridad de operadores
        MiExpresion := 5 + 2 * 3;

        // Resultado: 11

        // Uso de paréntesis
        EjemploParentesis := (5 + 2) * 3;

        // Resultado: 21

        // Ejemplo completo de prioridad
        EjemploPrioridad := 5 + 3 * 6 - 2 DIV -2;

        // Resultado: 24

        Message(
            'Suma: %1\Resta: %2\Multiplicacion: %3\Division: %4\Division entera: %5\Modulo: %6',
            Suma,
            Resta,
            Multiplicacion,
            Division,
            DivisionEntera,
            Modulo
        );

        // =========================================
        // 4. OPERADORES RELACIONALES
        // =========================================

        NumeroA := 10;
        NumeroB := 5;

        // Igual a
        EsIgual := NumeroA = NumeroB;

        // Distinto de
        EsDistinto := NumeroA <> NumeroB;

        // Mayor que
        EsMayor := NumeroA > NumeroB;

        // Menor que
        EsMenor := NumeroA < NumeroB;

        // Mayor o igual que
        EsMayorOIgual := NumeroA >= NumeroB;

        // Menor o igual que
        EsMenorOIgual := NumeroA <= NumeroB;

        // =========================================
        // 5. OPERADOR IN (CONJUNTOS)
        // =========================================

        EstaEnConjunto := 5 IN [2, 4, 6, 8, 10];

        EstaEnConjunto := 5 IN [1 .. 9, 11 .. 19];

        EstaEnConjunto := 5 IN [2, 4 .. 6, 8, 10];

        // =========================================
        // 6. OPERADORES LÓGICOS
        // =========================================

        BooleanoA := true;
        BooleanoB := false;

        // NOT: invierte el valor
        ResultadoNOT := NOT BooleanoA;

        // AND: ambos deben ser TRUE
        ResultadoAND := BooleanoA AND BooleanoB;

        // OR: al menos uno debe ser TRUE
        ResultadoOR := BooleanoA OR BooleanoB;

        // XOR: solamente uno debe ser TRUE
        ResultadoXOR := BooleanoA XOR BooleanoB;

        // =========================================
        // 7. EXPRESIONES BOOLEANAS
        // =========================================

        // Expresión relacional
        MiBooleano := NumeroA > NumeroB;

        // Expresión lógica
        MiBooleano := (NumeroA > 5) AND (NumeroB < 10);

        // Combinación de operadores
        MiBooleano := (NumeroA = 10) OR (NumeroB = 20);

        // Expresión con NOT
        MiBooleano := NOT (NumeroA < NumeroB);

        // =========================================
        // 8. EJEMPLO FINAL COMBINANDO TODO
        // =========================================

        NumeroA := 17;
        NumeroB := 8;

        DivisionEntera := NumeroA DIV NumeroB;

        Modulo := NumeroA MOD NumeroB;

        Division := NumeroA / NumeroB;

        MiBooleano :=
            (NumeroA > NumeroB)
            AND (NumeroA MOD NumeroB <> 0)
            OR (NumeroB IN [2, 4, 6, 8]);

        Message(
            'Resultado final:\Numero A: %1\Numero B: %2\Division: %3\Division entera: %4\Modulo: %5\Resultado booleano: %6',
            NumeroA,
            NumeroB,
            Division,
            DivisionEntera,
            Modulo,
            MiBooleano
        );
    end;
}
