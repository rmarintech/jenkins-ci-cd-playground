# Imagen base con Java 21 JRE sobre Ubuntu 24.04 LTS (Noble).
# Utilizamos JRE en lugar de JDK porque solo necesitamos ejecutar la aplicación.
FROM eclipse-temurin:21-jre-noble

# Actualiza el índice de paquetes y los paquetes instalados
# para corregir vulnerabilidades del sistema operativo cuando sea posible.
# Elimina los índices de APT para reducir el tamaño final de la imagen.
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Establece el directorio de trabajo dentro del contenedor.
# Si no existe, Docker lo crea automáticamente.
WORKDIR /app

# Copia el JAR generado por Maven durante la etapa Package del pipeline.
COPY target/*.jar app.jar

# Documenta el puerto en el que escucha la aplicación.
# No publica el puerto ni permite el acceso desde el exterior por sí solo.
EXPOSE 8080

# Ejecuta la aplicación con un UID distinto de root.
# Reduce los riesgos asociados a la ejecución con privilegios elevados.
USER 10001

# Comprueba periódicamente que la aplicación sigue operativa mediante el endpoint de liveness de Spring Boot Actuator.
#
# interval:     frecuencia de comprobación (30 segundos).
# timeout:      tiempo máximo de cada comprobación (5 segundos).
# start-period: periodo inicial de tolerancia durante el arranque.
# retries:      fallos consecutivos necesarios para marcarla como unhealthy.
#
# curl --fail: devuelve un error ante respuestas HTTP 400 o superiores.
# curl --silent: desactiva los mensajes de progreso.
#
# Docker actualiza el estado de salud del contenedor, pero no lo reinicia automáticamente por encontrarse en estado unhealthy.
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD curl --fail --silent http://127.0.0.1:8080/actuator/health/liveness || exit 1

# Define el comando de arranque de la aplicación.
# Utilizamos el formato exec para que Java reciba directamente las señales del sistema operativo, como SIGTERM al detener el contenedor.
ENTRYPOINT ["java", "-jar", "app.jar"]