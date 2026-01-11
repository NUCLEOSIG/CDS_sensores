# Usamos una imagen base de Python oficial
FROM python:3.9-slim

# Establecemos variables de entorno
# Evita que Python genere archivos .pyc
ENV PYTHONDONTWRITEBYTECODE 1
# Evita que Python bufferée stdout y stderr
ENV PYTHONUNBUFFERED 1

# Establecemos el directorio de trabajo dentro del contenedor
WORKDIR /app

# Instalamos dependencias del sistema necesarias para mysqlclient y compilación
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    libcairo2 \
	libcairo2-dev \
	pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Copiamos el archivo de requerimientos e instalamos las dependencias de Python
COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copiamos el resto del código del proyecto al contenedor
COPY . /app/

# Exponemos el puerto 8003
EXPOSE 8003

# Comando por defecto para ejecutar el servidor de desarrollo
CMD ["python", "manage.py", "runserver", "0.0.0.0:8003"]
