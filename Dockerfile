FROM python:3.12-slim

WORKDIR /app

COPY pyproject.toml requirements.txt ./
RUN pip install --no-cache-dir typer

COPY src/ ./src/app
ENV PYTHONPATH=/app/src

ENTRYPOINT ["python", "-m", "toolkit"]
CMD ["--help"]
