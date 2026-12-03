# 1. Imagen oficial de Python
FROM python:3.11-slim

# 2. Directorio de trabajo
WORKDIR /app

COPY static ./static
# 3. Copiar dependencias
COPY requirements.txt .

# 4. Instalar bibliotecas
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copiar archivos de la aplicación
COPY app.py .
COPY iris_model.pkl .

# 6. Puerto de comunicación
EXPOSE 8000

# 7. Iniciar servidor
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]

