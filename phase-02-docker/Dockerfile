FROM python:3.12-slim

WORKDIR /app

COPY app/requirements.txt .

RUN python -m pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt && \
    pip install --no-cache-dir --upgrade setuptools>=78.1.1 && \
    groupadd -r appgroup && \
    useradd -r -g appgroup appuser

COPY --chown=appuser:appgroup app/ .

USER appuser

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health', timeout=3)" || exit 1

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
