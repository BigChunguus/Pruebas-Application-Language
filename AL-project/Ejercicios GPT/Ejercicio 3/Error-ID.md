# Error al cambiar el tipo del campo ID

## Qué ocurrió

La tabla `Jugadores` se creó inicialmente con el campo `ID` de tipo `Integer`. Más adelante se intentó cambiar a `Code[20]` para guardar los números generados por la serie `JUGADORES`.

Al publicar, Business Central rechazó el cambio con un error indicando que no se permite modificar la longitud o el tipo de datos de un campo existente. El campo ya estaba instalado como entero, y cambiarlo a texto habría requerido transformar los datos y la estructura de la tabla.

## Por qué pasó

El tipo de un campo forma parte del esquema que Business Central conserva entre versiones. Un campo `Integer` solo puede almacenar números enteros; no puede contener códigos de texto generados por una serie. Aunque una serie genere valores que parezcan números, el tipo `Code[20]` permite guardar códigos alfanuméricos y no es compatible con el campo entero existente.

## Cómo se resolvió

Se mantuvo el campo original `ID` como `Integer` para conservar la clave y los datos existentes. Se añadio un serie de tipo `Integer` para soportarlo.

Para un ejercicio nuevo, como `Ejercicio 3.1`, la tabla puede definirse desde el principio con `ID` de tipo `Code[20]` si ese es el formato requerido. Así se evita intentar cambiar el tipo después de publicar la tabla.
