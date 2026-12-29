# ⚙️ Jenkins CI/CD Playground

![Java 21](https://img.shields.io/badge/Java-21-E76F00?style=flat-square&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.2.1-6DB33F?style=flat-square&logo=springboot&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-LTS-D24939?style=flat-square&logo=jenkins&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-3.9.16-C71A36?style=flat-square&logo=apachemaven&logoColor=white)
![JUnit](https://img.shields.io/badge/JUnit-5-25A162?style=flat-square&logo=junit5&logoColor=white)
![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ED?style=flat-square&logo=docker&logoColor=white)
![GitHub](https://img.shields.io/badge/SCM-GitHub-181717?style=flat-square&logo=github&logoColor=white)
![SonarQube](https://img.shields.io/badge/SonarQube-Community-4E9BCD?style=flat-square&logo=sonarqube&logoColor=white)
![JaCoCo](https://img.shields.io/badge/JaCoCo-0.8.13-C71A36?style=flat-square)
![Coverage](https://img.shields.io/badge/Coverage-100%25-brightgreen?style=flat-square)
![Quality Gate](https://img.shields.io/badge/Quality%20Gate-Passed-brightgreen?style=flat-square)
![Docker](https://img.shields.io/badge/Docker-CLI%20%2B%20Buildx-2496ED?style=flat-square&logo=docker&logoColor=white)
![GHCR](https://img.shields.io/badge/GHCR-Private%20package-181717?style=flat-square&logo=github&logoColor=white)
![CD](https://img.shields.io/badge/CD-Staging%20%2F%20Production-2496ED?style=flat-square)
![Rollback](https://img.shields.io/badge/Rollback-Verified-brightgreen?style=flat-square)
![Trivy](https://img.shields.io/badge/Trivy-0.77.0-1904DA?style=flat-square)
![Image Security Gate](https://img.shields.io/badge/Image%20Security%20Gate-Passed-brightgreen?style=flat-square)
![Source Security Gate](https://img.shields.io/badge/Source%20Security%20Gate-Passed-brightgreen?style=flat-square)
![Healthchecks](https://img.shields.io/badge/Healthchecks-Verified-brightgreen?style=flat-square)

Proyecto basado en  **integración continua y entrega continua (CI/CD)** mediante Jenkins, utilizando una aplicación Java desarrollada con Spring Boot como base para las fases de compilación, testing, empaquetado, publicación de imágenes, despliegue automatizado, promoción entre entornos y recuperación ante fallos.

El laboratorio se desarrolla de forma incremental en nueve fases completadas.

La **fase 1** desarrolla una aplicación REST con Java 21 y Spring Boot, integra Actuator y añade tests automatizados con JUnit 5. Esta aplicación sirve de base para los ejercicios del pipeline.

La **fase 2** instala Jenkins mediante Docker Compose y configura su infraestructura, volúmenes persistentes, herramientas de compilación y plugins.

La **fase 3** crea un **Freestyle Job** integrado con GitHub y Maven. Se comprueban builds exitosos y fallidos, la publicación de informes JUnit y el archivado de artefactos con fingerprints.

La **fase 4** traslada la configuración al repositorio mediante un **Declarative Pipeline** (`Jenkinsfile`). Incorpora compilación, testing, publicación de resultados, archivado de artefactos, parámetros de ejecución, etapas condicionales, aprobación manual, ejecución paralela, credenciales y ejecución automática al detectar cambios en GitHub.

La **fase 5** incorpora **SonarQube Community Build, SonarScanner for Maven y JaCoCo**, con un Quality Gate obligatorio antes del empaquetado. Se comprueba el bloqueo por cobertura insuficiente y la recuperación al alcanzar el **100 % de cobertura de líneas (5/5)**.

La **fase 6** incorpora la contenerización de Spring Boot, una imagen personalizada de Jenkins con Docker CLI, Buildx y Compose, el acceso al Docker Engine de Docker Desktop y la construcción, etiquetado y publicación automática de imágenes en **GitHub Container Registry (GHCR)**. Se comprueba también la descarga autenticada del paquete privado.

La **fase 7** incorpora la **entrega continua (CD)** mediante despliegues automatizados en los entornos locales `staging` y `production`, smoke tests con Actuator y promoción de imágenes por digest sin recompilación, previa aprobación manual. Se verifican mecanismos de rollback en ambos entornos y se extraen cinco funciones reutilizables del Jenkinsfile.

La **fase 8** incorpora controles de **DevSecOps** con Trivy Image y Trivy Filesystem, informes JSON y Security Gates obligatorios para detectar vulnerabilidades, secretos y configuraciones inseguras. Se comprueba el bloqueo del pipeline mediante pruebas controladas y se añaden HEALTHCHECKs de Docker.

La **fase 9** mejora la robustez del pipeline mediante rollback ante cancelaciones y timeouts de bloque, readiness tras recuperación, gestión de primeros despliegues fallidos y validación del digest de promoción. También incorpora el aislamiento y limpieza de credenciales de GHCR, retención selectiva de builds y artefactos, y limpieza controlada de imágenes Docker locales.

**Estado actual:** fases 1–9 completadas en el alcance del laboratorio. Los entornos son locales, no infraestructura productiva real. La eliminación remota de versiones de GHCR queda fuera del alcance actual. Los badges de cobertura, calidad, seguridad y salud reflejan resultados históricos comprobados, no métricas dinámicas.

**Próximos objetivos:** Multibranch Pipelines, Pull Requests, agentes, Shared Libraries, webhooks de GitHub y despliegues en Kubernetes mediante Helm (fases 10–14).

## 🛠️ Tecnologías

| Tecnología | Finalidad |
| --- | --- |
| Java 21 | Lenguaje y entorno de ejecución |
| Spring Boot 4.2.1 | Aplicación backend REST |
| Spring Boot Actuator | Health y readiness para smoke tests automatizados |
| Jenkins LTS | Automatización de builds y CI/CD |
| Docker Compose | Infraestructura local de Jenkins, SonarQube y Trivy bajo demanda |
| Docker Engine / Docker Desktop | Construcción y ejecución de contenedores |
| Docker CLI, Buildx y Compose | Construcción y publicación de imágenes desde Jenkins |
| Eclipse Temurin 21 JRE (Ubuntu Noble) | Imagen base de ejecución de Spring Boot |
| GitHub Container Registry (GHCR) | Almacenamiento y distribución de imágenes Docker privadas |
| Maven 3.9.16 | Compilación, ejecución de tests y empaquetado |
| JUnit 5 | Tests de la aplicación |
| Maven Surefire | Ejecución de tests y generación de informes XML |
| SonarQube Community Build | Análisis estático y evaluación de Quality Gates |
| SonarScanner for Maven 5.5.0.6356 | Análisis del proyecto Maven y envío de resultados |
| SonarQube Scanner for Jenkins | Integración del servidor, credenciales y espera del Quality Gate |
| JaCoCo 0.8.13 | Instrumentación y generación de informes de cobertura |
| Git y GitHub | Control de versiones y origen del código fuente |
| Copy Artifact | Recuperación del digest archivado en un build de staging |
| curlimages/curl:8.24.0 | Smoke tests desde un contenedor temporal |
| Trivy 0.77.0 | Análisis de vulnerabilidades de imágenes, secretos y configuraciones del repositorio |
| Pipeline Utility Steps | Lectura de informes JSON mediante `readJSON` |
| Docker HEALTHCHECK | Comprobación periódica del estado de Jenkins y la aplicación |

## 📚 Evolución del proyecto

| Fase | Contenido | Estado |
| --- | --- | --- |
| 1 — Aplicación backend | Desarrollo de una aplicación REST con Java 21 y Spring Boot, Actuator y testing automatizado con JUnit 5. | ✅ Completada |
| 2 — Infraestructura Jenkins | Instalación y configuración de Jenkins mediante Docker Compose, volúmenes persistentes, plugins y herramientas de compilación. | ✅ Completada |
| 3 — Freestyle Job | Integración con GitHub y Maven, ejecución de builds exitosos y fallidos, publicación de informes JUnit y archivado de artefactos con fingerprints. | ✅ Completada |
| 4 — Pipeline as Code | Declarative Pipeline, stages, variables de entorno, parámetros, ejecución condicional, aprobación manual, paralelismo, failFast, credenciales, timeout, retención y automatización mediante pollSCM. | ✅ Completada |
| 5 — Calidad del código | SonarQube Community Build, SonarScanner for Maven, Quality Profiles, Quality Gates, JaCoCo, webhook de SonarQube y validación de cobertura de código. | ✅ Completada |
| 6 — Contenerización y distribución | Dockerización de Spring Boot, personalización de Jenkins con Docker CLI, Buildx y Compose, construcción y versionado de imágenes, publicación y descarga autenticada desde GHCR. | ✅ Completada |
| 7 — Continuous Delivery | Despliegues automatizados en staging y producción, smoke tests con Actuator, promoción por digest sin recompilación, aprobación manual, rollback y refactorización del Jenkinsfile mediante funciones reutilizables. | ✅ Completada |
| 8 — DevSecOps | Trivy Image Scan y Filesystem Scan, informes JSON, detección de vulnerabilidades, secretos y configuraciones inseguras, Security Gates y HEALTHCHECKs de Docker. | ✅ Completada |
| 9 — Robustez y gestión del ciclo de vida | Rollback ante cancelaciones y timeouts de bloque, readiness tras recuperación, gestión del primer despliegue fallido, validación de digests, aislamiento y limpieza de credenciales, retención de artefactos y limpieza selectiva de imágenes Docker locales. | ✅ Completada |
| 10 — Multibranch Pipelines | Descubrimiento automático de ramas, ejecución de pipelines por rama y validación de Pull Requests. | ⏳ Pendiente |
| 11 — Agentes Jenkins | Separación entre controller y agentes, ejecución distribuida y gestión de nodos, etiquetas y executors. | ⏳ Pendiente |
| 12 — Shared Libraries | Externalización, reutilización y versionado de lógica compartida entre pipelines. | ⏳ Pendiente |
| 13 — Integración avanzada con GitHub | Webhooks, ejecución de pipelines basada en eventos e integración con el flujo de Pull Requests. | ⏳ Pendiente |
| 14 — Kubernetes y Helm | Automatización de despliegues en Kubernetes mediante Helm, configuración por entornos, verificación de disponibilidad y rollback. | ⏳ Pendiente |

## 🏗️ Arquitectura actual

```mermaid
flowchart LR
    DEV[Desarrollador] -->|Git push| GH[GitHub: main]
    DEV -->|Build with Parameters| J
    subgraph HOST[Docker Desktop - motor compartido]
        subgraph NET[Infraestructura Docker Compose]
            J[Jenkins Controller] --> W[Workspace Maven]
            W --> SC[JUnit, JaCoCo y SonarScanner]
            SC --> SQ[SonarQube Community Build]
            SQ -->|Quality Gate y webhook| J
            W -->|git archive por stdin| TS[Trivy Filesystem]
            J --> CLI[Docker CLI, Buildx y Compose]
            TS -->|JSON por stdout| G[Security Gates Groovy]
            TI[Trivy Image] -->|JSON por stdout| G
            G --> J
            TS --> CACHE[(trivy_cache)]
            TI --> CACHE
            J --> A[Artefactos JAR, informes JSON y digest]
            A --> V[(jenkins_data)]
        end
        CLI -->|Socket Docker| ENG[Docker Engine]
        TI -->|Socket Docker| ENG
        ENG --> IMG[Imágenes locales]
        ENG --> ST[playground-staging: 8085]
        ENG --> PR[playground-production: 8086]
        ST -->|Readiness| CURL[Contenedor temporal curl]
        PR -->|Readiness| CURL
        ENG -.->|HEALTHCHECK| J
        ENG -.->|HEALTHCHECK liveness| ST
        ENG -.->|HEALTHCHECK liveness en nuevas imágenes| PR
    end
    J -->|pollSCM| GH
    GH -->|Checkout| W
    IMG -->|Push tras superar gates| REG[GHCR privado]
    REG -->|Pull autenticado| ENG
    A -->|Copy Artifact y aprobación| J
```

Jenkins descarga el código de `main`, compila y ejecuta los tests. SonarQube y Trivy Filesystem analizan en paralelo la calidad y seguridad del repositorio. Tras superar ambos gates se empaqueta el JAR, se construye la imagen y se analiza con Trivy Image. Solo se publica en GHCR si supera el Image Security Gate.

Staging despliega por tag, comprueba readiness y archiva una referencia por digest. Producción recupera el digest de un build concreto de staging, solicita aprobación y despliega esa imagen sin reconstruirla. En caso de fallo, cancelación o timeout de bloque antes de validar el despliegue, se intenta restaurar la imagen local anterior del entorno afectado y comprobar su readiness. Si no había imagen anterior, se elimina el contenedor fallido. Los builds de staging seleccionados pueden conservarse y la limpieza de imágenes locales es opcional desde development.

Jenkins y SonarQube son servicios persistentes de Compose; los dos servicios Trivy se ejecutan bajo demanda y comparten la caché. El de código fuente no monta el socket Docker. Los contenedores de aplicación se gestionan desde el pipeline mediante Docker CLI y no forman parte del Compose de infraestructura. Se utiliza `pollSCM`, no un webhook de GitHub.

## 💡 Conceptos fundamentales de Jenkins

| Concepto | Descripción |
| --- | --- |
| Controller | Instancia que administra Jenkins, configura jobs, planifica ejecuciones y almacena resultados. |
| Job | Tarea configurada que Jenkins puede ejecutar. |
| Build | Una ejecución concreta de un job, identificada por un número y un resultado. |
| Pipeline | Flujo de trabajo automatizado formado por etapas y operaciones. |
| Stage | Etapa del pipeline, por ejemplo, checkout, build, test o deploy. |
| Step | Operación concreta que ejecuta Jenkins dentro de una etapa. |
| Agent / Node | Entorno donde se ejecutan las tareas. En el laboratorio se utiliza el nodo integrado del controller. |
| Executor | Unidad de ejecución de un nodo; determina su capacidad para ejecutar tareas simultáneas. |
| Workspace | Directorio de trabajo donde se descarga el código y se generan los resultados de compilación. |
| Artifact | Fichero producido por un build, por ejemplo, un JAR ejecutable. |
| Fingerprint | Huella MD5 de un fichero utilizada por Jenkins para su identificación y trazabilidad. No es un control de seguridad criptográfica. |
| Jenkinsfile | Fichero que permite definir y versionar un pipeline como código. |

### Tipos de jobs

| Tipo | Características |
| --- | --- |
| Freestyle Project | Configuración mediante interfaz gráfica de Jenkins. Utilizado en la primera etapa del laboratorio. |
| Pipeline | Flujo definido mediante código; permite utilizar un `Jenkinsfile` versionado. |
| Multibranch Pipeline | Descubrimiento de ramas de un repositorio y ejecución de sus Jenkinsfiles. Pendiente de practicar. |

## 🚀 Puesta en marcha

### Requisitos

- JDK 21 y Maven para trabajar y ejecutar los tests localmente.
- Docker y Docker Compose para levantar Jenkins y SonarQube.
- Git y acceso al repositorio de GitHub.
- Navegador web para acceder a la consola de Jenkins.

## ☕ Fase 1 — Aplicación backend

### 1.1. Clonar el repositorio

```bash
git clone https://github.com/rmarintech/jenkins-ci-cd-playground.git
cd jenkins-ci-cd-playground
```

Ejecutar los comandos desde la raíz de este repositorio, donde se encuentran `pom.xml` y `docker-compose.yml`. Si el proyecto se encuentra dentro de otra carpeta que también contiene un repositorio Git o un fichero Compose, comprobar el directorio de trabajo para no operar sobre el proyecto equivocado.

### 1.2. Ejecutar la aplicación localmente

```bash
mvn clean test
mvn spring-boot:run
```

| Método | Endpoint | Respuesta esperada |
| --- | --- | --- |
| GET | <http://localhost:8080/api/hello> | `Hello Jenkins!` |
| GET | <http://localhost:8080/actuator/health> | `{"status":"UP"}` |

El endpoint de Actuator se ha comprobado también en la aplicación ejecutada manualmente en Docker (puerto 8084). En los despliegues desde Jenkins, readiness se comprueba automáticamente en los contenedores de staging y producción.

## 🛠️ Fase 2 — Infraestructura Jenkins

### 2.1. Levantar Jenkins y SonarQube mediante Docker Compose (Trivy bajo demanda)

Configuración de referencia utilizada para el laboratorio (`docker-compose.yml`):

```yaml
services:
  jenkins:
    build:
      context: .
      dockerfile: Dockerfile.jenkins
    image: jenkins-playground:docker-cli
    container_name: jenkins
    group_add:
      - "0"
    ports:
      - "127.0.0.1:8083:8080"
    volumes:
      - jenkins_data:/var/jenkins_home
      - /var/run/docker.sock:/var/run/docker.sock
    restart: unless-stopped

  sonarqube:
    image: sonarqube:community
    container_name: sonarqube
    environment:
      SONAR_ES_BOOTSTRAP_CHECKS_DISABLE: "true"
    ports:
      - "127.0.0.1:9000:9000"
    volumes:
      - sonarqube_data:/opt/sonarqube/data
      - sonarqube_extensions:/opt/sonarqube/extensions
      - sonarqube_logs:/opt/sonarqube/logs
    restart: unless-stopped

  trivy:
    image: aquasec/trivy:0.77.0
    profiles:
      - tools
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - trivy_cache:/root/.cache/

  trivy-mysourcecode:
    # Análisis del código fuente sin acceso al Docker Engine
    image: aquasec/trivy:0.77.0
    profiles:
      - tools
    volumes:
      - trivy_cache:/root/.cache/

volumes:
  jenkins_data:
    name: jenkins-ci-cd-playground_jenkins_data
  sonarqube_data:
  sonarqube_extensions:
  sonarqube_logs:
  trivy_cache:
```

| Elemento | Función |
| --- | --- |
| `jenkins-playground:docker-cli` | Imagen personalizada basada en `jenkins/jenkins:lts-jdk21`, con Docker CLI, Buildx y Compose. |
| `Dockerfile.jenkins` | Receta de construcción de la imagen de Jenkins. |
| `/var/run/docker.sock` | Socket del motor Docker compartido; concede acceso de alto privilegio. |
| `group_add: "0"` | Grupo suplementario correspondiente al GID del socket observado en este equipo. |
| `127.0.0.1:8083:8080` | Publica Jenkins en el puerto 8083 del equipo local sin exponerlo a toda la red. |
| `/var/jenkins_home` | Directorio de datos de Jenkins dentro del contenedor. |
| `jenkins_data` | Volumen persistente para jobs, usuarios, plugins, herramientas e historial. |
| `restart: unless-stopped` | Política de reinicio del contenedor. |
| `sonarqube:community` | Imagen de SonarQube Community Build. |
| `127.0.0.1:9000:9000` | Publica SonarQube únicamente en el equipo local. |
| `sonarqube_data`, `sonarqube_extensions`, `sonarqube_logs` | Persistencia de datos, extensiones y logs de SonarQube. |
| `SONAR_ES_BOOTSTRAP_CHECKS_DISABLE` | Desactiva comprobaciones de arranque de Elasticsearch para el laboratorio local. |
| `trivy` / perfil `tools` | Análisis temporal de imágenes mediante el socket Docker. |
| `trivy-mysourcecode` / perfil `tools` | Análisis temporal del repositorio sin acceso al socket Docker. |
| `trivy_cache` | Volumen para reutilizar las bases de datos y la caché de Trivy. |

El nombre explícito del volumen corresponde al volumen comprobado durante el laboratorio. El fichero Compose definitivo del repositorio es la referencia para el arranque; este ejemplo documenta la configuración utilizada, no una inspección de la última revisión del fichero.

```bash
docker compose up -d --build
docker compose ps
```

| Servicio | URL desde el navegador | URL interna Docker |
| --- | --- | --- |
| Jenkins | <http://localhost:8083> | `http://jenkins:8080` |
| SonarQube | <http://localhost:9000> | `http://sonarqube:9000` |

Jenkins y SonarQube comparten la red por defecto de Compose. Trivy se invoca explícitamente mediante `docker compose run --rm trivy --version` sin reiniciar esos servicios. Para añadir SonarQube a una instalación existente sin recrear Jenkins: `docker compose up -d sonarqube`. Se utiliza H2 integrada, solo para el laboratorio; en producción se requiere una base de datos soportada y una configuración apropiada de Elasticsearch. Las etiquetas de imágenes no fijan una versión inmutable.

> [!IMPORTANT]
> No ejecutar `docker compose down -v` si se quiere conservar la configuración, historial y resultados de Jenkins y SonarQube. El fichero Compose define la infraestructura; los datos residen en los volúmenes persistentes.

### 2.2. Configuración inicial de Jenkins

En el primer arranque aparece la pantalla **Unlock Jenkins**. Recuperar la contraseña inicial mediante:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Introducir la contraseña en el navegador, seleccionar **Install suggested plugins**, crear un usuario administrador y establecer la URL de Jenkins en `http://localhost:8083/`.

No incluir la contraseña inicial ni las credenciales de administración en el repositorio.

### 2.3. Plugins

| Plugin | Finalidad |
| --- | --- |
| Git | Checkout del código y trazabilidad de commits. |
| Pipeline | Ejecución de pipelines y lectura de Jenkinsfiles. |
| JUnit | Publicación de resultados de tests. |
| Locale | Configuración del idioma de Jenkins. |
| GitHub | Integración con GitHub; los webhooks se abordarán más adelante. |
| Credentials Binding | Inyección temporal de secretos en las etapas del pipeline. |
| Credentials | Almacenamiento y gestión de credenciales. |
| Pipeline: Declarative | Sintaxis declarativa del Jenkinsfile. |
| Maven Integration | Integración de Maven en Freestyle Jobs. |
| Timestamper | Marcas temporales de los logs. |
| SonarQube Scanner for Jenkins | Conexión con SonarQube, `withSonarQubeEnv` y `waitForQualityGate`. |
| Copy Artifact | Recuperar `validated-staging-image.txt` de un build concreto de staging. |
| Pipeline Utility Steps | Leer los informes JSON de Trivy con `readJSON`, instalado para los Security Gates. |

Se ha utilizado la instalación de plugins sugeridos. Git, JUnit y la configuración de pipelines forman parte del entorno de trabajo del laboratorio; no se ha comprobado individualmente el inventario completo de plugins ni sus versiones. En la fase 5 se instaló explícitamente SonarQube Scanner desde **Manage Jenkins → Plugins → Available plugins** y se reinició Jenkins.

Para trabajar en inglés, instalar o habilitar el plugin **Locale**, acceder a **Manage Jenkins → Appearance**, establecer `en_US` y activar la opción de ignorar el idioma del navegador. La ubicación de esta configuración puede variar con la versión del plugin.

### 2.4. Configurar Maven

En el primer job se comprobó que la imagen de Jenkins ya disponía de Java y Git, pero no de `mvn` en el PATH.

Acceder a **Manage Jenkins → Tools → Maven installations → Add Maven**:

| Campo | Valor |
| --- | --- |
| Name | `Maven 3` (nombre exacto configurado) |
| Install automatically | Activado |
| Version | `3.9.16` |

Jenkins descarga la herramienta cuando un build la solicita. No es necesario instalar Maven manualmente dentro del contenedor.

Entorno de ejecución comprobado:

| Herramienta | Versión / valor |
| --- | --- |
| Java | OpenJDK Temurin 21.0.13.1 |
| Git | 2.47.3 |
| Maven | 3.9.16 |
| Sistema operativo | Linux (contenedor Docker sobre WSL2) |
| Usuario del sistema operativo | `jenkins` |

Maven quedó instalado en `/var/jenkins_home/tools/hudson.tasks.Maven_MavenInstallation/Maven_3`. El nombre del directorio puede estar normalizado y no debe confundirse con el nombre configurado en la interfaz de Jenkins. El nombre utilizado en un Jenkinsfile debe coincidir exactamente con el de **Manage Jenkins → Tools**.

## 🔧 Fase 3 — Freestyle Job

### 3.1. Crear el job

Desde el dashboard, seleccionar **New Item → Freestyle project** y utilizar el nombre:

```text
jenkins-playground-freestyle
```

En la primera ejecución se configuró únicamente un paso **Build Steps → Execute shell**:

```bash
echo "Hello Jenkins!"
whoami
pwd
java -version
git --version
```

Resultado: `Finished: SUCCESS`.

El job se ejecuta dentro del contenedor Linux, aunque el entorno de desarrollo sea Windows. En el log, `Running as SYSTEM` hace referencia a la identidad interna de Jenkins, mientras que `whoami` devuelve el usuario `jenkins` del sistema operativo. No significa que Jenkins se ejecute como root.

El workspace asignado al job es:

```text
/var/jenkins_home/workspace/jenkins-playground-freestyle
```

Al añadir inicialmente `mvn -version` al shell se obtuvo `mvn: not found`, y Jenkins marcó el build como `FAILURE`. Tras configurar Maven como herramienta gestionada, se añadió el paso **Invoke top-level Maven targets**, seleccionando dicha instalación y ejecutando `--version` correctamente.

### 3.2. Integración con GitHub (SCM)

En **Configure → Source Code Management → Git**:

| Campo | Valor |
| --- | --- |
| Repository URL | `https://github.com/rmarintech/jenkins-ci-cd-playground.git` |
| Credentials | None (repositorio público) |
| Branch Specifier | `*/main` |

Conservar el paso **Execute shell** y añadir, para comprobar el checkout:

```bash
echo "Workspace contents:"
ls -la

echo "Current Git commit:"
git log -1 --oneline
```

Se comprobó un fallo inicial de checkout al buscar la rama `master` en lugar de `main`. Tras corregir el Branch Specifier, Jenkins recuperó correctamente el código, incluyendo `pom.xml`, `src/` y los ficheros de Maven Wrapper.

### 3.3. Compilación, testing y empaquetado con Maven

En **Configure → Build Steps → Invoke top-level Maven targets**:

| Campo | Configuración final |
| --- | --- |
| Maven Version | Instalación Maven configurada en Jenkins |
| Goals | `clean package` |

Antes de llegar a la configuración final se ejecutó `clean test` para verificar la compilación y los tests.

| Comando | Compila | Ejecuta tests | Genera JAR |
| --- | :---: | :---: | :---: |
| `mvn clean compile` | ✅ | ❌ | ❌ |
| `mvn clean test` | ✅ | ✅ | ❌ |
| `mvn clean package` | ✅ | ✅ | ✅ |

La fase `clean` elimina los resultados anteriores. Maven ejecuta las fases previas del ciclo de vida necesarias para alcanzar `package`. Con la configuración habitual, un fallo en los tests interrumpe el build e impide llegar al empaquetado.

### 3.4. Publicación de informes JUnit

En **Configure → Post-build Actions → Publish JUnit test result report**:

| Campo | Valor |
| --- | --- |
| Test report XMLs | `target/surefire-reports/*.xml` |
| Allow empty results | Desactivado |

Maven Surefire ejecuta los tests y genera los informes XML. El plugin JUnit de Jenkins los interpreta para mostrar tests superados, fallidos, omitidos, duración y evolución entre builds.

Los informes se publican también cuando un test falla, lo que permite identificar el método afectado desde **Test Result**, sin depender exclusivamente del Console Output.

### 3.5. Archivado de artefactos y fingerprints

En **Configure → Post-build Actions → Archive the artifacts**:

| Campo | Valor |
| --- | --- |
| Files to archive | `target/*.jar` |
| Archive artifacts only if build is successful | Activado |
| Fingerprint all archived artifacts | Activado |

La compilación genera:

```text
target/
├── jenkins-ci-cd-playground-0.0.1-SNAPSHOT.jar
├── jenkins-ci-cd-playground-0.0.1-SNAPSHOT.jar.original
└── surefire-reports/
```

El plugin de Spring Boot reempaqueta el JAR principal con sus dependencias en `BOOT-INF/`, permitiendo ejecutarlo mediante `java -jar`. El fichero `.jar.original` corresponde al artefacto anterior al reempaquetado y no se incluye en el patrón `target/*.jar`.

| Workspace | Artefacto archivado |
| --- | --- |
| Directorio de trabajo de una ejecución. | Fichero conservado y asociado a un build concreto. |
| Su contenido puede cambiar con nuevos builds. | Puede descargarse desde Jenkins mientras se conserve. |
| `mvn clean` elimina el directorio `target/`. | No se elimina por ejecutar `mvn clean` en el workspace. |

Se ha comprobado la generación y el archivado del JAR, así como su fingerprint. Esta huella permite hacer un seguimiento del artefacto entre builds y jobs; será útil para la trazabilidad de futuros despliegues.

### 3.6. Testing y control de fallos

El proyecto contiene un test del contexto de Spring Boot y un test unitario del controlador REST:

```java
@Test
void shouldReturnHelloMessage() {
    HelloController controller = new HelloController();
    String response = controller.hello();
    assertEquals("Hello Jenkins!", response);
}
```

Resultado comprobado en Jenkins:

```text
Tests run: 2, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
Recording test results
Finished: SUCCESS
```

#### 3.6.1. 🔴 Simulación de un build fallido

Para comprobar que CI detecta regresiones, se modificó temporalmente la expectativa del test del controlador, provocando un fallo intencionado. Jenkins descargó el commit y publicó el fallo de `HelloControllerTest.shouldReturnHelloMessage` en JUnit (build #13).

Posteriormente se revirtió el cambio y se comprobó que el build volvía a estar en verde. Con la configuración de archivado utilizada, un build fallido no debe publicar un nuevo JAR como artefacto exitoso.

```mermaid
flowchart TD
    C[Checkout de GitHub] --> B[Compilación]
    B --> T[Ejecución de tests]
    T -->|Tests correctos| P[Empaquetado JAR]
    P --> A[Archivar artefacto y fingerprint]
    A --> S[Build SUCCESS]
    T -->|Test fallido| F[Build FAILURE]
    T -.-> R[Publicar informe JUnit]
    F -.-> R
    F --> G[Corregir código / nuevo commit]
    G --> C
```

#### 3.6.2. ✅ Pruebas realizadas

| Comprobación | Resultado |
| --- | --- |
| Aplicación Spring Boot y endpoint de salud | `UP` |
| Primer Freestyle Job: Java, Git y workspace | SUCCESS |
| Maven no disponible inicialmente en el shell | FAILURE detectado |
| Instalación automática de Maven y ejecución de `--version` | SUCCESS |
| Checkout con rama incorrecta `master` | FAILURE detectado |
| Checkout de `main` | SUCCESS |
| Compilación y ejecución de los dos tests | SUCCESS |
| Publicación de informes JUnit | 2 tests superados |
| Empaquetado Spring Boot | JAR ejecutable generado |
| Archivado del JAR y fingerprint | Comprobado |
| Fallo intencionado de un test (build #13) | 1 fallo publicado en JUnit |
| Reversión del cambio y nuevo build | SUCCESS |

#### 3.6.3. 🧭 Buenas prácticas de control de versiones

Durante el ejercicio de reversión se comprobó la importancia de mantener commits pequeños y específicos: un commit de prueba incluía también `docker-compose.yml`, por lo que su reversión eliminó ese fichero. La configuración de Jenkins se conservó en el volumen y el Compose se recuperó posteriormente.

Conviene separar cambios de infraestructura, código de aplicación, tests y pipelines. Antes de revertir un commit, revisar su contenido con `git show --stat <commit>`; antes de crear uno nuevo, comprobar los archivos seleccionados con `git diff --cached --name-only`. En los ejercicios de fallo intencionado, seleccionar únicamente el fichero de test afectado.

## 📜 Fase 4 — Pipeline as Code

El Freestyle Job permite aprender la mecánica de Jenkins, pero su configuración reside principalmente en la propia instancia de Jenkins. Un `Jenkinsfile` permite conservar la definición del pipeline junto al código, versionarla y revisar sus cambios mediante Git.

### 4.1. Configuración del Pipeline Job

Se ha creado un job independiente del Freestyle Job mediante **New Item → Pipeline**:

| Campo | Valor |
| --- | --- |
| Name | `jenkins-playground-pipeline` |
| Definition | Pipeline script from SCM |
| SCM | Git |
| Repository URL | `https://github.com/rmarintech/jenkins-ci-cd-playground.git` |
| Credentials | None (repositorio público) |
| Branch Specifier | `*/main` |
| Script Path | `Jenkinsfile` |
| Lightweight checkout | Activado |

El primer pipeline agrupaba compilación y tests en una etapa `Build and Test`. Tras comprobar su ejecución, se separaron las etapas y se añadieron nuevas directivas de forma incremental.

Con `Pipeline script from SCM`, Jenkins obtiene la definición del pipeline desde Git. El checkout del código de la aplicación se realiza automáticamente mediante el comportamiento predeterminado del Declarative Pipeline. Lightweight checkout permite recuperar inicialmente el `Jenkinsfile` sin necesitar un checkout completo para leerlo, cuando el SCM lo admite.

### 4.2. Compilación, testing y empaquetado

| Stage | Comando | Finalidad |
| --- | --- | --- |
| Compile | `mvn clean compile` | Limpiar los resultados anteriores y compilar. |
| Test | `mvn test` | Ejecutar los tests. |
| Package | `mvn package -DskipTests` | Generar el JAR sin repetir la ejecución de los tests. |

Las etapas se ejecutan secuencialmente. Si un comando devuelve un código de salida distinto de cero, el paso `sh` falla y las siguientes etapas normalmente se omiten. Maven puede volver a recorrer fases previas de su ciclo de vida; separar las etapas es una decisión didáctica para visualizar el pipeline en Jenkins.

### 4.3. Acciones posteriores a la ejecución (`post`)

Ejemplo inicial de la fase 4 (la implementación actual está en el [Jenkinsfile](./Jenkinsfile)):

```groovy
post {
    always {
        junit 'target/surefire-reports/*.xml'
    }
    success {
        archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
    }
}
```

| Condición | Finalidad |
| --- | --- |
| `always` | Ejecutar la acción independientemente del resultado del pipeline. |
| `success` | Ejecutar la acción cuando el resultado es exitoso. |
| `failure` | Ejecutar acciones específicas cuando el resultado es FAILURE. |
| `aborted` | Ejecutar acciones tras una interrupción o cancelación. |
| `unsuccessful` | Ejecutar acciones cuando el resultado no es SUCCESS; utilizado para rollback desde la fase 9. |
| `unstable` | Ejecutar acciones ante un build inestable (disponible, no configurada). |
| `cleanup` | Ejecutar tareas de limpieza después del resto de condiciones (disponible, no configurada). |

Se ha comprobado la publicación de resultados JUnit y el archivado del JAR con fingerprints desde el Declarative Pipeline. Si se produce un fallo antes de generar los informes XML, la acción `junit` también puede fallar por ausencia de ficheros; es una consideración para futuras mejoras del manejo de errores.

### 4.4. Opciones de ejecución (`options`)

```groovy
options {
    timestamps()
    timeout(time: 10, unit: 'MINUTES')
    disableConcurrentBuilds()
    buildDiscarder(logRotator(
        numToKeepStr: '10',
        artifactNumToKeepStr: '5'
    ))
}
```

| Opción | Finalidad |
| --- | --- |
| `timestamps()` | Añadir marcas temporales a los logs. |
| `timeout` | Interrumpir el pipeline si supera los 10 minutos de ejecución, incluida la espera de aprobación manual. |
| `disableConcurrentBuilds()` | Evitar ejecuciones simultáneas del mismo job; las nuevas ejecuciones esperan su turno. |
| `buildDiscarder` | Configurar la retención del historial y los artefactos. |
| `numToKeepStr: '10'` | Conservar normalmente los 10 builds más recientes. |
| `artifactNumToKeepStr: '5'` | Conservar normalmente los artefactos de los 5 builds más recientes. |

La retención puede respetar builds protegidos u otras excepciones de Jenkins. Se ha comprobado la aparición de timestamps en el Console Output; se ha verificado el timeout de un bloque y la protección selectiva de un build en la fase 9. No se ha forzado el timeout global de 10 minutos ni verificado la purga efectiva de builds protegidos o la cola de ejecuciones concurrentes.

### 4.5. Variables de entorno de Jenkins

La etapa `Build Information` muestra los metadatos de cada ejecución:

| Variable | Contenido |
| --- | --- |
| `env.BUILD_NUMBER` | Número del build. |
| `env.JOB_NAME` | Nombre del job. |
| `env.GIT_COMMIT` | Hash del commit recuperado mediante checkout. |
| `env.WORKSPACE` | Directorio de trabajo. |
| `env.NODE_NAME` | Nodo de ejecución (`built-in` en el laboratorio). |
| `env.BUILD_URL` | URL del build. |

Ejemplo comprobado en el build #6:

```text
Build number: 6
Job name: jenkins-playground-pipeline
Git commit: 26dc90ca5c32c4060f018f6201a6a3b09770779c
Workspace: /var/jenkins_home/workspace/jenkins-playground-pipeline
Node: built-in
Build URL: http://localhost:8083/job/jenkins-playground-pipeline/6/
```

### 4.6. Variables propias (`environment`)

```groovy
environment {
    APP_NAME = 'jenkins-ci-cd-playground'
    APP_VERSION = "1.0.${env.BUILD_NUMBER}"
}
```

`APP_VERSION` identifica cada ejecución mediante una versión derivada del número de build. No modifica la versión del `pom.xml` ni el nombre del JAR generado. En producción, el `APP_VERSION` del build no identifica la imagen desplegada: se utiliza `PROMOTED_IMAGE` por digest. Desde la fase 6 se utiliza para etiquetar imágenes Docker locales y publicadas en GHCR, facilitando la trazabilidad entre build, commit e imagen.

### 4.7. Pipelines parametrizados (`parameters`)

```groovy
parameters {
    choice(
        name: 'DEPLOY_ENV',
        choices: ['development', 'staging', 'production'],
        description: 'Select the deployment environment'
    )
}
```

Este es el ejemplo inicial. En la fase 7 se añadió `STAGING_BUILD_NUMBER` (string, vacío por defecto, `trim: true`) para seleccionar el build validado que se promociona. En la fase 9 se incorporaron `KEEP_STAGING_BUILD` (boolean, `false` por defecto) para proteger builds de staging exitosos y `LOCAL_IMAGE_CLEANUP` (choice: `none`, `dry-run`, `apply`, por defecto `none`). El parámetro de entorno se consulta mediante `params.DEPLOY_ENV`. Jenkins presenta el formulario **Build with Parameters**, que permite seleccionar el entorno al iniciar el build. El primer valor (`development`) es el predeterminado y se utiliza en las ejecuciones automáticas de este laboratorio.

Al introducir o modificar parámetros en el `Jenkinsfile`, una ejecución puede ser necesaria para actualizar la configuración del job y mostrar el nuevo formulario. Los cambios ordinarios de etapas no deberían requerir dos builds.

### 4.8. Ejecución condicional (`when`)

Ejemplo histórico de la fase 4; el despliegue actual se describe en la fase 7.

```groovy
stage('Deploy to Staging') {
    when {
        expression {
            params.DEPLOY_ENV == 'staging'
        }
    }
    steps {
        echo "Deploying ${env.APP_NAME}:${env.APP_VERSION} to staging"
    }
}
```

Se han comprobado ambos comportamientos: con `staging` se ejecuta la etapa; con `development` Jenkins muestra `Stage "Deploy to Staging" skipped due to when conditional`. Omitir una etapa mediante una condición no constituye un fallo.

### 4.9. Aprobación manual (`input`)

En la fase 4 la etapa de producción solicitaba aprobación antes de un despliegue simulado:

```groovy
stage('Deploy to Production') {
    when {
        expression {
            params.DEPLOY_ENV == 'production'
        }
    }
    steps {
        input message: 'Do you approve the production deployment?',
              ok: 'Deploy'
        echo "Deploying ${env.APP_NAME}:${env.APP_VERSION} to production"
    }
}
```

| Entorno seleccionado | Staging | Production |
| --- | --- | --- |
| `development` | Se omite | Se omite |
| `staging` | Se ejecuta | Se omite |
| `production` | Se omite | Solicita aprobación manual |

Se ha completado una ejecución de producción con `SUCCESS`. La aprobación se encuentra dentro de `steps`, por lo que solamente se solicita si se cumple `when`. El tiempo de espera cuenta dentro del timeout global. No se ha configurado una lista específica de aprobadores (`submitter`) ni se ha probado el rechazo manual.

> [!NOTE]
> Este ejemplo es histórico. Desde la fase 7, `production` sí despliega un contenedor local real por digest tras aprobación manual. Sigue pendiente restringir los aprobadores autorizados.

### 4.10. Ejecución paralela y gestión de fallos (`parallel`, `failFast`)

```groovy
stage('Quality Checks') {
    failFast true
    parallel {
        stage('Code Quality') {
            steps {
                echo 'Checking code quality...'
                sh 'sleep 3'
            }
        }
        stage('Security Scan') {
            steps {
                echo 'Scanning security vulnerabilities...'
                sh 'sleep 3'
            }
        }
    }
}
```

Se comprobó que las dos ramas comenzaban simultáneamente. Ambas utilizan el mismo nodo y workspace; paralelismo no implica necesariamente máquinas diferentes. En un pipeline real deben evitarse escrituras concurrentes incompatibles sobre los mismos ficheros.

`failFast true` solicita la interrupción de las demás ramas cuando una falla. Para practicarlo se modificó temporalmente `Code Quality` con `sleep 2` y `exit 1`, y `Security Scan` con `sleep 30`. El resultado observado fue:

```text
ERROR: script returned exit code 1
Finished: FAILURE
```

No se conservó el fragmento del log que confirmaría la interrupción anticipada de `Security Scan`. Después se restauraron ambos `sleep 3`, manteniendo `failFast true`, y se recuperó el estado `SUCCESS`.

Este ejemplo corresponde a la fase 4. En la fase 5 se sustituyó `Code Quality` por el análisis real de SonarQube; `Security Scan` fue inicialmente una simulación y se sustituyó en la sección 8.2 por `SourceCode Security Scan` real.

### 4.11. Gestión de credenciales (`Credentials`)

Jenkins permite almacenar secretos fuera del código fuente y referenciarlos por su ID. Entre los tipos de credenciales habituales se encuentran Secret text, Username with password, SSH Username with private key, Secret file y Certificate.

Para este laboratorio se creó una credencial ficticia en **Manage Jenkins → Credentials → System → Global credentials (unrestricted) → Add Credentials**:

| Campo | Valor |
| --- | --- |
| Kind | Secret text |
| Scope | Global |
| Secret | Valor ficticio introducido en la interfaz (no versionado) |
| ID | `demo-api-token` |
| Description | Demo API token for Jenkins playground |

La etapa `Credentials Demo` utiliza el plugin Credentials Binding:

```groovy
stage('Credentials Demo') {
    steps {
        withCredentials([
            string(credentialsId: 'demo-api-token', variable: 'API_TOKEN')
        ]) {
            sh '''
                if [ -n "$API_TOKEN" ]; then
                    echo "API token successfully loaded"
                else
                    exit 1
                fi
            '''
        }
    }
}
```

`withCredentials` inyecta el secreto temporalmente como variable de entorno dentro de su bloque. Las comillas simples triples evitan que Groovy interpole el valor; es el shell quien expande `$API_TOKEN`.

Resultado comprobado:

```text
Masking supported pattern matches of $API_TOKEN
+ [ -n **** ]
+ echo API token successfully loaded
API token successfully loaded
```

El enmascaramiento de Jenkins reduce exposiciones accidentales en los logs, pero no es una frontera de seguridad. No se deben imprimir secretos, permitir acceso a pipelines no confiables ni asumir que el enmascaramiento cubre todas las formas de exponerlos. La credencial de ejemplo debe crearse en cada instalación que ejecute este Jenkinsfile.

### 4.12. Automatización de builds (`triggers`)

```groovy
triggers {
    pollSCM('H/2 * * * *')
}
```

`pollSCM` consulta Git aproximadamente cada dos minutos y lanza un build cuando detecta cambios. `H` distribuye las consultas en función del job para evitar concentrarlas todas en el mismo instante.

| Mecanismo | Comportamiento |
| --- | --- |
| `pollSCM` | Consulta periódica al SCM y ejecución cuando hay cambios. |
| `cron` | Ejecución periódica aunque no haya cambios en Git. |
| `upstream` | Ejecución vinculada al resultado de otro job. |
| Webhook | Notificación enviada desde GitHub a Jenkins ante un evento. |

Se eligió `pollSCM` porque Jenkins está publicado en localhost y puede consultar GitHub sin que GitHub necesite acceder a la instancia local.

Procedimiento comprobado:

1. Versionar el bloque `triggers` y ejecutar el pipeline manualmente una vez para registrar el trigger.
2. Añadir un comentario al `Jenkinsfile`, realizar un commit y enviarlo a GitHub.
3. No iniciar ningún build manualmente. Jenkins detecta el cambio e inicia una ejecución automática.

Resultado confirmado: `Started by an SCM change`. Las consultas pueden revisarse desde **Polling Log**. Los builds automáticos utilizan `development` como valor predeterminado, por lo que no entran en las etapas de despliegue.

### 4.13. Flujo completo del pipeline actual

```mermaid
flowchart TD
    C[Checkout] --> I[Build Information y Credentials Demo]
    I --> D{DEPLOY_ENV}
    D -->|development o staging| B[Compile y Test]
    B --> Q{Quality Checks - parallel}
    Q --> CQ[Code Quality - SonarQube]
    Q --> SS[SourceCode Security Scan - Trivy fs]
    SS --> SA[Archivar trivy-mysourcecode-report.json]
    CQ --> G{Quality Gate}
    SA --> G
    G -->|OK| SG{SourceCode Security Gate}
    SG -->|OK| P[Package]
    G -->|ERROR| F[FAILURE]
    SG -->|Secretos o HIGH/CRITICAL| F
    P --> BI[Build Docker Image con pull]
    BI --> IS[Trivy Security Scan - image]
    IS --> IA[Archivar trivy-report.json]
    IA --> IG{Security Gate de imagen}
    IG -->|HIGH/CRITICAL| F
    IG -->|OK| PI[Push Docker Image - GHCR]
    PI --> E{Entorno}
    E -->|development| CL{LOCAL_IMAGE_CLEANUP}
    CL -->|none| OK[SUCCESS]
    CL -->|dry-run o apply| LC[Local Docker Image Cleanup]
    LC --> OK
    E -->|staging| ST[Deploy to Staging]
    ST --> S[Staging Smoke Test]
    S -->|OK| A[Archivar validated-staging-image.txt]
    A --> OK
    D -->|production| R[Retrieve Validated Staging Image]
    R --> VD{Digest válido}
    VD -->|No| F
    VD -->|Sí| AP{Aprobación manual}
    AP -->|Deploy| PR[Deploy to Production por digest]
    AP -->|Abort| AB[ABORTED]
    PR --> PS[Production Smoke Test]
    PS -->|OK| OK
    ST -->|FAILURE o ABORTED| RB[Rollback de staging si activado]
    S -->|FAILURE o ABORTED| RB
    PR -->|FAILURE o ABORTED| RP[Rollback de producción si activado]
    PS -->|FAILURE o ABORTED| RP
    RB --> NR[Resultado original no exitoso]
    RP --> NR
```

Las etapas de compilación, tests, calidad, seguridad, empaquetado, construcción y publicación se omiten en `production`: se promociona una imagen previamente validada. Los builds de `development` y `staging` publican JUnit en `post always` y archivan el JAR en `post success`. Los informes Trivy se archivan tras cada escaneo exitoso, antes del gate correspondiente; por ello se conservan también cuando el gate bloquea el build. Producción no genera estos artefactos.

Cada etapa ejecutable incluye un mensaje `echo` con su nombre y una breve explicación de su objetivo. El rollback se ejecuta en `post unsuccessful` cuando el indicador del entorno está activo; la recuperación no transforma el resultado original `FAILURE` o `ABORTED` en `SUCCESS`. El diagrama resume el flujo principal y no representa todos los posibles fallos de infraestructura.

### 4.14. Resultados y conceptos practicados

| Comprobación | Resultado |
| --- | --- |
| Pipeline as Code desde GitHub | ✅ SUCCESS |
| Compilación, tests y empaquetado separados | ✅ SUCCESS |
| Informes JUnit, artefactos y fingerprints | ✅ Comprobados |
| Timestamps | ✅ Comprobados |
| Timeout, exclusión de builds concurrentes y retención | ✅ Configurados; timeout de bloque y protección de build comprobados en 9 |
| Variables de Jenkins y variables propias | ✅ Comprobadas |
| Parámetros de ejecución | ✅ Selección de `staging` comprobada |
| Ejecución condicional | ✅ Etapa ejecutada y omitida según el parámetro |
| Aprobación manual de producción (inicialmente simulada, después real en el laboratorio) | ✅ SUCCESS |
| Ejecución paralela | ✅ Inicio simultáneo comprobado |
| `failFast` y fallo intencionado | ✅ FAILURE observado; interrupción anticipada no confirmada en el log conservado |
| Restauración después del fallo | ✅ SUCCESS |
| Inyección y enmascaramiento de credenciales | ✅ Comprobados |
| Automatización mediante `pollSCM` | ✅ Build iniciado por cambio en SCM |

## 🔍 Fase 5 — Calidad del código: SonarQube y JaCoCo

Esta fase convierte el control de calidad simulado en un análisis estático real y condiciona el empaquetado al resultado del Quality Gate. El último build comunicado terminó con `SUCCESS` y cobertura del 100 %.

### 5.1. Responsabilidades de las herramientas

| Herramienta / concepto | Finalidad |
| --- | --- |
| JUnit | Ejecutar y verificar los tests. |
| Maven Surefire | Ejecutar los tests durante el ciclo Maven y generar informes JUnit XML. |
| JaCoCo | Medir el código ejecutado durante los tests y generar el informe de cobertura. |
| SonarScanner for Maven | Analizar el código y enviar resultados e informes al servidor SonarQube. |
| SonarQube | Procesar los resultados, presentar métricas e issues y evaluar el Quality Gate. |
| Quality Profile | Seleccionar las reglas activas de análisis para un lenguaje. |
| Quality Rule | Definir un problema concreto que el analizador puede detectar. |
| Issue | Incidencia identificada al aplicar una regla al código. |
| Quality Gate | Definir condiciones de aceptación sobre los resultados del análisis. |
| Jenkins | Orquestar los pasos e impedir que el pipeline continúe si no se supera el Quality Gate. |

SonarQube no ejecuta los tests ni calcula por sí mismo la cobertura Java: importa el informe generado por JaCoCo. El análisis estático tampoco sustituye una auditoría de seguridad ni un análisis específico de dependencias vulnerables.

### 5.2. Instalación y creación del proyecto

Se añadió el servicio `sonarqube` al Docker Compose existente, manteniendo la configuración y el volumen de Jenkins. La imagen `sonarqube:community` utiliza H2 integrada en este laboratorio.

```bash
docker compose up -d sonarqube
docker compose ps
```

Acceder a <http://localhost:9000>, iniciar sesión inicialmente con `admin` / `admin` y cambiar la contraseña. Crear un proyecto local en SonarQube:

| Campo | Valor |
| --- | --- |
| Project display name | `Jenkins CI/CD Playground` |
| Project key | `jenkins-ci-cd-playground` |
| Main branch | `main` |
| New Code Definition | Follows the instance’s default (`Previous version`) |
| Analysis Method | With Jenkins |
| DevOps platform | GitHub |
| Tipo de proyecto | Maven |

Se distingue entre **Overall Code** (todo el código analizado) y **New Code** (código nuevo o modificado respecto a la referencia configurada). `Previous version` utiliza la versión del proyecto como referencia, no cada commit de Git. La versión mostrada por el primer análisis era `0.0.1-SNAPSHOT`; `APP_VERSION` de Jenkins sigue siendo independiente de la versión Maven.

No se necesita crear otro Pipeline Job ni configurar el webhook de GitHub sugerido por el asistente: el job existente ya usa `pollSCM`.

### 5.3. Plugin, token y conexión con Jenkins

Instalar **SonarQube Scanner for Jenkins** desde **Manage Jenkins → Plugins → Available plugins** y reiniciar Jenkins. El asistente de SonarQube solicitaba una versión 2.11 o posterior; no se ha registrado la versión concreta instalada.

En SonarQube, acceder a **My Account → Security → Generate Tokens**:

| Campo | Configuración del ejercicio |
| --- | --- |
| Name | `jenkins-sonarqube-token` |
| Type | Project Analysis Token |
| Project | Jenkins CI/CD Playground |
| Expires in | 90 días (valor propuesto durante la configuración) |

Copiar el token en el momento de generarlo y guardarlo en **Manage Jenkins → Credentials → System → Global credentials (unrestricted) → Add Credentials**:

| Campo | Valor |
| --- | --- |
| Kind | Secret text |
| Scope | Global |
| ID | `sonarqube-token` |
| Description | SonarQube project analysis token |
| Secret | Token de SonarQube, no versionado |

En **Manage Jenkins → System → SonarQube installations**, añadir la instalación:

| Campo | Valor |
| --- | --- |
| Name | `SonarQube` |
| Server URL | `http://sonarqube:9000` |
| Server authentication token | Credencial `sonarqube-token` |

Jenkins y SonarQube se comunican mediante el DNS interno de Docker Compose. Desde Jenkins, `localhost` apunta al propio contenedor Jenkins, por lo que no se debe utilizar `http://localhost:9000` como URL del servidor. La URL global de Jenkins se conserva en `http://localhost:8083/` para acceder desde Windows.

El token de proyecto limita su uso al análisis del proyecto autorizado. Debe renovarse antes de expirar y no debe aparecer en el `Jenkinsfile`, `pom.xml`, logs ni commits.

### 5.4. Análisis estático real desde el Jenkinsfile

Dentro de `Quality Checks`, sustituir la rama simulada `Code Quality` por:

```groovy
stage('Code Quality') {
    steps {
        withSonarQubeEnv('SonarQube') {
            sh '''
                mvn org.sonarsource.scanner.maven:sonar-maven-plugin:5.5.0.6356:sonar \
                    -Dsonar.projectKey=jenkins-ci-cd-playground
            '''
        }
    }
}
```

- `withSonarQubeEnv` proporciona al scanner la configuración y las credenciales gestionadas por Jenkins y vincula la tarea de análisis al build.
- El plugin Maven se solicita mediante sus coordenadas completas y una versión fija. No se necesita instalar SonarScanner CLI ni añadir este plugin al `pom.xml`.
- Se ejecuta después de `Compile` y `Test`, con las clases compiladas y, posteriormente, el informe XML de JaCoCo disponibles.
- En esta fase histórica la rama paralela `Security Scan` conservaba `sleep 3`; posteriormente se sustituyó por Trivy Filesystem (sección 8.2).

El build #23 terminó correctamente y mostró el indicador **Analyzed by SonarQube**. El primer dashboard presentó los siguientes resultados:

| Métrica | Primer análisis |
| --- | --- |
| Líneas de código | 79 |
| Issues | 0 |
| Security issues | 0 |
| Reliability issues | 0 |
| Maintainability issues | 0 |
| Duplications | 0,0 % |
| Coverage | 0,0 % (todavía sin informe JaCoCo) |
| Quality Gate | Passed |

La cobertura del 0 % no implicaba que los tests no se ejecutasen; faltaba un informe de cobertura. Un Quality Gate en verde significa que las condiciones aplicables se cumplen, no que el código esté libre de defectos.

### 5.5. Webhook interno SonarQube → Jenkins

El plugin necesita asociar la tarea de análisis con el resultado del Quality Gate. En **Project Settings → Webhooks → Create** se configuró:

| Campo | Valor |
| --- | --- |
| Name | `Jenkins Quality Gate` |
| URL | `http://jenkins:8080/sonarqube-webhook/` |
| Secret | Sin configurar en este laboratorio local |

La barra final de la URL es necesaria. Este webhook notifica resultados de SonarQube; no es el webhook de GitHub que iniciaría builds.

#### Incidencia: validación de direcciones privadas

SonarQube rechazó inicialmente la URL con el mensaje `Invalid URL` debido a la validación de webhooks hacia redes privadas. Se mantuvo la validación activa y se utilizó el ajuste global **Allowed addresses**, propiedad `sonar.validateWebhooks.allowedAddresses`, para autorizar la IP privada del contenedor Jenkins.

Para obtener la dirección desde PowerShell:

```powershell
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' jenkins
```

En una instalación con varias redes, identificar específicamente la IP de la red compartida con SonarQube. La IP concreta no se documenta como constante: Docker puede reasignarla al recrear el contenedor. Si cambia, actualizar la excepción. `127.0.0.1` dentro de SonarQube no identifica a Jenkins.

El ajuste se localizó buscando `webhook` en **Administration → Configuration → General Settings**; su categoría puede variar con la versión. No fue necesario deshabilitar globalmente la validación ni exponer Jenkins a Internet.

> [!IMPORTANT]
> En un entorno real, proteger la comunicación, restringir las direcciones permitidas y configurar un secreto de webhook compartido entre SonarQube y Jenkins. La configuración actual no incluye firma del webhook mediante secreto.

### 5.6. Quality Gate obligatorio antes del empaquetado

Añadir la etapa después de `Quality Checks` y antes de `Package`:

```groovy
stage('Quality Gate') {
    steps {
        timeout(time: 5, unit: 'MINUTES') {
            waitForQualityGate abortPipeline: true
        }
    }
}
```

`waitForQualityGate` comprueba el estado de la tarea de SonarQube y, si aún está pendiente, espera la notificación del webhook. `abortPipeline: true` interrumpe el flujo si no se supera el Quality Gate. El timeout local de 5 minutos está sujeto al timeout global de 10 minutos. Como el pipeline usa `agent any` a nivel global, el nodo permanece asignado durante el flujo; más adelante puede optimizarse el uso de agentes.

```mermaid
sequenceDiagram
    participant J as Jenkins
    participant M as SonarScanner for Maven
    participant S as SonarQube
    J->>M: Ejecutar análisis tras los tests
    M->>S: Enviar informe de análisis
    S-->>M: Identificador de tarea
    M-->>J: Tarea asociada al build
    J->>S: Consultar estado del Quality Gate
    opt Tarea aún pendiente
        S-->>J: Webhook con resultado
    end
    alt Quality Gate OK
        J->>J: Continuar con Package
    else Quality Gate ERROR
        J->>J: Interrumpir pipeline
    end
```

Resultado positivo observado:

```text
SonarQube task ... completed. Quality gate is 'OK'
```

Este log confirma que Jenkins obtuvo el resultado del Quality Gate. No permite distinguir por sí solo si lo recibió por el webhook o por la consulta inicial; la creación del webhook está comprobada, pero no se ha conservado un registro de entrega HTTP independiente.

### 5.7. Quality Gate personalizado y fallo controlado

En el menú **Quality Gates** se creó `Playground Quality Gate`, conservando las condiciones recomendadas del perfil de gate inicial y añadiendo una condición para el conjunto del código. Se asoció exclusivamente al proyecto del laboratorio, sin modificar el Quality Gate integrado `Sonar way`.

| Scope | Metric | Operator | Value |
| --- | --- | --- | --- |
| Overall Code | Coverage | is less than | 80 % |

La condición expresa cuándo falla el gate: si la cobertura es inferior al 80 %. Se lanzó un build manual con `development` y se confirmó que Jenkins bloqueó el pipeline:

```text
ERROR: Pipeline aborted due to quality gate failure: ERROR
```

El cambio de política se realiza en SonarQube; no requiere cambios en el código ni en Git. La configuración del gate, del proyecto y del webhook se conserva en el servidor SonarQube.

### 5.8. Generación de cobertura mediante JaCoCo

Se añadió el siguiente plugin a `<build>` → `<plugins>` de `pom.xml`, conservando los plugins existentes:

```xml
<plugin>
    <groupId>org.jacoco</groupId>
    <artifactId>jacoco-maven-plugin</artifactId>
    <version>0.8.13</version>
    <executions>
        <execution>
            <id>prepare-agent</id>
            <goals>
                <goal>prepare-agent</goal>
            </goals>
        </execution>
        <execution>
            <id>generate-report</id>
            <phase>test</phase>
            <goals>
                <goal>report</goal>
            </goals>
        </execution>
    </executions>
</plugin>
```

`prepare-agent` configura la instrumentación y `report` genera el informe al ejecutar la fase `test`. En este pipeline se genera antes del análisis de SonarQube, sin modificar los comandos Maven del Jenkinsfile.

```bash
mvn clean test
```

Archivos generados por JaCoCo:

```text
target/
├── jacoco.exec
└── site/jacoco/
    ├── index.html
    ├── jacoco.xml
    └── jacoco.csv
```

El informe HTML puede consultarse localmente en `target/site/jacoco/index.html`. SonarScanner for Maven detecta el XML en la ruta estándar `target/site/jacoco/jacoco.xml`. No hace falta configurar `sonar.coverage.jacoco.xmlReportPaths` mientras se mantenga esa ubicación.

Tras el primer análisis con JaCoCo, SonarQube mostró una cobertura real del 60 %, inferior al mínimo del 80 %. El Quality Gate continuaba fallando.

### 5.9. Mejorar los tests y recuperar el estado SUCCESS

El desglose de cobertura mostró cinco líneas evaluables, tres cubiertas y dos pendientes en `JenkinsCiCdPlaygroundApplication.java`. El test del contexto iniciaba Spring Boot, pero no ejecutaba necesariamente el método `main`.

Se adaptó el test existente para arrancar la aplicación mediante dicho método:

```java
@SpringBootTest(useMainMethod = SpringBootTest.UseMainMethod.ALWAYS)
class JenkinsCiCdPlaygroundApplicationTests {

    @Test
    void contextLoads() {
    }
}
```

Con `UseMainMethod.ALWAYS`, Spring Boot utiliza el método `main` para inicializar el contexto del test. Después del cambio, el usuario comprobó el 100 % de cobertura y `SUCCESS`.

| Momento | Líneas cubiertas | Cobertura SonarQube | Quality Gate | Pipeline |
| --- | --- | --- | --- | --- |
| Primer análisis, sin JaCoCo | Sin informe | 0 % | Passed con gate inicial | SUCCESS |
| Gate personalizado, sin JaCoCo | Sin informe | 0 % | ERROR | Interrumpido |
| JaCoCo con tests iniciales | 3/5 | 60 % | ERROR | No supera el gate |
| JaCoCo con test de arranque mejorado | 5/5 | 100 % | OK | SUCCESS |

El umbral del 80 % se mantuvo intacto. No se excluyeron clases del análisis ni se redujeron las exigencias para recuperar el build. El 100 % corresponde a la cobertura de este proyecto pequeño; no garantiza la ausencia de errores ni equivale a cubrir todos los escenarios funcionales.

### 5.10. Quality Profiles y reglas de Java

En **Quality Profiles**, filtrando por Java, se observaron los perfiles integrados de la versión instalada:

| Quality Profile | Reglas activas observadas | Uso |
| --- | ---: | --- |
| Sonar way core | 263 | Predeterminado y utilizado en el laboratorio |
| Sonar way extended | 326 | No utilizado |
| Sonar way comprehensive | 608 | No utilizado |
| Sonar agentic AI | 463 | No utilizado |

Los números pueden variar con actualizaciones. Los perfiles `Built-in` son mantenidos por SonarQube. Para personalizar reglas se puede crear un perfil propio a partir de uno existente. En este laboratorio se ha mantenido `Sonar way core`; no se ha creado un Quality Profile personalizado.

Al pulsar el número de reglas activas se accede al catálogo, con descripción, clasificación, severidad y ejemplos de código. La selección de reglas (**Quality Profile**) es independiente de las condiciones de aceptación de métricas (**Quality Gate**).

### 5.11. Resultados y estado de la fase

| Comprobación | Estado |
| --- | --- |
| SonarQube mediante Docker Compose y red compartida | ✅ Operativo |
| Plugin de Jenkins y token de proyecto | ✅ Configurados y análisis autenticado |
| SonarScanner for Maven | ✅ Primer análisis confirmado en build #23 |
| Quality Profile de Java | ✅ Revisado; Sonar way core |
| Webhook interno y excepción de IP privada | ✅ Configurados; entrega HTTP independiente no verificada |
| Quality Gate OK | ✅ Confirmado en Jenkins |
| Quality Gate personalizado: cobertura mínima 80 % | ✅ Creado y asignado al proyecto |
| Bloqueo del pipeline ante Quality Gate ERROR | ✅ Confirmado |
| Integración de JaCoCo | ✅ Cobertura importada en SonarQube |
| Mejora de cobertura del 60 % al 100 % | ✅ Comprobada |
| Último estado comunicado del pipeline | ✅ SUCCESS |
| Escaneo independiente de dependencias vulnerables | ✅ Integrado posteriormente mediante Trivy Image (sección 8.1) |
| Despliegue real | ✅ Implementado posteriormente en la fase 7 |

## 🐳 Fase 6 — Contenerización y distribución

En esta fase se ha transformado el JAR en una imagen Docker ejecutable, preparado Jenkins para construir imágenes usando Docker Desktop y automatizado su publicación en un registry remoto. El paquete privado de GHCR y su descarga autenticada se han comprobado. Los despliegues de staging y producción, la promoción por digest, los smoke tests y el rollback se desarrollan en la fase 7.

### 6.1. Dockerfile de la aplicación

En la raíz del repositorio se creó `Dockerfile`. Esta es la configuración funcional actual, incluyendo las mejoras de la fase 8 (secciones 8.1 y 8.2) (comentarios resumidos):

```dockerfile
# Imagen base con Java 21 JRE
FROM eclipse-temurin:21-jre-noble

# Actualizar paquetes del sistema operativo y eliminar índices APT
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar el JAR generado por Maven
COPY target/*.jar app.jar

EXPOSE 8080

# Ejecutar sin privilegios de root
USER 10001

# Comprobar liveness de la aplicación periódicamente
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD curl --fail --silent http://127.0.0.1:8080/actuator/health/liveness || exit 1

ENTRYPOINT ["java", "-jar", "app.jar"]
```

| Instrucción | Finalidad |
| --- | --- |
| `FROM` | Imagen base con Java 21 JRE, suficiente para ejecutar el JAR. |
| `RUN` | Actualiza los paquetes APT y elimina los índices. |
| `WORKDIR` | Directorio de trabajo `/app`. |
| `COPY` | Copia el JAR ya empaquetado por Maven desde el contexto de construcción. |
| `EXPOSE` | Documenta el puerto 8080; no lo publica en el host. |
| `USER` | Ejecuta el proceso con UID 10001, no como root. |
| `HEALTHCHECK` | Comprueba liveness dentro del contenedor. |
| `ENTRYPOINT` | Ejecuta la aplicación Spring Boot en formato exec. |

No se necesita compilar dentro de la imagen: Maven ya genera el artefacto antes de `docker build`. Los comentarios en Dockerfile empiezan con `#` en una línea propia. El patrón `target/*.jar` presupone un único JAR ejecutable coincidente.

### 6.2. Construcción y ejecución manual

Desde la raíz del proyecto:

```bash
mvn clean package
docker build -t jenkins-ci-cd-playground:1.0.0 .
docker images jenkins-ci-cd-playground
```

El punto indica el contexto de construcción. `-t` asigna nombre y etiqueta. La salida `unpacking to docker.io/library/jenkins-ci-cd-playground:1.0.0` identifica una imagen local con nombre normalizado: no implica que se haya publicado en Docker Hub.

```bash
docker run -d --name jenkins-playground-app -p 127.0.0.1:8084:8080 jenkins-ci-cd-playground:1.0.0
docker logs -f jenkins-playground-app
```

| Comprobación | Resultado observado |
| --- | --- |
| GET <http://localhost:8084/api/hello> | `Hello Jenkins!` |
| GET <http://localhost:8084/actuator/health> | `{"groups":["liveness","readiness"],"status":"UP"}` |

Se comprobó que la aplicación se ejecuta de forma independiente, sin Maven ni JDK dentro del contenedor. Estas comprobaciones iniciales fueron manuales; los smoke tests automatizados se incorporaron posteriormente. El servicio de aplicación no se añadió al Compose de infraestructura.

### 6.3. Imagen personalizada de Jenkins

El contenedor Jenkins original no estaba preparado para ejecutar comandos Docker. Se creó `Dockerfile.jenkins` para añadir el cliente Docker y Buildx a la imagen oficial. Posteriormente se incorporaron Compose CLI, `USER jenkins` explícito y HEALTHCHECK. Configuración funcional actual:

```dockerfile
FROM jenkins/jenkins:lts-jdk21

COPY --from=docker:cli /usr/local/bin/docker /usr/local/bin/docker

COPY --from=docker:cli /usr/local/libexec/docker/cli-plugins/docker-buildx /usr/local/libexec/docker/cli-plugins/docker-buildx
COPY --from=docker:cli /usr/local/libexec/docker/cli-plugins/docker-compose /usr/local/libexec/docker/cli-plugins/docker-compose

USER jenkins

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
    CMD curl --fail --silent --output /dev/null http://127.0.0.1:8080/login || exit 1
```

| Fichero | Responsabilidad |
| --- | --- |
| `Dockerfile` | Construir la imagen de la aplicación Spring Boot. |
| `Dockerfile.jenkins` | Construir la imagen del controller Jenkins con Docker CLI, Buildx y Compose. |
| `docker-compose.yml` | Definir los servicios de infraestructura, sus volúmenes, puertos y permisos. |
| `Jenkinsfile` | Orquestar CI, análisis, construcción y publicación de la aplicación. |

Se modificó el servicio `jenkins` de Compose para usar `build.context: .`, `build.dockerfile: Dockerfile.jenkins` e `image: jenkins-playground:docker-cli`, conservando el servicio SonarQube y los volúmenes existentes. La configuración completa de Compose se muestra en **Puesta en marcha**.

```bash
docker compose build jenkins
```

Resultado observado: `unpacking to docker.io/library/jenkins-playground:docker-cli`. Construir la nueva imagen no recrea el contenedor existente. Los plugins, jobs, credenciales, herramientas e historial se conservan en `jenkins_data`, no en la capa de imagen.

### 6.4. Docker CLI, Engine y socket: Docker outside of Docker

| Componente | Responsabilidad |
| --- | --- |
| Docker CLI | Cliente que envía instrucciones al motor. |
| Docker Buildx | Cliente de construcción basado en BuildKit. |
| Docker Engine | Construye imágenes y administra contenedores, redes y volúmenes. |
| Docker socket | Canal de comunicación con el motor, `/var/run/docker.sock`. |

Se reutiliza el motor existente de Docker Desktop en lugar de ejecutar un segundo daemon dentro de Jenkins. Este patrón se conoce como **Docker outside of Docker (DooD)**, a diferencia de Docker in Docker (DinD).

```mermaid
flowchart TD
    PS[PowerShell / Docker Desktop] --> E[Docker Engine compartido]
    subgraph J[Contenedor Jenkins]
        P[Jenkinsfile: docker build] --> C[Docker CLI, Buildx y Compose]
    end
    C --> S[/var/run/docker.sock/]
    S --> E
    E --> I[Almacén común de imágenes]
    E --> R[Contenedores en ejecución]
```

Antes de recrear Jenkins se consultó el GID del socket con un contenedor temporal:

```powershell
docker compose run --rm --no-deps -v /var/run/docker.sock:/var/run/docker.sock --entrypoint stat jenkins -c '%g' /var/run/docker.sock
```

Resultado observado: `0`. Se añadió el grupo suplementario `"0"` y el montaje del socket al servicio Jenkins:

```yaml
group_add:
  - "0"
volumes:
  - jenkins_data:/var/jenkins_home
  - /var/run/docker.sock:/var/run/docker.sock
```

El usuario del contenedor continúa siendo el definido por la imagen Jenkins; no se configura `user: root`. El GID es específico del entorno y debe comprobarse en otras instalaciones. Se recreó únicamente Jenkins conservando el volumen:

```bash
docker compose up -d --no-deps jenkins
docker exec jenkins id
docker exec jenkins docker version
```

Las secciones `Client` y `Server` de `docker version` permiten verificar la comunicación con el motor. No se conserva su salida exacta; la posterior construcción desde el pipeline confirma el acceso efectivo. Al recrear Jenkins, comprobar su IP y actualizar **Allowed addresses** de SonarQube si cambia. El éxito de builds posteriores confirma que el control de calidad sigue funcionando, aunque no se ha registrado nuevamente la IP ni una entrega HTTP del webhook.

> [!WARNING]
> Montar el socket concede acceso de muy alto privilegio al Docker Engine. Mantener el UID de Jenkins distinto de root no elimina este riesgo. Esta configuración está pensada para un laboratorio local con código confiable; en producción se recomienda aislar los agentes de construcción y limitar su acceso al motor.

### 6.5. Construcción automática y versionado

Después de `Package` se incorporó la etapa:

```groovy
stage('Build Docker Image') {
    steps {
        sh 'docker build --pull -t "$APP_NAME:$APP_VERSION" .'
    }
}
```

Se reutilizan las variables `APP_NAME = 'jenkins-ci-cd-playground'` y `APP_VERSION = "1.0.${env.BUILD_NUMBER}"`. Para el build #32 se genera `jenkins-ci-cd-playground:1.0.32`. La versión del JAR Maven no cambia. El Quality Gate y el SourceCode Security Gate se ejecutan antes del empaquetado. `--pull` solicita una versión actualizada de la imagen base; se añadió durante la corrección de vulnerabilidades. No garantiza por sí solo paquetes corregidos ni una reconstrucción sin caché.

Resultados observados desde PowerShell:

| Imagen | ID observado | Origen |
| --- | --- | --- |
| `jenkins-ci-cd-playground:1.0.0` | `895af7a8e992` | Construcción manual, en uso por el contenedor de prueba. |
| `jenkins-ci-cd-playground:1.0.32` | `2eaa94f5ec17` | Construcción automática, build #32. |
| `jenkins-ci-cd-playground:1.0.33` | No registrado | Construcción automática, build #33, visible en Docker Desktop. |

### 6.6. Diferencia entre imagen, contenedor y Compose

Una imagen es la plantilla de ejecución; un contenedor es una instancia creada a partir de ella. `docker build` genera una imagen, pero no inicia ni actualiza contenedores. El contenedor `jenkins-playground-app` sigue utilizando `1.0.0` aunque existan `1.0.32` y `1.0.33`.

| Operación | Construye imagen | Arranca contenedor |
| --- | --- | --- |
| `docker build` | Sí | No |
| `docker run` | No (puede descargarla si falta) | Sí |
| `docker compose up --build` | Para servicios con `build` | Sí |
| Etapa `Build Docker Image` de Jenkins | Sí | No |

En Docker Desktop, **Images** muestra las imágenes disponibles y **Containers** los contenedores creados y la imagen que utilizan. El Compose actual define Jenkins y SonarQube, no Spring Boot; por tanto, un `docker compose up` no despliega la aplicación. El motor y el almacén de imágenes son compartidos entre Jenkins y Windows.

### 6.7. GitHub Container Registry (GHCR) y autenticación

GHCR permite distribuir la imagen sin compartir el código fuente ni recompilar en el destino. Se utiliza el namespace `ghcr.io/rmarintech/jenkins-ci-cd-playground`.

Se generó un **personal access token (classic)** de GitHub con permiso `write:packages` (nombre propuesto `jenkins-ghcr-token`, expiración propuesta de 90 días). No se requiere `delete:packages` para publicar. No se registra el valor del token ni se confirma su fecha exacta de expiración.

En **Manage Jenkins → Credentials → System → Global credentials (unrestricted) → Add Credentials** se creó:

| Campo | Valor |
| --- | --- |
| Kind | Username with password |
| Scope | Global |
| Username | `rmarintech` |
| Password | PAT de GitHub, no versionado |
| ID | `ghcr-credentials` |
| Description | GitHub Container Registry credentials |

Credenciales utilizadas por el pipeline:

| ID | Tipo | Uso |
| --- | --- | --- |
| `demo-api-token` | Secret text | Demostración de inyección de secretos. |
| `sonarqube-token` | Secret text | Autenticación del análisis SonarQube. |
| `ghcr-credentials` | Username with password | Autenticación y publicación Docker en GHCR. |

### 6.8. Publicación automática desde el Jenkinsfile

Después de construir y validar la imagen se añadió `Push Docker Image`. Ejemplo histórico anterior al aislamiento de credenciales de la sección 9.5:

```groovy
stage('Push Docker Image') {
    steps {
        withCredentials([
            usernamePassword(
                credentialsId: 'ghcr-credentials',
                usernameVariable: 'GHCR_USER',
                passwordVariable: 'GHCR_TOKEN'
            )
        ]) {
            sh '''
                echo "$GHCR_TOKEN" | docker login ghcr.io -u "$GHCR_USER" --password-stdin
                docker tag "$APP_NAME:$APP_VERSION" "ghcr.io/rmarintech/$APP_NAME:$APP_VERSION"
                docker push "ghcr.io/rmarintech/$APP_NAME:$APP_VERSION"
                docker logout ghcr.io
            '''
        }
    }
}
```

| Comando | Función |
| --- | --- |
| `docker login` | Autenticar el cliente ante GHCR. |
| `docker tag` | Añadir una referencia con registry, namespace, nombre y versión; no reconstruye ni copia las capas. |
| `docker push` | Publicar la imagen y sus capas en el registry remoto. |
| `docker logout` | Retirar la autenticación local del cliente para ese registry. |

`usernamePassword` inyecta ambas variables dentro de `withCredentials`. Las comillas simples triples del script Groovy evitan la interpolación de Groovy; el shell expande `"$GHCR_TOKEN"`. En shell, `'$GHCR_TOKEN'` se imprime literalmente, mientras que `"$GHCR_TOKEN"` se expande. El pipe entrega el token a `docker login --password-stdin` sin mostrarlo deliberadamente ni pasarlo como argumento. Jenkins intenta enmascarar secretos en los logs, pero no garantiza su protección absoluta.

En la sección 9.5 se incorporó `set +x`, `printf`, un directorio `DOCKER_CONFIG` temporal y `trap cleanup EXIT` tanto en push como en pull. La función de limpieza intenta `docker logout` y elimina el directorio temporal. Véase la sección 9.5 para la configuración actual. Esto reduce la persistencia de secretos, pero no garantiza la limpieza ante `SIGKILL` ni ante fallos de un gestor de credenciales externo. Para despliegues, preferir una credencial de lectura independiente de la de publicación.

```mermaid
sequenceDiagram
    participant J as Jenkins
    participant D as Docker Engine
    participant G as GHCR privado
    J->>D: docker build (APP_NAME:APP_VERSION)
    J->>G: docker login con PAT
    J->>D: docker tag con referencia GHCR
    J->>G: docker push de la imagen
    G-->>J: Confirmación de publicación
    J->>J: cleanup (logout y eliminación de DOCKER_CONFIG)
```

El pipeline terminó con `Finished: SUCCESS` y se confirmó la presencia del paquete [jenkins-ci-cd-playground en GitHub Packages](https://github.com/users/rmarintech/packages/container/package/jenkins-ci-cd-playground), con visibilidad **Private**. La visibilidad del repositorio Git (público) es independiente de la del paquete. No se ha registrado el tag o digest exacto del primer push exitoso; los tags `1.0.32` y `1.0.33` se verificaron como imágenes locales.

### 6.9. Verificación de descarga autenticada

Desde PowerShell se realizó la prueba de autenticación y descarga:

```powershell
docker login ghcr.io -u rmarintech
# Introducir el PAT cuando se solicite la contraseña.
# Sustituir 1.0.X por una etiqueta publicada en GitHub Packages.
docker pull ghcr.io/rmarintech/jenkins-ci-cd-playground:1.0.X
docker logout ghcr.io
```

La prueba se confirmó como completada. No se conserva la salida detallada ni la etiqueta descargada. Al utilizar el mismo motor local, Docker puede reutilizar capas ya presentes; no se ha realizado una prueba de descarga en un segundo servidor limpio. Posteriormente se verificó la descarga y ejecución de la imagen publicada desde el propio pipeline.

## 🚀 Fase 7 — Continuous Delivery

### 7.1. Preparación de la entrega continua

Una vez publicada la imagen en GHCR, el objetivo pasa de CI a CD: ejecutar una versión ya construida, verificarla y promoverla sin modificar su contenido. `development` mantiene la construcción y publicación sin despliegue. Los otros dos entornos son contenedores reales, aunque representan un entorno productivo únicamente simulado a nivel de infraestructura.

| Entorno | Contenedor | Puerto local | Imagen |
| --- | --- | --- | --- |
| Prueba manual inicial | `jenkins-playground-app` | 8084 | Tag `1.0.0` |
| Staging | `playground-staging` | 8085 | Tag del build de staging |
| Production | `playground-production` | 8086 | Digest validado en staging |

### 7.2. Despliegue automatizado en staging

Jenkins recupera el ID de la imagen anterior mediante `docker inspect`, descarga la imagen publicada usando `ghcr-credentials` y activa el indicador `STAGING_ROLLBACK_REQUIRED` antes de reemplazar el contenedor. Se utiliza `docker run -d` con el puerto `127.0.0.1:8085:8080`. El contenedor anterior se elimina si existe. El servicio no se incluye en el Compose de infraestructura.

### 7.3. Smoke test automático

La etapa `Staging Smoke Test` ejecuta un contenedor temporal `curlimages/curl:8.24.0`, compartiendo el espacio de red del contenedor de aplicación. Por eso se utiliza el puerto interno 8080, no el 8085 publicado en el host.

```sh
docker run --rm --network container:playground-staging curlimages/curl:8.24.0 --fail --retry 15 --retry-connrefused --retry-delay 2 --max-time 5 http://127.0.0.1:8080/actuator/health/readiness
```

| Parámetro | Función |
| --- | --- |
| `--fail` | Devuelve error ante respuestas HTTP de error. |
| `--retry 15` | Permite reintentos ante errores transitorios. |
| `--retry-connrefused` | Incluye conexiones rechazadas mientras arranca Spring Boot. |
| `--retry-delay 2` | Espera dos segundos entre reintentos. |
| `--max-time 5` | Limita el tiempo de cada transferencia, no el de todo el pipeline. |

La respuesta esperada es `{"status":"UP"}`. El smoke test verifica disponibilidad HTTP de readiness; no analiza explícitamente el JSON ni constituye una prueba funcional completa o del puerto publicado. Si `sh` falla, Jenkins no desactiva el indicador de rollback.

### 7.4. Rollback de staging

Antes de sustituir el contenedor se guarda su imagen en `PREVIOUS_STAGING_IMAGE`. El indicador se activa tras descargar correctamente la nueva imagen y se desactiva únicamente al superar el smoke test. En `post unsuccessful`, si está activo, se comprueba que la imagen anterior sigue disponible, se recrea el contenedor y se ejecuta el smoke test de readiness. Si no hay imagen anterior se elimina el contenedor fallido, si existe. Estas mejoras se verificaron en staging en la fase 9.

Se probó inicialmente con una URL de readiness inválida y se observó la restauración del contenedor y Actuator `UP`. Después se recuperó la URL correcta. En la sección 7.7 se repitió la prueba con un fallo controlado tras el smoke test y se verificó también la identidad de la imagen.

### 7.5. Despliegue, smoke test y rollback de producción

Se implementó un segundo contenedor independiente, `playground-production`, con puerto 8086, aprobación manual mediante `input` y su propio estado de rollback (`PREVIOUS_PRODUCTION_IMAGE` y `PRODUCTION_ROLLBACK_REQUIRED`). El smoke test usa el puerto interno 8080 del contenedor de producción. Se comprobó el despliegue y la restauración tras un fallo de readiness. Se restauró después el endpoint correcto.

### 7.6. Promoción de una imagen validada por digest

**Build once, deploy many:** producción no recompila ni reconstruye una imagen. Tras superar el smoke test de staging se inspecciona el ID de la imagen en ejecución y se selecciona una referencia `RepoDigests` de GHCR. Se exige exactamente una línea coincidente y se archiva `validated-staging-image.txt` con fingerprint. El archivo contiene la referencia `ghcr.io/rmarintech/jenkins-ci-cd-playground@sha256:...`, no el binario ni las capas de la imagen.

| Concepto | Uso |
| --- | --- |
| Tag Docker | Etiqueta legible, por ejemplo `1.0.51`; puede reasignarse. |
| Digest de registry | Referencia inmutable del contenido del manifiesto o índice publicado. |
| ID de imagen local (`.Image`) | Identificador de la imagen que utiliza un contenedor; no debe confundirse conceptualmente con el digest del registry. |
| `STAGING_BUILD_NUMBER` | Número del build cuyos artefactos se recuperan mediante Copy Artifact. |
| `PROMOTED_IMAGE` | Referencia por digest utilizada para `docker pull` y `docker run` en producción. |

Se instaló el plugin **Copy Artifact**. En `Retrieve Validated Staging Image`, se valida que el número sea un entero positivo y se usa `specific(params.STAGING_BUILD_NUMBER)` para recuperar el TXT del mismo job. La aprobación muestra el número de build y la referencia exacta de imagen antes de ejecutar el despliegue.

```mermaid
sequenceDiagram
    participant J as Jenkins
    participant R as GHCR
    participant S as Staging
    participant A as Artefactos Jenkins
    participant P as Production
    J->>R: Build y push de imagen versionada
    J->>R: Pull por tag
    J->>S: Desplegar y comprobar readiness
    S-->>J: Smoke test correcto
    J->>A: Archivar referencia por digest
    Note over J,A: Nuevo build con DEPLOY_ENV=production
    J->>A: Copy Artifact del build seleccionado
    J->>J: Aprobación manual con digest
    J->>R: Pull por digest
    J->>P: Desplegar misma imagen y smoke test
```

La primera promoción comprobada recuperó el artefacto del build #51 y se ejecutó en el build #54. Las etapas `Compile`, `Test`, `Quality Checks`, `Quality Gate`, `Package`, `Build Docker Image` y `Push Docker Image` se omiten en producción. Las acciones JUnit y archivado de JAR también se condicionan al entorno. La retención del TXT limita las versiones promocionables: preservar los builds o artefactos necesarios antes de su purga. Desde la sección 9.4 se valida el repositorio y el formato completo del digest recuperado antes de solicitar aprobación. Todavía no se valida explícitamente el resultado final del build fuente; el TXT se genera tras readiness correcto (y puede haberse archivado antes de un fallo posterior).

#### Cómo ejecutar el flujo

1. En Jenkins, seleccionar **Build with Parameters**, `DEPLOY_ENV=staging` y ejecutar. Verificar `SUCCESS` y la presencia de `validated-staging-image.txt`.
2. Ejecutar otro build con `DEPLOY_ENV=production` y `STAGING_BUILD_NUMBER` igual al número del build de staging validado.
3. Revisar la referencia por digest y aprobar **Deploy**.
4. Verificar la salud y comparar los IDs de las imágenes desde PowerShell.

```powershell
docker inspect --format '{{.Image}}' playground-staging
docker inspect --format '{{.Image}}' playground-production
```

| Servicio | URL |
| --- | --- |
| Staging | <http://127.0.0.1:8085/api/hello> |
| Salud de staging | <http://127.0.0.1:8085/actuator/health> |
| Producción | <http://127.0.0.1:8086/api/hello> |
| Salud de producción | <http://127.0.0.1:8086/actuator/health> |

Los IDs coinciden si se promociona la imagen actualmente desplegada en staging; no necesariamente si se elige un build histórico distinto.

### 7.7. Refactorización del Jenkinsfile y verificación

Se extrajeron cinco funciones Groovy fuera de `pipeline {}` para reutilizar la lógica de Docker entre entornos. El código completo está en el [Jenkinsfile](./Jenkinsfile).

| Función | Responsabilidad |
| --- | --- |
| `getPreviousImage(String containerName)` | Obtener el ID de imagen del contenedor existente, si lo hay. |
| `pullImage(String image)` | Descargar la imagen privada con credenciales temporales. |
| `deployContainer(String containerName, String image, int port)` | Eliminar el contenedor anterior y ejecutar el nuevo. |
| `smokeTest(String containerName)` | Comprobar readiness usando curl y reintentos. |
| `rollback(String containerName, String previousImage, int port)` | Verificar la imagen anterior, reutilizar `deployContainer()` y `smokeTest()`; sin imagen anterior, eliminar el contenedor fallido si existe. |

`withEnv` permite transmitir parámetros Groovy al shell como variables temporales. Desde la sección 9.5, tanto `pullImage()` como `Push Docker Image` desactivan el trazado (`set +x`), crean un `DOCKER_CONFIG` temporal con `mktemp -d` y registran `trap cleanup EXIT` para cerrar la autenticación y eliminar la configuración temporal al finalizar normalmente o ante un error ordinario. La limpieza no está garantizada ante una terminación forzada del proceso.

```mermaid
flowchart TD
    A[Recuperar imagen anterior] --> B[Descargar nueva imagen]
    B --> C[Activar rollback del entorno]
    C --> D[deployContainer]
    D --> E[smokeTest]
    E -->|SUCCESS| F[Desactivar rollback]
    D -->|FAILURE o ABORTED| R[post unsuccessful: rollback]
    E -->|FAILURE o ABORTED| R
    R --> V{Existe imagen anterior}
    V -->|Sí| RD[Comprobar y restaurar imagen anterior]
    RD --> RS[smokeTest de recuperación]
    V -->|No| RM[Eliminar contenedor fallido si existe]
```

#### Evidencia de ejecución después de refactorizar

Ambos builds normales finalizaron con `SUCCESS`. Los dos contenedores mostraron el mismo ID:

```text
sha256:b432c97a98036955b794dce95a58c3d61ee1266814646ca3fb48bb24d5a31014
```

Para probar el rollback refactorizado se introdujo temporalmente una instrucción `error()` después de `smokeTest()` y antes de desactivar el indicador correspondiente. Se realizó por separado en staging y producción. No se cambió la función compartida ni se invalidó el endpoint de salud.

```groovy
// Ejemplo TEMPORAL de prueba, no forma parte del Jenkinsfile normal:
script {
    smokeTest('playground-staging')
    error('Simulated failure to verify refactored rollback')
    env.STAGING_ROLLBACK_REQUIRED = 'false'
}
```

| Prueba | Resultado Jenkins | Imagen después de la recuperación | Salud |
| --- | --- | --- | --- |
| Staging | `FAILURE` esperado | `sha256:b432c97a...` (igual a la anterior) | `UP` |
| Producción | `FAILURE` esperado | `sha256:b432c97a...` (igual a la anterior) | `UP` |

Durante el fallo controlado de producción, staging conservó la nueva imagen `sha256:4a2c737b34020a43cc09abc6c060524bb4aaf962e77edb2b5dd26ccca30a5f48`, confirmando que no se alteró ese entorno. Se indicó retirar cada `error()` temporal mediante un commit específico. No se conserva el log completo de cada llamada de rollback, pero los resultados, IDs y salud se verificaron desde Jenkins y Docker/Actuator.

Limitaciones observadas al finalizar la sección 7.7: el `post failure` original no cubría `ABORTED` o timeout y las comprobaciones `UP` de recuperación fueron manuales. La fase 9 incorpora `post unsuccessful`, readiness automático tras rollback y limpieza del primer despliegue fallido. Continúa siendo necesario disponer de la imagen anterior local para restaurarla y no existe una estrategia de cero downtime.

## 🛡️ Fase 8 — DevSecOps

### 8.1. Trivy Image — Análisis de vulnerabilidades y Security Gate

Trivy complementa SonarQube con un análisis de los paquetes del sistema operativo y las dependencias incluidas en la imagen que se desplegará. No es un análisis de explotabilidad ni una garantía de ausencia de vulnerabilidades.

#### 8.1.1. Preparación y primer informe

Se verificó `Version: 0.77.0` en un contenedor temporal y después en el servicio `trivy` de Compose. Se comprobó la creación del volumen `trivy_cache` y el primer análisis de staging mediante el Docker Engine local. El primer informe detectó 230 hallazgos de paquetes Ubuntu 26.04, 7 en el binario Go `/usr/bin/pebble` y 0 en `app/app.jar`. El recuento incluye hallazgos repetidos para distintos paquetes; no son necesariamente 237 CVE únicos.

Se decidió trasladar los análisis posteriores a Jenkins para conservar la trazabilidad de cada ejecución, en lugar de repetir comandos manuales. Se incorporó el plugin Compose CLI a `Dockerfile.jenkins`, reconstruyendo únicamente Jenkins y manteniendo su volumen.

#### 8.1.2. Integración y evaluación de un único informe JSON

Inicialmente se generó un informe TXT archivado (build #71) y se planteó un segundo escaneo filtrado para bloquear. Se optimizó el flujo para realizar un solo análisis de la imagen y evaluar el mismo informe mediante `readJSON`, del plugin Pipeline Utility Steps.

Dentro de `Trivy Security Scan`, después de `Build Docker Image`:

```groovy
sh '''
    docker compose -p jenkins-ci-cd-playground run --rm --no-deps -T trivy image \
        --image-src docker \
        --scanners vuln \
        --format json \
        --exit-code 0 \
        "$APP_NAME:$APP_VERSION" > trivy-report.json
'''
```

| Parámetro | Finalidad |
| --- | --- |
| `-p jenkins-ci-cd-playground` | Mantiene el nombre del proyecto Compose y reutiliza su caché. |
| `run --rm --no-deps -T` | Contenedor temporal, sin servicios dependientes ni TTY. |
| `--image-src docker` | Consulta la imagen local en el motor compartido. |
| `--scanners vuln` | Busca vulnerabilidades conocidas. |
| `--format json` | Informe estructurado para su evaluación automática. |
| `--exit-code 0` | No falla por hallazgos; los errores del escáner sí pueden fallar. |
| `> trivy-report.json` | Redirige stdout al workspace de Jenkins. |

La etapa archiva `trivy-report.json` en `post success` con `fingerprint: true`. El `Security Gate` posterior lee el informe, comprueba que `Results` es una lista no vacía, recorre `Results[].Vulnerabilities` y cuenta las severidades HIGH y CRITICAL. Si alguno de los recuentos es mayor que cero, llama a `error()` y evita publicar en GHCR. Los hallazgos LOW y MEDIUM permanecen en el informe. Ambas etapas se omiten en producción.

```mermaid
flowchart TD
    B[Build Docker Image] --> T[Trivy image - un solo análisis]
    T --> J[trivy-report.json]
    J --> A[Archivar con fingerprint]
    A --> G{Security Gate - readJSON}
    G -->|HIGH o CRITICAL| F[FAILURE - no publicar]
    G -->|Sin HIGH ni CRITICAL| P[Push Docker Image]
```

El primer bloqueo de la implementación JSON se comprobó con `Security Gate FAILED: HIGH=11, CRITICAL=0` y `Finished: FAILURE`. Se conserva el informe del escaneo anterior al gate, incluso en builds bloqueados por la política.

#### 8.1.3. Remediación de vulnerabilidades

| Cambio versionado | HIGH | CRITICAL | Resultado |
| --- | ---: | ---: | --- |
| Imagen original `eclipse-temurin:21-jre` | 11 | 0 | FAILURE |
| `docker build --pull` | 11 | 0 | FAILURE |
| Actualización de paquetes mediante APT | 5 | 0 | FAILURE |
| Base `eclipse-temurin:21-jre-noble` conservando APT | 0 | 0 | SUCCESS |

El informe intermedio identificó las cinco vulnerabilidades HIGH restantes en `stdlib` de Go 1.27.3, integrada en `/usr/bin/pebble`. Según el informe, Go 1.27.5 corrige esos cinco hallazgos. No correspondían a las dependencias Maven de la aplicación; instalar otra versión de Go no repara automáticamente un binario ya compilado. Se seleccionó una imagen Temurin basada en Ubuntu 24.04 LTS (Noble) y se mantuvo el JRE 21. El build pasó sin ignorar CVE ni relajar el gate. Los logs posteriores confirmaron `HIGH vulnerabilities: 0`, `CRITICAL vulnerabilities: 0` y `Security Gate PASSED`.

`--pull` actualiza la referencia base si existe otra versión disponible; `apt-get upgrade` puede aplicar correcciones del sistema operativo, pero no garantiza una reconstrucción sin caché ni la ausencia futura de hallazgos. Para reproducibilidad estricta conviene fijar digests y actualizar de forma controlada. Las cifras son resultados de los builds del laboratorio, no una evaluación permanente de las imágenes base.

### 8.2. Seguridad del repositorio y HEALTHCHECK

#### 8.2.1. Trivy Filesystem y análisis offline de dependencias

Se sustituyó la rama paralela simulada de `Quality Checks` por `SourceCode Security Scan`, manteniendo el análisis de SonarQube y `failFast true`. Se utiliza el servicio `trivy-mysourcecode`, sin socket Docker, y se comparte únicamente el volumen de caché de Trivy. Los dos servicios reutilizan la misma imagen, pero tienen distintos permisos; no son dos servidores permanentes.

| Característica | Trivy Filesystem | Trivy Image |
| --- | --- | --- |
| Servicio Compose | `trivy-mysourcecode` | `trivy` |
| Escáneres | `secret,misconfig` | `vuln` |
| Entrada | Ficheros versionados del commit | Imagen Docker construida |
| Socket Docker | No | Sí |
| Momento | En paralelo con SonarQube | Después de construir la imagen |
| Informe | `trivy-mysourcecode-report.json` | `trivy-report.json` |

Jenkins y el contenedor temporal de Trivy tienen sistemas de archivos separados. El JAR que se copia a la imagen de aplicación tampoco contiene todo el repositorio. Para analizar los ficheros versionados sin compartir el workspace completo se utiliza `git archive` y se transfiere el TAR por stdin:

```groovy
sh '''
    SOURCE_ARCHIVE=$(mktemp)
    trap 'rm -f "$SOURCE_ARCHIVE"' EXIT
    git archive --format=tar HEAD > "$SOURCE_ARCHIVE"

    docker compose -p jenkins-ci-cd-playground run \
        --rm --no-deps -T \
        --entrypoint /bin/sh trivy-mysourcecode -c '
            mkdir -p /tmp/source &&
            tar -xf - -C /tmp/source &&
            cd /tmp/source &&
            exec trivy fs \
                --scanners secret,misconfig \
                --offline-scan \
                --format json \
                --exit-code 0 \
                .
        ' < "$SOURCE_ARCHIVE" > trivy-mysourcecode-report.json
'''
```

- `git archive` exporta el commit actual; no incluye todo el historial, los archivos no versionados ni los resultados de compilación no versionados.
- `mktemp` crea un fichero temporal y `trap` registra su eliminación al salir del shell normalmente o ante errores ordinarios.
- `--entrypoint /bin/sh ... -c` permite preparar los ficheros antes de ejecutar Trivy; `tar -xf - -C /tmp/source` extrae el TAR desde stdin.
- `&&` impide continuar si falla un paso previo y `exec` sustituye la shell por el proceso Trivy.
- stdout vuelve al workspace de Jenkins como JSON, archivado tras el escaneo con fingerprint.

```mermaid
flowchart LR
    subgraph J[Jenkins]
        C[Commit Git] --> T[git archive - TAR]
        R[Informe JSON] --> A[Archivar artefacto]
    end
    subgraph S[Trivy temporal sin socket]
        X[Extraer TAR] --> F[trivy fs secret y misconfig]
    end
    T -->|stdin| X
    F -->|stdout| R
```

Durante la primera integración se observó un `429 Too Many Requests` de Maven Central al resolver un BOM de Spring Data, con `Retry-After: 1800`. Se añadió `--offline-scan` para evitar consultas remotas de resolución de dependencias. Este modo no deshabilita todo acceso a Internet y puede limitar la resolución de dependencias; las vulnerabilidades de los JAR empaquetados se siguen analizando con Trivy Image. Se comprobó la generación del informe de código fuente tras el cambio.

#### 8.2.2. SourceCode Security Gate

El primer informe de configuración detectó la regla DS-0002 (HIGH, usuario no root no declarado explícitamente) en `Dockerfile.jenkins` y DS-0026 (LOW, ausencia de HEALTHCHECK) en ambos Dockerfiles. La imagen oficial Jenkins ya utilizaba un usuario no root; la declaración `USER jenkins` hace explícita esa intención para el análisis estático. No elimina los privilegios derivados del socket Docker.

Se añadió la etapa `SourceCode Security Gate` tras `Quality Gate` y antes de `Package`. Usa el informe `trivy-mysourcecode-report.json` ya archivado; no ejecuta otro escaneo. Comprueba `ArtifactType == 'filesystem'`, recorre `Results` (o lista vacía si no existe), cuenta `Secrets` y las `Misconfigurations` con `Status == 'FAIL'` y severidad HIGH o CRITICAL. Llama a `error()` cuando se incumple la política.

| Hallazgo | Política |
| --- | --- |
| Cualquier secreto detectado | Bloquear |
| Misconfiguration HIGH o CRITICAL con estado FAIL | Bloquear |
| Misconfiguration MEDIUM o LOW | Registrar, no bloquear |

La validación de estructura es básica, no una validación completa de esquema. Los resultados limpios comunicados fueron:

```text
Secrets detected: 0
HIGH misconfigurations: 0
CRITICAL misconfigurations: 0
SourceCode Security Gate PASSED
HIGH vulnerabilities: 0
CRITICAL vulnerabilities: 0
Security Gate PASSED
```

#### 8.2.3. Pruebas controladas y recuperación

| Prueba versionada | Resultado observado |
| --- | --- |
| Configuración segura `USER jenkins` | PASS |
| Cambio temporal a `USER root` en `Dockerfile.jenkins`, sin reconstruir Jenkins | FAILURE; SECRETS=0, HIGH=1, CRITICAL=0 |
| Restauración de `USER jenkins` | SUCCESS |
| Fichero temporal `security-check.txt` con marcador de clave privada inválida | FAILURE; SECRETS=1, HIGH=0, CRITICAL=0 |
| Eliminación del fichero temporal y continuación de las mejoras | SUCCESS en builds posteriores |

Cada ejercicio se registró mediante commits específicos, sin credenciales reales. El gate bloquea antes de empaquetar y construir la imagen, aplicando **Shift Left Security**. El marcador ficticio puede permanecer en el historial Git; este análisis solo cubre los ficheros exportados del commit actual. Si se expusiera un secreto real, habría que revocarlo o rotarlo, no solo borrar el fichero. Restringir el acceso a los informes de secretos y evitar mostrar sus valores en logs o documentación.

#### 8.2.4. HEALTHCHECK de aplicación y Jenkins

Los dos Dockerfiles incorporan `HEALTHCHECK`; su configuración funcional se recoge en las secciones 6.1 y 6.3. La aplicación comprueba liveness de Spring Boot Actuator y Jenkins comprueba que su página de login responde vía HTTP.

| Parámetro | Aplicación | Jenkins |
| --- | --- | --- |
| Endpoint interno | `/actuator/health/liveness` | `/login` |
| Puerto interno | 8080 | 8080 |
| Intervalo | 30 s | 30 s |
| Timeout | 5 s | 5 s |
| Start period | 30 s | 60 s |
| Fallos consecutivos | 3 | 3 |
| Usuario declarado | UID 10001 | jenkins |

`curl --fail` devuelve error ante respuestas HTTP de error; `|| exit 1` comunica el fallo de la comprobación a Docker. El estado pasa de `starting` a `healthy` cuando la comprobación tiene éxito, y puede pasar a `unhealthy` tras fallos consecutivos. Docker continúa comprobando la salud, pero no reinicia automáticamente un contenedor solo por estar `unhealthy`. El login HTTP no comprueba todos los jobs ni plugins de Jenkins.

| | Docker HEALTHCHECK | Smoke test Jenkins |
| --- | --- | --- |
| Frecuencia | Periódica durante la ejecución | Después del despliegue |
| Aplicación | Liveness | Readiness |
| Objetivo | Estado de salud del contenedor | Validar que el servicio está preparado |
| Rollback | No lo activa por sí solo | Sí, ante fallo con indicador activo; desde 9 también se comprueba readiness tras recuperar la imagen anterior |

Se indicó reconstruir únicamente Jenkins, cuando no haya builds en curso, con `docker compose up -d --build --no-deps jenkins`, conservando `jenkins_data`. Si cambia su IP interna, revisar la excepción de webhook de SonarQube. Se confirmó `Finished: SUCCESS` y ambos contenedores, Jenkins y staging, en verde en Docker Desktop. No se ha probado una transición controlada a `unhealthy` ni se ha confirmado el HEALTHCHECK en una nueva promoción a producción.

#### Resumen de controles y artefactos

| Control | Política | Evidencia |
| --- | --- | --- |
| Tests y Quality Gate | Tests correctos y cobertura mínima del 80 %, además de las condiciones de SonarQube | JUnit, JaCoCo y SonarQube |
| SourceCode Security Gate | 0 secretos y 0 configuraciones HIGH/CRITICAL fallidas | `trivy-mysourcecode-report.json` |
| Image Security Gate | 0 vulnerabilidades HIGH/CRITICAL | `trivy-report.json` |
| Smoke test | Readiness correcto tras despliegue | Console Output |
| HEALTHCHECK | Disponibilidad periódica | Estado Docker |
| Promoción | Digest seleccionado y aprobación manual | `validated-staging-image.txt` |

Los informes Trivy quedan asociados al build y al commit mediante el historial de Jenkins y el archivado con fingerprint. La retención existente de artefactos sigue siendo aplicable: no se conservan indefinidamente. El Jenkinsfile completo se mantiene en el [repositorio](./Jenkinsfile), evitando duplicar su implementación en este documento.

## ⚙️ Fase 9 — Robustez y gestión del ciclo de vida

El objetivo de esta fase es cubrir escenarios de fallo que no contemplaba el rollback inicial, proteger la autenticación de GHCR y gestionar de forma selectiva el espacio ocupado por Jenkins y Docker. Las pruebas se realizaron en el entorno local y los fallos intencionados se retiraron del Jenkinsfile tras comprobar su funcionamiento.

### 9.1. Rollback ante cancelaciones y timeouts

Se sustituyó la condición `post failure` por `post unsuccessful`, manteniendo las comprobaciones independientes de `STAGING_ROLLBACK_REQUIRED` y `PRODUCTION_ROLLBACK_REQUIRED`. Así, solo se intenta recuperar un entorno cuando su despliegue estaba pendiente de validación. El indicador se activa tras descargar la imagen y antes de sustituir el contenedor; se desactiva al superar el smoke test.

| Resultado Jenkins | `failure` | `unsuccessful` |
| --- | --- | --- |
| SUCCESS | No | No |
| FAILURE | Sí | Sí |
| ABORTED | No | Sí |
| UNSTABLE | No | Sí |

Pruebas verificadas en staging: una espera temporal de 60 segundos antes del smoke test permitió cancelar manualmente el build; posteriormente un `timeout(time: 10, unit: 'SECONDS')` encerrando un `sleep time: 30, unit: 'SECONDS'` provocó una interrupción automática. En ambos casos se confirmó el rollback de la imagen anterior y el resultado `ABORTED`. No se ha probado agotar el timeout global de diez minutos, interrumpir forzosamente el controller o perder acceso al Docker Engine durante la recuperación.

### 9.2. Health automático tras rollback

Se añadió `smokeTest(containerName)` tras `deployContainer(containerName, previousImage, port)` en la función compartida `rollback()`. Solo cuando la comprobación de readiness termina correctamente se muestra `Rollback completed successfully for <containerName>`.

Se introdujo temporalmente `error('Simulated deployment failure')` antes del smoke test normal de staging, sin alterar la función compartida. Se verificaron los mensajes `{"status":"UP"}`, `Rollback completed successfully for playground-staging` y `Finished: FAILURE`. Un rollback exitoso no convierte en exitoso el despliegue original. La mejora se aplica a ambos entornos; la nueva comprobación automática se verificó en staging.

### 9.3. Primer despliegue fallido sin imagen anterior

Si `previousImage` es vacío, no existe una imagen que restaurar. La función busca el contenedor por su nombre exacto (`docker container ls -aq --filter "name=^/$TARGET_CONTAINER$"`) y elimina únicamente ese contenedor, si existe, recuperando el estado inicial sin aplicación desplegada. Esta operación es distinta de restaurar una versión anterior.

Para probarlo, se detuvo y renombró temporalmente `playground-staging` a `playground-staging-backup`, conservando el contenedor original. Se provocó un fallo de primer despliegue en el smoke test. Jenkins terminó con `FAILURE` y `docker ps -a` confirmó la ausencia de `playground-staging` y la conservación del backup. Posteriormente se recuperó la configuración normal y se retiró la simulación.

### 9.4. Validación del digest recuperado para producción

En `Retrieve Validated Staging Image`, después de `readFile(...).trim()` y antes de la aprobación manual, se valida el repositorio exacto y el formato del SHA-256:

```groovy
String expectedPrefix = "ghcr.io/rmarintech/${env.APP_NAME}@sha256:"

if (!env.PROMOTED_IMAGE.startsWith(expectedPrefix) ||
    !(env.PROMOTED_IMAGE.substring(expectedPrefix.length()) ==~ /[0-9a-f]{64}/)) {
    error('Invalid image digest for production promotion')
}
```

La prueba negativa sustituyó temporalmente la referencia recuperada por `ghcr.io/rmarintech/${env.APP_NAME}:latest`. El build se bloqueó con `Invalid image digest for production promotion` y `FAILURE`, antes de la aprobación. Tras eliminar la simulación, una promoción con digest válido terminó con `SUCCESS`. El formato válido no demuestra por sí solo la autenticidad o la procedencia del artefacto.

### 9.5. Limpieza de credenciales de GHCR

Se homogeneizó la autenticación de `Push Docker Image` y `pullImage()`. Dentro de `withCredentials`, ambos scripts usan un directorio temporal único de configuración y una función de limpieza registrada mediante `trap`:

```groovy
sh '''
    set +x
    DOCKER_CONFIG=$(mktemp -d)
    export DOCKER_CONFIG

    cleanup() {
        docker logout ghcr.io || echo "Warning: Docker logout failed"
        rm -rf "$DOCKER_CONFIG"
        echo "Temporary Docker configuration removed"
    }
    trap cleanup EXIT

    printf '%s\\n' "$GHCR_TOKEN" | docker login ghcr.io -u "$GHCR_USER" --password-stdin
    # docker tag y docker push, o docker pull según la operación
'''
```

`printf` trata el valor como datos literales; `set +x` evita el trazado deliberado del comando y `--password-stdin` evita pasar el token como argumento. `DOCKER_CONFIG` dirige la configuración del cliente a un directorio temporal en vez de utilizar el directorio persistente de Jenkins. `trap` ejecuta la limpieza cuando termina el shell normalmente o ante errores ordinarios, sin garantizarla ante `SIGKILL`. Si `docker logout` falla se emite un aviso; eliminar el directorio no garantiza borrar secretos de un gestor externo. Se comprobó un build de staging con `SUCCESS` tras homogeneizar push y pull. No se conserva confirmación explícita de la prueba negativa de autenticación ni del borrado tras fallo forzado; no se afirma que se haya verificado ese escenario.

### 9.6. Retención y ciclo de vida de imágenes

#### 9.6.1. Retención selectiva de builds y artefactos en Jenkins

El `buildDiscarder` mantiene normalmente diez builds y artefactos de cinco builds. Se añadió el parámetro `KEEP_STAGING_BUILD` (boolean, `false` por defecto). En `post success`, tras archivar el JAR, el build de staging seleccionado queda protegido mediante:

```groovy
if (params.DEPLOY_ENV == 'staging' && params.KEEP_STAGING_BUILD) {
    currentBuild.keepLog = true
    echo "Staging build #${env.BUILD_NUMBER} marked to keep forever"
}
```

Se comprobó el mensaje `Staging build #105 marked to keep forever`. Esto marca el build y sus artefactos para que Jenkins no los purgue con la política normal. No se ha comprobado una purga posterior del historial. La protección puede retirarse manualmente cuando la versión ya no sea necesaria. No protege automáticamente la imagen remota en GHCR.

#### 9.6.2. Limpieza selectiva de imágenes Docker locales

El script versionado [`scripts/docker-image-cleanup.sh`](./scripts/docker-image-cleanup.sh) implementa una política de retención independiente de `buildDiscarder`:

- Filtra exclusivamente las referencias `jenkins-ci-cd-playground` y `ghcr.io/rmarintech/jenkins-ci-cd-playground` con tags `1.0.<número de build>`.
- Conserva las cinco versiones etiquetadas más recientes, ordenadas por número de build (no alfabéticamente), aunque existan dos referencias al mismo ID.
- Conserva imágenes asociadas a cualquier contenedor existente, en ejecución o detenido, mediante la comparación de IDs de imagen completos.
- En `--dry-run` (comportamiento por defecto) muestra `KEEP (container)`, `KEEP (recent)` y `DRY RUN - DELETE`. En `--apply` elimina solo las referencias seleccionadas mediante `docker image rm`, sin `-f` ni un `prune` global.
- Usa Bash, `set -euo pipefail`, `awk`, `sort -run` y `grep -Fxq` para procesar la salida de Docker. La selección corresponde al estado observado al iniciar el script; no debe ejecutarse en paralelo con operaciones de despliegue externas al job.

Se verificó primero en Git Bash con simulación y eliminación real, conservando el ID de staging (versión `1.0.105`), el de production (`1.0.101`) y la imagen antigua `1.0.0` asociada a un contenedor detenido.

| Métrica de Docker Engine compartido | Antes | Después |
| --- | ---: | ---: |
| Imágenes totales | 130 | 83 |
| Imágenes asociadas a contenedores | 28 | 28 |
| Tamaño de imágenes comunicado por Docker | 31,86 GB | 29,71 GB |
| Contenedores | 32 | 32 |

Se observaron 47 imágenes menos y 2,15 GB menos en la categoría de imágenes; las capas y la caché pueden compartir espacio, por lo que no equivale necesariamente al espacio físico liberado en disco. Los IDs de ambos entornos permanecieron intactos.

Integración en Jenkins: nuevo parámetro `LOCAL_IMAGE_CLEANUP` con opciones `none` (predeterminada), `dry-run` y `apply`; nueva etapa `Local Docker Image Cleanup`, condicionada a `DEPLOY_ENV=development` y a que el modo no sea `none`. Se comprobaron los modos de simulación y aplicación desde el pipeline. Ejecución manual:

```bash
bash scripts/docker-image-cleanup.sh --dry-run
bash scripts/docker-image-cleanup.sh --apply
```

La limpieza local no afecta a los paquetes de GHCR. Un build protegido puede seguir siendo promocionable si su imagen continúa disponible en el registry, aun cuando ya no exista localmente.

#### 9.6.3. Retención remota de GHCR: fuera del alcance actual

Se exploró la consulta paginada de la API de GitHub Packages con GitHub CLI y una simulación local. El inventario comunicado contenía 141 entradas (47 etiquetadas y 94 sin tag); no se asumió que las entradas sin tag fueran huérfanas. No se eliminaron versiones de GHCR, no se concedió permiso de eliminación al pipeline y no se conserva el script experimental de PowerShell como parte del proyecto.

La política remota no está automatizada: antes de borrar imágenes en GHCR habría que proteger los digests desplegados, las referencias de todos los builds de staging todavía promocionables y cualquier versión retenida para recuperación. Esta tarea se deja fuera del alcance de la fase. La gestión remota es independiente de la retención de artefactos y de la limpieza local ya comprobadas.

## ✅ Estado de las fases 6–9

| Comprobación | Estado |
| --- | --- |
| Dockerfiles, CLI, Buildx, Compose y acceso al motor | ✅ |
| Build versionado, push y pull autenticado de GHCR | ✅ |
| Despliegue real local en staging y producción | ✅ |
| Smoke tests automáticos de readiness | ✅ |
| Promoción por digest con aprobación manual | ✅ |
| Refactorización de cinco funciones | ✅ |
| Rollback en ambos entornos: fallo, imagen restaurada y salud | ✅ |
| Trivy Image Scan, informe JSON y Security Gate | ✅ |
| Corrección de vulnerabilidades HIGH de imagen | ✅ |
| Trivy Filesystem, informe JSON y SourceCode Security Gate | ✅ |
| Bloqueo por configuración insegura y secreto ficticio | ✅ |
| HEALTHCHECK de Jenkins y staging | ✅ Ambos en verde |
| 9.1–9.4: abortos, timeout de bloque, readiness tras rollback, primer despliegue fallido y validación de digest | ✅ Verificados |
| 9.5: aislamiento y limpieza de credenciales GHCR | ✅ Implementados en push/pull; build SUCCESS comprobado |
| 9.6: protección de builds y limpieza local de imágenes | ✅ Verificadas |
| Eliminación remota de versiones GHCR | Fuera del alcance actual; ninguna versión eliminada |

## ⚠️ Consideraciones de seguridad y operación

- Jenkins se ejecuta en un entorno de laboratorio local, con un único nodo integrado. En producción es recomendable separar controller y agentes de ejecución y limitar los ejecutores del controller.
- No versionar contraseñas, tokens, claves privadas ni secretos. Utilizar Jenkins Credentials y limitar su alcance y los permisos de acceso. El enmascaramiento de logs no garantiza que un secreto no pueda ser extraído por código no confiable.
- El puerto de Jenkins se publica únicamente en `127.0.0.1`. En producción se debe configurar un acceso autenticado y protegido mediante HTTPS, junto con permisos adecuados.
- Los volúmenes persistentes contienen información sensible y deben protegerse y respaldarse según las necesidades del entorno. H2, HTTP interno y la desactivación de comprobaciones de Elasticsearch son decisiones exclusivas del laboratorio; no constituyen una configuración de producción.
- Se han configurado políticas de retención (10 builds y artefactos de 5 builds), protección selectiva de builds de staging, timeout y exclusión de ejecuciones concurrentes. El timeout global no se ha forzado; sí se comprobó el rollback ante timeout de bloque.
- Los builds pueden lanzarse manualmente o mediante `pollSCM`. No hay webhook de GitHub; el webhook interno de SonarQube sí está configurado. Mantener la validación de URLs habilitada y permitir únicamente la IP privada necesaria de Jenkins.
- El análisis de calidad y el bloqueo por Quality Gate son reales. Los despliegues son reales en el laboratorio y la recuperación ha sido probada. Trivy Image y Filesystem están integrados con dos Security Gates verificados. Los informes pueden incluir datos sensibles; proteger su acceso y su retención. La aprobación manual no sustituye los controles de acceso ni las estrategias de recuperación robustas.
- La versión de build es independiente de la versión Maven y se utiliza como tag Docker. Producción ya promociona la referencia por digest de staging sin recompilar. La retención de artefactos debe preservar el TXT del build que se quiera promocionar.
- El acceso al socket Docker otorga un control equivalente al del administrador del motor. El GID `0` observado es específico del laboratorio; no es una configuración portátil ni de mínimo privilegio. En producción, utilizar agentes de construcción aislados y credenciales de alcance reducido.
- El paquete GHCR es privado. Proteger y renovar el PAT de publicación; para despliegues usar una credencial de solo lectura cuando sea posible. No imprimir tokens. Push y pull desactivan el trazado y usan configuración temporal y `trap cleanup EXIT`; no garantizar limpieza ante terminación forzada ni ante fallos de un gestor externo.
- `buildDiscarder` no elimina imágenes Docker locales ni versiones de GHCR. La limpieza local selectiva protege imágenes asociadas a contenedores y las cinco versiones recientes. La retención remota de GHCR queda fuera del alcance actual para no comprometer digests archivados o necesarios para recuperación. Las etiquetas de imágenes base son mutables; fijar versiones o digests cuando se requiera reproducibilidad.

## 🗺️ Próximos pasos

- [x] Ejecutar un Declarative Pipeline desde GitHub.
- [x] Separar compilación, testing y empaquetado en etapas.
- [x] Publicar resultados JUnit y archivar artefactos desde el Jenkinsfile.
- [x] Configurar opciones, timeout, retención y exclusión de builds concurrentes.
- [x] Practicar variables de entorno, parámetros, condiciones y aprobación manual.
- [x] Ejecutar etapas en paralelo y configurar `failFast`.
- [x] Gestionar secretos mediante Jenkins Credentials.
- [x] Automatizar builds mediante `pollSCM`.
- [x] Integrar SonarQube, Quality Profiles, SonarScanner y Quality Gates.
- [x] Configurar el webhook interno y comprobar el rechazo de un Quality Gate.
- [x] Generar cobertura con JaCoCo y recuperar el Quality Gate con 100 % de cobertura.
- [x] Crear el Dockerfile de la aplicación, construir y ejecutar la imagen localmente y comprobar Actuator.
- [x] Incorporar análisis real de vulnerabilidades de imagen con Trivy.
- [ ] Mejorar la gestión de errores y las notificaciones.
- [x] Personalizar Jenkins con Docker CLI, Buildx y Compose y habilitar acceso al Docker Engine.
- [x] Automatizar la construcción y el versionado de imágenes mediante `APP_VERSION`.
- [x] Publicar imágenes en GHCR privado y comprobar su descarga autenticada.
- [x] Aislar las credenciales de GHCR y ejecutar logout/limpieza en push y pull mediante trap (SUCCESS comprobado; fallo forzado de limpieza no confirmado).
- [ ] Practicar Multibranch Pipelines y validación de Pull Requests.
- [ ] Configurar agentes independientes.
- [ ] Practicar Shared Libraries.
- [ ] Practicar webhooks de GitHub.
- [x] Automatizar el despliegue real en `staging` utilizando la imagen publicada.
- [x] Ejecutar smoke tests con Actuator desde el pipeline y verificar rollback en ambos entornos.
- [x] Promover la misma imagen a producción por digest con aprobación manual.
- [x] Extraer cinco funciones reutilizables y verificar los fallos controlados tras la refactorización.
- [x] Configurar Trivy 0.77.0 en Compose bajo demanda y verificar su versión.
- [x] Integrar Trivy Image y evaluar el informe JSON con un Security Gate.
- [x] Corregir vulnerabilidades HIGH sin relajar la política de seguridad.
- [x] Integrar Trivy Filesystem en paralelo con SonarQube y su SourceCode Security Gate.
- [x] Verificar el bloqueo ante configuración insegura y secreto ficticio, y recuperar SUCCESS.
- [x] Incorporar HEALTHCHECK en ambos Dockerfiles y verificar Jenkins y staging saludables.
- [x] Gestionar el primer despliegue fallido sin imagen previa y validar el digest recuperado.
- [x] Proteger selectivamente builds de staging y gestionar la limpieza segura de imágenes locales.
- [x] Cubrir builds abortados por cancelación y timeout de bloque y comprobar readiness tras rollback.
- Retención remota de GHCR: fuera del alcance actual; no se conserva el script experimental ni se eliminan versiones.
- [ ] Explorar despliegues en Kubernetes mediante Helm.

## 👨‍💻 Autor

**Rubén Marín** — [rmarintech](https://github.com/rmarintech)
