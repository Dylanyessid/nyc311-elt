# Ingesta de un solo día

Ya que la decisión del LAG del Socrata obligaría a calcular una ventana móvil de fechas para la ingesta de datos, se decidió que la ingesta se hará por fecha y procesará los datos de esa fecha (1 día).
El orquestador (Airflow) decidiría cuál es la fecha y el script es quien lo procesa en base a esa fecha

Las razones son por simplicidad en la construcción del pipeline inicial, poder volver a procesar un día si falla y separación de reponsabilidades en cuanto a la decisión de la fecha y la de procesar los datos de dicha fecha.

El coste es que si se quisiera hacer backfill se debería ejecutar el script en loop.