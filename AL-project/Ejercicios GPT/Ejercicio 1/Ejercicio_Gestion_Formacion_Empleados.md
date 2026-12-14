# Ejercicio AL: Gestión de formación de empleados

**Nivel:** Intermedio  
**Tecnología:** Microsoft Dynamics 365 Business Central / AL  
**Tipo de proyecto:** Extensión de una aplicación estándar  
**Aplicación que se ampliará:** Gestión de empleados (`Employee`)

---

## 1. Contexto del ejercicio

Una empresa utiliza la aplicación estándar de empleados de Microsoft Dynamics 365 Business Central, pero necesita ampliar sus funcionalidades para gestionar la formación de sus trabajadores.

Actualmente, la empresa quiere controlar las horas de formación realizadas por cada empleado, establecer presupuestos formativos, registrar las puntuaciones de sus evaluaciones y calcular automáticamente el presupuesto recomendado.

Como desarrollador AL, tu trabajo consiste en crear una extensión que amplíe la funcionalidad existente sin modificar directamente el código original de Microsoft.

El objetivo es desarrollar una solución organizada, reutilizable y con validaciones adecuadas.

## 2. Objetivos

Al finalizar el ejercicio deberás ser capaz de:

- Ampliar tablas existentes mediante `tableextension`.
- Ampliar páginas existentes mediante `pageextension`.
- Crear y utilizar enumeraciones (`enum`).
- Desarrollar procedimientos y funciones reutilizables.
- Crear y utilizar `codeunits`.
- Consultar y modificar registros mediante `Record`.
- Implementar cálculos utilizando condiciones y operaciones matemáticas.
- Validar datos introducidos por el usuario.
- Gestionar errores mediante `Error()` y errores coleccionables.
- Utilizar funciones de texto y fecha de AL.
- Publicar y probar una extensión en Business Central.

## 3. Objetos AL que debes crear

Organiza los archivos del proyecto utilizando los siguientes objetos:

| ID | Tipo de objeto | Nombre |
|---|---|---|
| 50410 | Enum | Nivel formación |
| 50410 | TableExtension | Empleados formación |
| 50411 | PageExtension | Ficha empleados formación |
| 50412 | PageExtension | Lista empleados formación |
| 50413 | Codeunit | Gestión formación empleados |

Puedes organizar los archivos en una carpeta llamada `GestionFormacionEmpleados`.

**Importante:** comprueba los nombres de las páginas estándar y sus puntos de extensión mediante los símbolos de AL descargados de tu entorno.

## 4. Primera parte: crear los campos de formación

Amplía la tabla estándar `Employee` mediante una `tableextension`.

Debes añadir los siguientes campos:

| Campo | Tipo AL | Descripción |
|---|---|---|
| Horas formación | Decimal | Horas de formación realizadas durante el año. |
| Presupuesto formación | Decimal | Presupuesto asignado al empleado. |
| Puntuación evaluación | Decimal | Nota de la última evaluación, de 0 a 10. |
| Fecha última evaluación | Date | Fecha en la que se realizó la última evaluación. |
| Nivel formación | Enum | Nivel formativo del empleado. |

### 4.1. Crear la enumeración

Crea un enum llamado `Nivel formación` con los siguientes valores:

- Básico.
- Intermedio.
- Avanzado.

Requisitos:

- Utiliza `Extensible = true`.
- Define captions en español.
- Utiliza identificadores diferentes para cada valor.

## 5. Segunda parte: ampliar las páginas de empleados

Utiliza `pageextension` para modificar las páginas estándar de empleados.

### 5.1. Ficha de empleados (`Employee Card`)

Añade un grupo llamado **Formación** que contenga los cinco campos creados anteriormente.

Añade también las siguientes acciones:

**Calcular presupuesto**
- Ejecutará el cálculo del presupuesto recomendado.
- Deberá llamar al procedimiento correspondiente del codeunit.

**Validar formación**
- Comprobará que los datos de formación del empleado sean correctos.
- Deberá ejecutar todas las validaciones disponibles.

**Mostrar resumen**
- Mostrará un resumen con los datos formativos del empleado.

### 5.2. Lista de empleados (`Employee List`)

Añade las siguientes columnas a la lista:

- Nivel de formación.
- Horas de formación.
- Presupuesto asignado.

El objetivo es poder consultar estos datos sin necesidad de abrir individualmente la ficha de cada empleado.

## 6. Tercera parte: implementar el cálculo del presupuesto

El presupuesto recomendado dependerá del nivel formativo del empleado, las horas de formación realizadas y la puntuación obtenida en su última evaluación.

### 6.1. Presupuesto base

Cada nivel formativo tendrá asignado un presupuesto inicial:

| Nivel | Presupuesto base |
|---|---:|
| Básico | 150 € |
| Intermedio | 300 € |
| Avanzado | 500 € |

### 6.2. Reglas de cálculo

Aplica las siguientes condiciones:

1. Añade 20 € por cada punto obtenido en la evaluación.
2. Añade 5 € por cada hora de formación realizada.
3. Si la puntuación es igual o superior a 8, añade una bonificación adicional de 100 €.

### 6.3. Fórmula

El presupuesto recomendado se calcula mediante la siguiente fórmula:

`Presupuesto = Base + (Puntuación × 20) + (Horas × 5)`

Si la puntuación es igual o superior a 8:

`Presupuesto = Presupuesto + 100`

### 6.4. Ejemplo de comprobación

Un empleado presenta los siguientes datos:

| Concepto | Valor |
|---|---:|
| Nivel | Intermedio |
| Horas de formación | 20 |
| Puntuación | 8 |
| Presupuesto base | 300 € |
| Importe por evaluación | 160 € |
| Importe por formación | 100 € |
| Bonificación | 100 € |
| **Presupuesto recomendado** | **660 €** |

El cálculo deberá realizarse desde un procedimiento del codeunit `Gestión formación empleados`.

La acción de la ficha de empleados será la encargada de ejecutar dicho procedimiento.

El resultado deberá guardarse en el campo `Presupuesto formación` del empleado correspondiente.

## 7. Cuarta parte: validaciones y gestión de errores

Implementa un procedimiento llamado `ValidarFormacion()` que compruebe que los datos introducidos son correctos.

### 7.1. Validaciones obligatorias

| Campo | Condición |
|---|---|
| Horas formación | No pueden ser negativas. |
| Presupuesto formación | No puede ser negativo. |
| Puntuación evaluación | Debe estar comprendida entre 0 y 10. |
| Fecha última evaluación | No puede ser posterior a la fecha actual. |
| Nivel formación | Debe tener un valor válido. |

### 7.2. Errores coleccionables

No quiero que el programa se detenga al encontrar el primer error.

Debes utilizar el sistema de errores coleccionables de AL para recopilar todos los errores encontrados durante la validación.

Utiliza los siguientes elementos:

- `[ErrorBehavior(ErrorBehavior::Collect)]`
- `ErrorInfo.Create()`
- `HasCollectedErrors()`
- `GetCollectedErrors()`
- `ClearCollectedErrors()`

El objetivo es que, si un empleado tiene tres datos incorrectos, los tres errores puedan recopilarse y mostrarse conjuntamente.

### 7.3. Presentación de errores

Como reto adicional, intenta crear una presentación personalizada de los errores.

Para ello puedes utilizar:

- La tabla temporal `Error Message`.
- `System.GetCollectedErrors()`.
- `System.ClearCollectedErrors()`.
- La página estándar `Error Messages`.

El usuario deberá poder identificar todos los problemas que tiene que corregir.

## 8. Quinta parte: mostrar un resumen del empleado

Crea un procedimiento llamado `MostrarResumen()`.

Al ejecutar la acción correspondiente desde la ficha del empleado, deberá mostrarse un mensaje con la siguiente información:

- Nombre completo.
- Número de empleado.
- Nivel formativo.
- Horas de formación.
- Puntuación de evaluación.
- Presupuesto asignado.

Para construir el mensaje puedes utilizar:

- `StrSubstNo()`.
- `Format()`.
- Funciones de texto.
- Funciones de conversión de datos.

Los datos deberán obtenerse del registro `Employee` correspondiente.

## 9. Sexta parte: pruebas de funcionamiento

Una vez terminada la extensión, realiza las siguientes pruebas:

### Prueba 1: empleado con nivel básico

| Dato | Valor |
|---|---:|
| Nivel | Básico |
| Horas | 10 |
| Puntuación | 6 |
| Resultado esperado | 300 € |

### Prueba 2: empleado con nivel intermedio

| Dato | Valor |
|---|---:|
| Nivel | Intermedio |
| Horas | 20 |
| Puntuación | 8 |
| Resultado esperado | 660 € |

### Prueba 3: empleado con nivel avanzado

| Dato | Valor |
|---|---:|
| Nivel | Avanzado |
| Horas | 30 |
| Puntuación | 9 |
| Resultado esperado | 825 € |

### Prueba 4: puntuación incorrecta

Introduce una puntuación de 12.

**Resultado esperado:** debe generarse un error indicando que la puntuación debe estar comprendida entre 0 y 10.

### Prueba 5: horas negativas

Introduce -5 horas de formación.

**Resultado esperado:** debe generarse un error indicando que las horas no pueden ser negativas.

### Prueba 6: fecha futura

Introduce una fecha posterior a la fecha actual.

**Resultado esperado:** debe generarse un error indicando que la fecha de evaluación no puede ser futura.

### Prueba 7: varios errores simultáneos

Introduce varios datos incorrectos en un mismo empleado.

**Resultado esperado:** todos los errores deberán recopilarse y presentarse conjuntamente, sin detener la validación en el primero.

## 10. Conceptos AL que se deben aplicar

Durante el desarrollo se espera utilizar los siguientes conceptos:

| Concepto | Aplicación |
|---|---|
| Tipos de datos | Decimal, Date, Text y Enum. |
| Variables | Almacenamiento temporal de datos y resultados. |
| Condicionales | Validaciones y bonificaciones. |
| Estructura `case` | Cálculo del presupuesto según el nivel. |
| Procedimientos | Separación de cálculos, validaciones y mensajes. |
| Funciones | Devolver resultados mediante `exit()`. |
| Funciones numéricas | Cálculos y redondeos. |
| Funciones de texto | Construcción del resumen. |
| Funciones de fecha | Validación mediante `Today()`. |
| Codeunits | Centralización de la lógica empresarial. |
| TableExtension | Ampliación de la tabla estándar Employee. |
| PageExtension | Ampliación de las páginas estándar. |
| Record | Consulta y modificación de empleados. |
| Error | Validación de datos. |
| ErrorInfo | Información detallada de errores. |
| ErrorBehavior.Collect | Recopilación de errores. |
| GetCollectedErrors | Recuperación de errores recopilados. |
| ClearCollectedErrors | Limpieza de la colección. |

## 11. Organización recomendada del proyecto

```text
GestionFormacionEmpleados/
│
├── app.json
│
├── Enums/
│   └── NivelFormacion.Enum.al
│
├── Tables/
│   └── EmpleadosFormacion.TableExt.al
│
├── Pages/
│   ├── FichaEmpleadosFormacion.PageExt.al
│   └── ListaEmpleadosFormacion.PageExt.al
│
└── Codeunits/
    └── GestionFormacionEmpleados.Codeunit.al
```

## 12. Criterios de finalización

El ejercicio se considerará completado cuando:

- [ ] Se haya creado correctamente el enum.
- [ ] Se haya ampliado la tabla estándar de empleados.
- [ ] Se hayan añadido los campos a la ficha de empleados.
- [ ] Se hayan añadido las columnas a la lista de empleados.
- [ ] Se hayan implementado las tres acciones.
- [ ] El cálculo del presupuesto funcione correctamente.
- [ ] El presupuesto se guarde en el empleado correspondiente.
- [ ] Todas las validaciones funcionen.
- [ ] Los errores coleccionables se recopilen correctamente.
- [ ] El resumen del empleado muestre los datos correctos.
- [ ] La extensión se publique correctamente en Business Central.
- [ ] Se hayan realizado todas las pruebas de funcionamiento.

---

## 13. Recomendaciones

- No modifiques directamente los objetos estándar de Microsoft.
- Utiliza `tableextension` y `pageextension` siempre que sea posible.
- Mantén separada la lógica empresarial de la interfaz.
- Evita duplicar código: utiliza procedimientos reutilizables.
- Añade comentarios en español para explicar las partes importantes.
- Comprueba los símbolos de AL antes de extender una página o tabla.
- Prueba cada objeto antes de continuar con el siguiente.
- No avances a la siguiente parte hasta haber comprobado que la anterior funciona correctamente.

**Importante:** el objetivo no es solamente conseguir que el programa funcione, sino aprender a desarrollar extensiones AL siguiendo una estructura similar a la que utilizarías en un proyecto profesional de Business Central.