# Ejercicio: ampliar la calculadora comercial de Alba Interiorismo

## Contexto

Alba Interiorismo S.L. vende mobiliario y decoración a profesionales y particulares. Ya utiliza una pequeña aplicación en Business Central para calcular presupuestos, pero el equipo comercial necesita ampliar sus posibilidades.

La aplicación actual permite calcular el importe bruto de una línea a partir de:

- El precio unitario.
- La cantidad.
- Los gastos de transporte.
- Una operación comercial.

Ahora la empresa solicita una mejora que permita incluir descuentos e impuestos en los presupuestos.

## Material inicial

Abre el archivo `CalculadoraPresupuestos.Page.al` y completa los cambios indicados con `TODO`.

No crees una página nueva: modifica la aplicación existente.

## Requisitos

1. Amplía el campo `Operacion` para que pueda seleccionar:
   - `Subtotal`
   - `Aplicar descuento`
   - `Calcular IVA`
   - `Precio final`

2. El cálculo del subtotal debe devolver:

   `Precio unitario * Cantidad + Transporte`

3. Cuando se seleccione `Aplicar descuento`, valida que el descuento esté entre `0` y `100` y aplica el porcentaje sobre el subtotal.

   `Resultado = Subtotal - (Subtotal * Descuento / 100)`

4. Cuando se seleccione `Calcular IVA`, valida que el IVA esté entre `0` y `100` y calcula el importe con IVA a partir del subtotal.

   `Resultado = Subtotal + (Subtotal * IVA / 100)`

5. Cuando se seleccione `Precio final`, calcula el descuento y después el IVA.

6. Añade una validación general que impida:
   - Precios negativos.
   - Cantidades negativas o iguales a cero.
   - Transportes negativos.

7. Muestra al usuario un mensaje después de calcular que indique el resultado y la operación realizada.

## Ayuda

- Usa un bloque `case Operacion of`.
- Usa `Error()` para detener el cálculo cuando un dato no sea válido.
- Usa `CurrPage.Update(false)` para refrescar los controles.
- Puedes descomponer el código en procedimientos locales para hacerlo más claro.

## Casos de prueba

| Precio | Cantidad | Transporte | Descuento | IVA | Operación | Resultado esperado |
|---|---:|---:|---:|---:|---|---:|
| 100 | 2 | 10 | 10 | 21 | Subtotal | 210 |
| 100 | 2 | 10 | 10 | 21 | Aplicar descuento | 189 |
| 100 | 2 | 10 | 10 | 21 | Calcular IVA | 254,10 |
| 100 | 2 | 10 | 10 | 21 | Precio final | 228,69 |

## Ampliación opcional

Cuando termines, evita repetir cálculos creando procedimientos locales como:

- `ValidarDatos()`
- `CalcularSubtotal(): Decimal`
- `CalcularOperacion()`
