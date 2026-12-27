# Imagem oficial do Playwright já traz o Chromium na mesma versão travada
# em requirements.txt (1.44.0), evitando baixar o browser no build.
FROM mcr.microsoft.com/playwright/python:v1.44.0-jammy

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p data output

# CLI: o comando (--url, --listar, --curriculo md, ...) é passado no `docker run`.
ENTRYPOINT ["python", "main.py"]
CMD ["--help"]
