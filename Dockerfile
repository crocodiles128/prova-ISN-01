# imagem leve
FROM python:3.11-slim



WORKDIR /app

COPY requirements.txt .

# instala dependencia e já limpa o cache
RUN pip install --no-cache-dir -r requirements.txt && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]