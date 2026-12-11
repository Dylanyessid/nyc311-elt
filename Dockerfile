FROM apache/airflow:3.4.0

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends gzip \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt/nyc311-venv && chown airflow:root /opt/nyc311-venv
USER airflow

ENV UV_PROJECT_ENVIRONMENT=/opt/nyc311-venv \
    UV_PYTHON_DOWNLOADS=never \
    UV_NO_CACHE=1

WORKDIR /tmp/nyc311
COPY --chown=airflow:root pyproject.toml uv.lock README.md ./
COPY --chown=airflow:root src ./src
RUN uv sync --frozen --no-dev --group dbt --no-editable

WORKDIR /opt/airflow
