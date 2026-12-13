# Ejercicio: gestor avanzado de presupuestos comerciales

## Contexto

Alba Interiorismo necesita una calculadora más completa para las propuestas
comerciales. La aplicación debe aplicar varios descuentos acumulables,
calcular impuestos y determinar la fecha de vencimiento del presupuesto.

Crea una página llamada `GestorPresupuestos` con el identificador `50405`.
No modifiques los ejercicios anteriores.

## Datos de entrada

- Nombre del cliente.
- Tipo de cliente: Particular, Profesional o VIP.
- Precio unitario.
- Cantidad.
- Gastos de transporte.
- Descuento comercial.
- Porcentaje de IVA.
- Fecha del presupuesto.
- Días de validez.
- Operación:
  - Calcular linea.
  - Calcular presupuesto completo.
  - Calcular vencimiento.

## Datos de salida

- Subtotal.
- Importe del descuento comercial.
- Importe del descuento por volumen.
- Importe del descuento por tipo de cliente.
- Descuento por volumen aplicado.
- Descuento por tipo de cliente aplicado.
- Base imponible.
- IVA.
- Total.
- Fecha de vencimiento.
- Clasificación del cliente.

## Reglas

### Subtotal

`Subtotal = Precio unitario * Cantidad`

Los gastos de transporte se añaden al final.

### Descuento por volumen

- Menos de 10 unidades: 0 %.
- Entre 10 y 49 unidades: 5 %.
- Entre 50 y 99 unidades: 10 %.
- 100 unidades o más: 15 %.

### Descuento por tipo de cliente

- Particular: 0 %.
- Profesional: 3 %.
- VIP: 7 %.

### Aplicación acumulable

Los descuentos se aplican uno detrás de otro sobre el importe anterior:

```text
Importe 1 = Subtotal - Subtotal * Descuento comercial / 100
Importe 2 = Importe 1 - Importe 1 * Descuento volumen / 100
Base     = Importe 2 - Importe 2 * Descuento cliente / 100
Base     = Base + Transporte
IVA      = Base * Porcentaje IVA / 100
Total    = Base + IVA
```

## Operaciones

### Calcular linea

Calcula subtotal, descuentos, base imponible, IVA y total.

No calcula la fecha de vencimiento.

### Calcular presupuesto completo

Realiza todos los cálculos de la operación anterior y calcula además:

`Fecha de vencimiento = Fecha del presupuesto + Días de validez`

Clasifica el presupuesto:

- Total inferior a 1000: Cliente pequeño.
- Total entre 1000 y 4999,99: Cliente mediano.
- Total igual o superior a 5000: Cliente grande.

### Calcular vencimiento

Solo valida:

- Nombre del cliente.
- Fecha del presupuesto.
- Días de validez.

No realiza cálculos económicos.

## Validaciones

- El nombre del cliente no puede estar vacío.
- El precio unitario no puede ser negativo.
- La cantidad debe ser mayor que cero.
- La cantidad debe ser un número entero.
- El transporte no puede ser negativo.
- El descuento comercial debe estar entre 0 y 100.
- El IVA debe estar entre 0 y 100.
- La fecha del presupuesto no puede estar vacía.
- Los días de validez deben estar entre 1 y 365.

Para las operaciones económicas aplica las validaciones generales y de
importes. Para calcular vencimiento aplica solamente las validaciones
generales y de validez.

## Procedimientos locales obligatorios

```text
ValidarDatosGenerales()
ValidarDatosDeImportes()
ValidarDatosDeValidez()
CalcularSubtotal(): Decimal
ObtenerDescuentoVolumen(): Decimal
ObtenerDescuentoCliente(): Decimal
CalcularDescuento(Base: Decimal; Porcentaje: Decimal): Decimal
CalcularPresupuestoCompleto()
CalcularVencimiento(): Date
EjecutarOperacion()
ClasificarCliente()
```

## Casos de prueba

| Cliente | Tipo | Precio | Cantidad | Transporte | Descuento | IVA | Validez | Operación | Resultado |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| López | Profesional | 100 | 12 | 20 | 10 | 21 | 30 | Línea | Base 1017,54; IVA 213,68; Total 1231,22 |
| Alba S.A. | VIP | 250 | 50 | 50 | 5 | 21 | 45 | Completo | Calcular |
| Particular | Particular | 80 | 9 | 15 | 0 | 10 | 15 | Línea | Calcular |
| Vázquez | Profesional | 200 | 100 | 0 | 20 | 21 | 60 | Completo | Calcular |

## Reto adicional

Muestra la clasificación solo al ejecutar `Calcular presupuesto completo`.
