-- ============================================
-- FILE: 01_sql_fundamentals_session1.sql
-- TOPIC: BASIC QUERIES AND INTRODUCTION TO SQL
-- AUTHOR: Brandon B
-- ============================================


Select 2;
-- Busca el valor dado "2" y lo muestra en una columna con un nombre aleatorio

Select 2 as valor
-- Buscó el mismo valor pero esta vez lo mostró en una columna con un nombre escogido "Valor"

Create table tablename (
id serial primary key,
-- Inserta un columna "id" de manera serial (se va sumando) y como primary key (no se repite)
nombre TEXT,
-- Inserta la columna nombre como texto
edad INT,
--Inserta el columna edad como un entero
);

Select * from tablename;
-- el asterisco significa que se escoge toda la tabla, como no se especifica
-- ninguna peticion, trae toda la tabla

Select * from tablename
where edad > 18;
--se selecciona de toda la tabla solamente los valores de la misma donde
--la columna edad es mayor a 18

Insert into tablename (nombre, edad)
-- Inserta informacion en una tabla definida, a las columnas asignadas definidos
Values ('XX', ##)
-- Inserta los valores en lo definido, 'XX'en nombre y ## en edad

Select * from tablename
order by edad > desc;
--se selecciona de toda la tabla los valores y se acomoda la columna especificada de manera descendiente

Select nombre, edad
from tablename;
--se toman solamente las columnas de la tabla solicitadas


Select nombre as persona, edad as año
from tablename;
--se toman solamente las columnas de la tabla solicitadas, pero se muestran con los nombres solicitados

Update tablename
set edad = ###
where nombre = 'XX';
--se busca en la tabla escogida el valor especificado en where y se actualiza el valor especificado en set (hacia lo escogido)

Select count (*)
from personas
--hasta aca cuenta la cantidad de filas en la tabla personas
where edad > 18
--con esto, cuenta solo la cantidad de filas que cumple el requisito especificado +18

Select avg (edad)--tambien funciona min/max/avg ya que son valores enteros
--al usar varias peticiones, esto se mostrara con el nombre solicitado
from personas;
--busca lo pedido como numero entero de la columna entre parentesis

order by --se organizan los valores segun lo solicitado 'order by columna...' asc/desc/etc

count (*) from --cuenta
Case --es un if y debe condicionarse con:
    when --funcion que se cumple
    when -- otra funcion que se cumple
    else -- si no se cumple ninguna funcion, que ocurre
end -- se cierra el case, puede guardarse con un nombre

group by --agrupa los valores bajo algo en comun, ejemplo usado

--"select 
--case 
--  	when edad > 18 then 'Mayor de edad'
--  	when edad = 17 then 'Falta un año'
--	else 'Menor de edad'
--end as Tipo,
--count (*) as cantidad
--from personas
--group by tipo;"

Delete from tablename
--borra toda la tabla, de una, sin preguntas ni nada, cuidado
Delete from tablename
where edad = ###
--busca en la tabla el valor de edad correspondiente a ###, si hay varios los elimina todos

--SE PUEDE USAR UN loop para tener cuidado, va asi
Begin;
--aca se inicia el loop, todo lo que haga durante ese puede ser guardado o retrasado
Commit;
--en el loop begin, el borrador finaliza con Commit, cuando se pone esto
--se decide que el loop queda guardado como cambio permanente
Rollback;
--Si durante el loop se quiere volver al punto de guardado previo a el
--se usa rollback y se vuelve al punto de inicio del begin, cerrandolo