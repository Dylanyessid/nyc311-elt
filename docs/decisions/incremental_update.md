## Carga incremental por :updated_at

**Estado:** Aceptado. Reemplaza a [lag de Socrata](socrata_lag.md).

Anteriormente se hacía la ingesta de datos consultando a la API por el campo de created_date, sin embargo, esto dejaba problemas ya que podria dejar registros abiertos si no se cerraban rápidamente, ya que solo consultábamos por la fecha de creación.

La ingesta consulta por `:updated_at` para poder notar cambios y actualizar el estado de las solicitudes (si habían ya existentes). Esto genera que tengamos en raw varios registros de la misma solicitud, pero, se deduplica obteniendo el registro más reciente. Se usa esa columna y no resolution_action_updated_date porque esta última es un dato de negocio, que no necesariamente se actualiza o se publica en la misma fecha.

Pros

- Se soluciona el problema de no capturar las actualizaciones en la mayoría de solicitudes
- No afecta idempotencia. Las particiones siguen siendo fecha, solo que ya seria la de updated_at.
- Ya no se requiere un lag extenso para consultar. Solo con 1-2 dias es suficiente

Contras

- Es posible la pérdida de datos de actualizaciones intermedias de registros si la API actualiza de nuevo un registro antes de un reproceso o backfill. La extracción es idempotente pero no reproducible, porque la fuente solo expone el estado actual. Los reprocesos se hacen re-transformando con dbt y solo se re-extraen los últimos 1–2 días.

