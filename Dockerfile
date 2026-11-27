#Utilizamos una imagen oficial de Python
#HTTP
FROM python:3.7-slim
#Instalamos las dependencias de produccion
RUN pip install Flask gunicorn
#Copiamos la imagen local a la imagen del contenedor
WORKDIR /app
COPY . .
#El servicio escucha a $PORT variable de entorno.
#Este valor local predeterminado facilita el despliegue.
ENV PORT 8080
#Ejecutamos el servicio al ejecutar el contenedor. Aqui utilizamos gunicorn
#Servicio WEB, con un proceso de trabajo y 8 hilos
#Para ambientes con multiples nucleos, incrementa el numero de procesos
#Hasta ser igual al numero de nucleos disponibles
CMD exec gunicorn --bind 0.0.0.0:$PORT --workers 1 --threads 8 --timeout 0 app:app