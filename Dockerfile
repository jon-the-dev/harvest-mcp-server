FROM python:3.12-slim-bookworm
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
WORKDIR /code
COPY . /code
RUN uv sync --frozen && \
    useradd --no-create-home --shell /bin/false appuser && \
    chown -R appuser:appuser /code
USER appuser
ENTRYPOINT ["uv",  "run", "harvest-mcp-server.py"]
