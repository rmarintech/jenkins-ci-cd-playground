# Imagen base con Java 21 JRE
FROM eclipse-temurin:21-jre

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia el JAR generado por Maven
COPY target/*.jar app.jar

# Documenta el puerto de la aplicación
EXPOSE 8080

# Ejecuta la aplicación como usuario sin privilegios de root
USER 10001

# Comando de arranque de la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]