# Proyecto: Gestión de una fábrica de pienso en Business Central

## 1. Contexto del proyecto

Una empresa dedicada a la fabricación de pienso para ganado quiere gestionar su proceso productivo mediante Microsoft Dynamics 365 Business Central.

La empresa recibe pedidos de clientes, compra materias primas, fabrica pienso siguiendo una receta determinada y necesita controlar los costes, las existencias y la trazabilidad de los productos.

Tu trabajo consiste en configurar este escenario en Business Central y desarrollar posteriormente una pequeña extensión en AL que facilite el control y seguimiento de la producción.

**Importante:** el proyecto se divide en varias fases. No intentes hacerlo todo de golpe. Primero debes conseguir que el proceso funcione utilizando las herramientas estándar de Business Central.

---

## 2. Escenario empresarial

La empresa fabrica un único producto terminado:

**PIE-CEBO – Pienso de cebo**

Para fabricar 1 kg de pienso se necesitan los siguientes ingredientes:

| Materia prima | Cantidad por kg |
|---|---:|
| Maíz | 0,55 kg |
| Cebada | 0,20 kg |
| Harina de soja | 0,22 kg |
| Corrector vitamínico-mineral | 0,03 kg |
| **Total** | **1 kg** |

La empresa recibe un pedido de un cliente de **20.000 kg de pienso**, cuya fecha de entrega es el 11/08/2027.

### Existencias iniciales

La empresa dispone de las siguientes existencias:

| Producto | Existencias |
|---|---:|
| Maíz | 8.000 kg |
| Cebada | 0 kg |
| Harina de soja | 5.000 kg |
| Corrector vitamínico-mineral | 1.000 kg |
| Pienso de cebo | 0 kg |

Los productos deberán controlarse mediante números de lote.

---

## 3. Objetivos del proyecto

Al finalizar el proyecto deberás ser capaz de:

- Crear y configurar productos en Business Central.
- Comprender las listas de materiales de producción.
- Configurar centros de trabajo y centros de máquina.
- Crear rutas de producción.
- Gestionar órdenes de producción.
- Calcular necesidades de materias primas.
- Utilizar hojas de planificación.
- Controlar consumos y productos terminados.
- Comprender los costes de producción.
- Consultar la trazabilidad de los lotes.
- Desarrollar una extensión AL que complemente la gestión estándar.

---

# FASE 1. Configuración de productos

Crea las cinco fichas de producto necesarias.

| Código | Descripción | Tipo |
|---|---|---|
| MAIZ | Maíz | Materia prima |
| CEBADA | Cebada | Materia prima |
| SOJA | Harina de soja | Materia prima |
| CORRECTOR | Corrector vitamínico-mineral | Materia prima |
| PIE-CEBO | Pienso de cebo | Producto terminado |

### Requisitos

1. Todos los productos deben utilizar kilogramos como unidad de medida.
2. Configura la valoración de existencias mediante FIFO.
3. Configura el seguimiento por lotes.
4. Utiliza una política de reaprovisionamiento lote a lote.
5. Introduce las existencias iniciales indicadas anteriormente.
6. Asigna un proveedor a las materias primas que necesiten comprarse.

**Resultado esperado:** disponer de los cinco productos correctamente configurados y con sus existencias iniciales.

# FASE 2. Configuración de la lista de materiales

Crea una lista de materiales de producción denominada:

`PIE-CEBO`

Esta lista debe indicar los componentes necesarios para fabricar una unidad del producto terminado.

| Componente | Cantidad |
|---|---:|
| MAIZ | 0,55 |
| CEBADA | 0,20 |
| SOJA | 0,22 |
| CORRECTOR | 0,03 |

### Requisitos

- Asigna la lista de materiales al producto PIE-CEBO.
- Comprueba que las cantidades suman exactamente 1 kg.
- Certifica la lista de materiales.

**Resultado esperado:** Business Central debe conocer automáticamente las materias primas necesarias para fabricar el pienso.

# FASE 3. Configuración de los centros de trabajo

La fábrica dispone de una línea de producción dividida en cuatro operaciones:

1. Dosificación.
2. Molienda.
3. Mezclado.
4. Granulado.

Crea el siguiente centro de trabajo:

| Código | Descripción | Capacidad diaria |
|---|---|---:|
| PIE-FAB | Línea de fabricación de pienso | 480 minutos |

El centro de trabajo tendrá un calendario de lunes a viernes, de 08:00 a 16:00.

A continuación, crea cuatro centros de máquina:

| Código | Descripción | Coste por minuto |
|---|---|---:|
| PIE-DOS | Báscula dosificadora | 0,40 € |
| PIE-MOL | Molino de martillos | 0,60 € |
| PIE-MEZ | Mezcladora horizontal | 0,45 € |
| PIE-GRA | Granuladora | 0,90 € |

### Requisitos

- Cada centro de máquina tendrá una capacidad de 1.
- La eficiencia será del 100 %.
- Asigna los centros de máquina al centro de trabajo correspondiente.
- Configura los calendarios de capacidad.
- Investiga para qué sirve la opción de calendario consolidado del centro de trabajo.

**Resultado esperado:** tener representada la estructura de producción de la fábrica dentro de Business Central.

# FASE 4. Configuración de la ruta de producción

Crea una ruta de producción denominada:

`PIE-CEBO`

La ruta debe contener las cuatro operaciones anteriores y respetar el siguiente orden:

| Operación | Centro de máquina | Tiempo de preparación | Tiempo de ejecución por kg |
|---|---|---:|---:|
| Dosificación | PIE-DOS | 10 min | 0,003 min |
| Molienda | PIE-MOL | 20 min | 0,005 min |
| Mezclado | PIE-MEZ | 15 min | 0,0015 min |
| Granulado | PIE-GRA | 30 min | 0,00825 min |

Los tiempos de ejecución se expresan en minutos por kilogramo.

### Comprobación

Para una producción de 20.000 kg, los tiempos esperados son:

| Operación | Tiempo total |
|---|---:|
| Dosificación | 70 min |
| Molienda | 120 min |
| Mezclado | 45 min |
| Granulado | 195 min |
| **Total** | **430 min** |

### Requisitos

- Asigna la ruta al producto PIE-CEBO.
- Certifica la ruta.
- Comprueba que las operaciones están vinculadas a los centros de máquina correctos.

**Resultado esperado:** Business Central debe conocer cómo se fabrica el producto y cuánto tiempo necesita cada operación.

# FASE 5. Planificación de necesidades

La empresa recibe un pedido de venta de 20.000 kg de PIE-CEBO con fecha de entrega 11/08/2027.

Tu objetivo es averiguar qué necesita comprar la empresa y qué cantidad debe fabricar.

### Actividades

1. Registra el pedido de venta.
2. Abre la hoja de planificación correspondiente.
3. Ejecuta el cálculo del plan regenerativo.
4. Analiza las propuestas de aprovisionamiento.
5. Comprueba qué materias primas tienen existencias suficientes.
6. Identifica qué productos necesitan comprarse.
7. Analiza las fechas propuestas por Business Central.
8. Investiga el seguimiento de pedido para comprender de dónde procede cada necesidad.

### Preguntas que debes resolver

- ¿Cuántos kilogramos de maíz se necesitan?
- ¿Cuántos kilogramos de cebada se necesitan?
- ¿Cuántos kilogramos de soja se necesitan?
- ¿Cuántos kilogramos de corrector se necesitan?
- ¿Qué cantidades faltan teniendo en cuenta las existencias iniciales?
- ¿Por qué algunas materias primas no aparecen como necesidades de compra?
- ¿Cómo influye la fecha de entrega del pedido en las fechas propuestas?

**Resultado esperado:** obtener una planificación que indique las necesidades de fabricación y compra.

# FASE 6. Gestión de la orden de producción

Una vez realizada la planificación, crea una orden de producción para fabricar los 20.000 kg de PIE-CEBO.

### Actividades

1. Crea una orden de producción planificada en firme.
2. Actualiza la orden.
3. Comprueba que se han incorporado los componentes de la lista de materiales.
4. Comprueba que se han incorporado las operaciones de la ruta.
5. Revisa las fechas de inicio y finalización.
6. Consulta los costes previstos de materiales y capacidad.
7. Analiza la carga de los centros de máquina.

### Preguntas que debes resolver

- ¿Cuánto tiempo necesita cada operación?
- ¿Qué centro de máquina tiene mayor carga?
- ¿Cuánto cuesta la capacidad utilizada?
- ¿Qué diferencia existe entre coste de materiales y coste de capacidad?
- ¿Qué ocurre si el centro de trabajo no tiene suficiente capacidad?

**Resultado esperado:** disponer de una orden de producción correctamente configurada y comprender su planificación.

# FASE 7. Compras, consumos y producción

La empresa debe conseguir las materias primas que faltan y completar la fabricación.

### Actividades

1. Comprueba las propuestas de compra.
2. Genera los pedidos de compra necesarios.
3. Recibe las materias primas.
4. Comprueba las existencias después de la recepción.
5. Registra los consumos de materiales de la orden de producción.
6. Registra la producción terminada.
7. Introduce un número de lote para el producto terminado.
8. Comprueba los movimientos de producto generados.

**Importante:** trabaja siempre en un entorno de pruebas y comprueba los datos antes de registrar cualquier movimiento.

### Resultado esperado

La empresa debe disponer de 20.000 kg de PIE-CEBO fabricados y correctamente registrados, con sus consumos de materias primas asociados.

# FASE 8. Trazabilidad de los productos

Una vez terminada la producción, la empresa necesita conocer el origen de las materias primas utilizadas.

Supongamos que un proveedor comunica que existe un problema con un lote de maíz.

### Actividades

1. Accede al seguimiento de producto.
2. Busca el lote de producto terminado.
3. Identifica los lotes de materias primas utilizados.
4. Comprueba qué cantidad de maíz procede de cada lote.
5. Investiga cómo localizar todos los productos terminados afectados por un lote de materia prima concreto.

### Preguntas que debes resolver

- ¿Es posible conocer qué lotes de materia prima se utilizaron?
- ¿Es posible identificar todos los productos terminados que contienen un lote concreto?
- ¿Cómo ayudaría esta información a realizar una retirada de producto?
- ¿Qué diferencia existe entre consultar los movimientos de producto y el seguimiento de producto?

**Resultado esperado:** poder recorrer la trazabilidad desde el producto terminado hasta las materias primas originales y viceversa.

---

# FASE 9. Desarrollo de una extensión AL

Una vez que hayas conseguido completar el proceso utilizando Business Central, desarrollarás una extensión propia para mejorar el control de producción.

La extensión se denominará:

`Gestión avanzada de producción`

No debes modificar directamente los objetos estándar. Utiliza extensiones de tablas, páginas, codeunits y enums cuando sea necesario.

## 9.1. Control adicional de productos

Añade a los productos los siguientes campos:

| Campo | Tipo | Descripción |
|---|---|---|
| Producto fabricado | Boolean | Indica si el producto se fabrica internamente. |
| Tiempo fabricación estimado | Decimal | Tiempo estimado de fabricación por unidad. |
| Lote obligatorio | Boolean | Indica si debe controlarse mediante lotes. |
| Coste objetivo | Decimal | Coste objetivo por unidad. |

Los campos deberán aparecer en la ficha del producto, dentro de un nuevo grupo denominado `Producción`.

## 9.2. Control de órdenes de producción

Crea un mecanismo que permita comprobar determinados datos antes de continuar con una orden de producción.

Como mínimo, deberá comprobar:

- Que la cantidad de producción sea superior a cero.
- Que el producto esté configurado como fabricado internamente.
- Que exista una lista de materiales certificada.
- Que exista una ruta certificada.
- Que la fecha de finalización no sea anterior a la fecha de inicio.

## 9.3. Registro de controles de producción

Crea una nueva tabla denominada `Registro control producción`.

Cada vez que se ejecute una validación de una orden, deberá poder guardarse un registro con:

- Número de orden de producción.
- Número de producto.
- Cantidad prevista.
- Fecha de validación.
- Usuario que realiza la validación.
- Resultado de la validación.
- Observaciones.

## 9.4. Página de consulta

Crea una página que permita consultar los registros de control de producción.

Deberá mostrar:

- Número de orden.
- Producto.
- Cantidad.
- Fecha.
- Usuario.
- Resultado.

Añade filtros para poder localizar rápidamente los controles realizados sobre una orden o un producto determinado.

## 9.5. Codeunit de gestión

Crea un codeunit que centralice la lógica de validación.

Evita duplicar código entre páginas y procedimientos.

El codeunit deberá incluir procedimientos para:

- Validar una orden de producción.
- Registrar el resultado de la validación.
- Obtener un resumen de los controles realizados.

**Resultado esperado:** disponer de una pequeña extensión AL que complemente el módulo de producción estándar.

---

# 10. Requisitos técnicos de AL

Durante el desarrollo intenta utilizar los conceptos que has aprendido:

- Variables y tipos de datos.
- Procedimientos.
- Condicionales (`if`, `case`).
- Bucles cuando sean necesarios.
- Funciones de texto.
- Funciones de fecha.
- Funciones numéricas.
- Enumeraciones.
- Tablas y extensiones de tablas.
- Páginas y extensiones de páginas.
- Codeunits.
- `Validate()`, `Modify()` e `Insert()`.
- Gestión de errores.
- Errores coleccionables (`ErrorBehavior::Collect`), cuando resulte apropiado.

Añade comentarios breves en español para explicar las partes importantes del código.

No utilices código AL para sustituir funcionalidades que Business Central ya proporciona correctamente. El objetivo es aprender a ampliar el ERP, no reconstruirlo.

---

# 11. Entregables

Al finalizar el proyecto deberás tener:

1. Los cinco productos configurados.
2. Una lista de materiales certificada.
3. Un centro de trabajo y cuatro centros de máquina.
4. Una ruta de producción certificada.
5. Un pedido de venta de 20.000 kg.
6. Una planificación de necesidades.
7. Una orden de producción.
8. Los movimientos de compra, consumo y producción correspondientes.
9. La trazabilidad del producto terminado.
10. Una extensión AL funcional.
11. Capturas de pantalla de las partes más importantes.
12. Un documento breve explicando los problemas encontrados y cómo los has solucionado.

---

# 12. Criterios de evaluación

| Apartado | Puntuación |
|---|---:|
| Configuración de productos | 10 puntos |
| Lista de materiales | 10 puntos |
| Centros de trabajo y máquinas | 10 puntos |
| Ruta de producción | 10 puntos |
| Planificación | 15 puntos |
| Orden de producción y costes | 15 puntos |
| Compras, consumos y producción | 10 puntos |
| Trazabilidad | 5 puntos |
| Extensión AL | 15 puntos |
| **Total** | **100 puntos** |

## Condiciones para dar el proyecto por terminado

- El proceso estándar de fabricación debe funcionar.
- Las cantidades consumidas deben coincidir con la lista de materiales.
- La producción terminada debe estar correctamente registrada.
- Debe ser posible consultar la trazabilidad.
- La extensión AL debe compilar y funcionar sin errores.
- No se deben modificar directamente objetos estándar de Business Central.

---

## Recomendación de trabajo

Realiza el proyecto por fases y no avances a la siguiente hasta comprender la anterior.

**No necesitas desarrollar toda la extensión AL desde el primer día.** Primero aprende a utilizar el módulo de producción estándar. Después, cuando entiendas qué información maneja Business Central, podrás desarrollar una extensión que aporte valor real.