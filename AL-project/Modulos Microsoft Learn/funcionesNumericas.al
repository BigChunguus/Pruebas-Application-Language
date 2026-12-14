
codeunit 50204 "Funciones Numericas"
{
    // Procedimiento principal que ejecuta los ejemplos de funciones numéricas.
    procedure ProbarFuncionesNumericas()
    var
        // Variables utilizadas en los diferentes ejemplos.
        MiNumero: Decimal;
        NuevoNumero: Decimal;
        Precision: Decimal;
        Potencia: Decimal;
        Resultado: Decimal;
        NumeroAleatorio: Integer;
        Contador: Integer;
    begin
        // --------------------------------------------------
        // 1. ROUND: Redondear números.
        // --------------------------------------------------

        MiNumero := 1234.56789;

        // Redondea al entero más cercano.
        NuevoNumero := Round(MiNumero);
        Message('ROUND SIN PRECISIÓN: %1', NuevoNumero);

        // Redondea a tres decimales.
        NuevoNumero := Round(MiNumero, 0.001);
        Message('ROUND A TRES DECIMALES: %1', NuevoNumero);

        // Redondea hacia arriba a tres decimales.
        NuevoNumero := Round(MiNumero, 0.001, '>');
        Message('ROUND HACIA ARRIBA: %1', NuevoNumero);

        // Redondea hacia abajo a tres decimales.
        NuevoNumero := Round(MiNumero, 0.001, '<');
        Message('ROUND HACIA ABAJO: %1', NuevoNumero);


        // --------------------------------------------------
        // 2. ABS: Obtener el valor absoluto de un número.
        // --------------------------------------------------

        MiNumero := -10.235;

        // Convierte un número negativo en positivo.
        NuevoNumero := Abs(MiNumero);
        Message('VALOR ABSOLUTO: %1', NuevoNumero);


        // --------------------------------------------------
        // 3. POWER: Elevar un número a una potencia.
        // --------------------------------------------------

        MiNumero := 64;
        Potencia := 0.5;

        // Eleva 64 a la potencia de 0.5 (raíz cuadrada).
        Resultado := Power(MiNumero, Potencia);
        Message('POWER: %1 ^ %2 = %3', MiNumero, Potencia, Resultado);

        // Eleva 2 al cuadrado.
        MiNumero := 2;
        Potencia := 2;

        Resultado := Power(MiNumero, Potencia);
        Message('DOS AL CUADRADO: %1', Resultado);


        // --------------------------------------------------
        // 4. RANDOMIZE: Inicializar la generación aleatoria.
        // --------------------------------------------------

        // Establece una semilla para generar números aleatorios.
        // Utilizamos un valor fijo para este ejemplo.
        Randomize(12345);


        // --------------------------------------------------
        // 5. RANDOM: Generar números aleatorios.
        // --------------------------------------------------

        // Genera un número aleatorio entre 1 y 100.
        NumeroAleatorio := Random(100);
        Message('NÚMERO ALEATORIO: %1', NumeroAleatorio);

        // Genera cinco números aleatorios entre 1 y 10.
        // Randomize inicializa el generador antes del bucle.
        Randomize();

        for Contador := 1 to 5 do begin
            NumeroAleatorio := Random(10);
            Message('NÚMERO ALEATORIO %1: %2', Contador, NumeroAleatorio);
        end;

        // Si el valor máximo es 0, Random siempre devuelve 1.
        NumeroAleatorio := Random(0);
        Message('RANDOM CON VALOR 0: %1', NumeroAleatorio);

        // Un valor máximo negativo se interpreta como positivo.
        NumeroAleatorio := Random(-10);
        Message('RANDOM CON VALOR NEGATIVO: %1', NumeroAleatorio);
    end;
}
