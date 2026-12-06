## Ingesta de un solo día

**Estado:** Aceptado.

Cada corrida necesita procesar más de un día de `:updated_at` (el margen de reproceso de 1–2 días, ver [carga incremental por :updated_at](incremental_update.md)). Se decidió que el script procese un solo día por ejecución.
El orquestador (Airflow) decide qué fechas procesar y el script procesa la fecha que recibe.

Las razones son por simplicidad en la construcción del pipeline inicial, poder volver a procesar un día si falla y separación de responsabilidades en cuanto a la decisión de la fecha y la de procesar los datos de dicha fecha.

El coste es que si se quisiera hacer backfill se debería ejecutar el script en loop.