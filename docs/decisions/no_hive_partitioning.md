## No Hive Partitioning

**Estado:** Aceptado.

Ya que hay una columna en la fuente llamada created_date, podría sobrescribir el duckdb con el campo de las carpetas

Implicación: El DuckDB no podría "saltar" carpetas, sin embargo, en este caso no es un inconveniente mayor. El proyecto es de aprendizaje y la carga de datos no es lo suficientemente masiva que lo justifique.