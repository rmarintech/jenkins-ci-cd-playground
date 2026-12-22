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

Proyecto práctico para profundizar en **integración continua y entrega continua (CI/CD)** mediante Jenkins, utilizando una aplicación Java desarrollada con Spring Boot como base para los ejercicios de compilación, testing, empaquetado y, en fases posteriores, despliegue automatizado.

El laboratorio se desarrolla de forma incremental. En la primera etapa se ha instalado Jenkins con Docker, configurado un entorno de compilación y creado un **Freestyle Job** integrado con GitHub y Maven. Se han comprobado tanto los builds exitosos como los fallidos, la publicación de informes JUnit y el archivado de artefactos con fingerprints.

La segunda etapa traslada la configuración al repositorio mediante un **Declarative Pipeline** (`Jenkinsfile`). Actualmente el pipeline integra compilación, testing, publicación de resultados, archivado de artefactos, parámetros de ejecución, etapas condicionales, aprobación manual, ejecución paralela, credenciales y ejecución automática al detectar cambios en GitHub. La tercera etapa incorpora **SonarQube Community Build, SonarScanner for Maven y JaCoCo**, con un Quality Gate obligatorio antes del empaquetado. Se ha comprobado tanto el bloqueo del pipeline por cobertura insuficiente como su recuperación al alcanzar el **100 % de cobertura de líneas (5/5)**. La comprobación independiente de vulnerabilidades y los despliegues siguen siendo simulados.

**Estado a 22/12/2026:** fases 1–5 completadas; último resultado comunicado: `SUCCESS`, Quality Gate superado y cobertura del 100 %. Los badges de cobertura y Quality Gate reflejan esta comprobación, no métricas dinámicas. Próximo objetivo: construir y publicar imágenes Docker de la aplicación y automatizar su despliegue.

## 🛠️ Tecnologías

| Tecnología | Finalidad |
| --- | --- |
| Java 21 | Lenguaje y entorno de ejecución |
| Spring Boot 4.2.1 | Aplicación backend REST |
| Spring Boot Actuator | Endpoint de salud para futuras comprobaciones de despliegue |
| Jenkins LTS | Automatización de builds y CI/CD |
| Docker Compose | Infraestructura local de Jenkins y SonarQube |
| Maven 3.9.16 | Compilación, ejecución de tests y empaquetado |
| JUnit 5 | Tests de la aplicación |
| Maven Surefire | Ejecución de tests y generación de informes XML |
| SonarQube Community Build | Análisis estático y evaluación de Quality Gates |
| SonarScanner for Maven 5.5.0.6356 | Análisis del proyecto Maven y envío de resultados |
| SonarQube Scanner for Jenkins | Integración del servidor, credenciales y espera del Quality Gate |
| JaCoCo 0.8.13 | Instrumentación y generación de informes de cobertura |
| Git y GitHub | Control de versiones y origen del código fuente |

## 📚 Evolución del proyecto

| Fase | Contenido | Estado |
| --- | --- | --- |
| 1 | Aplicación Spring Boot, Actuator y tests | ✅ Completada |
| 2 | Instalación y configuración de Jenkins con Docker | ✅ Completada |
| 3 | Freestyle Job, Maven, GitHub, JUnit y artefactos | ✅ Completada |
| 4 | Declarative Pipeline, parámetros, paralelismo, credenciales y triggers | ✅ Completada |
| 5 | SonarQube, Quality Profiles, Quality Gates y JaCoCo | ✅ Completada |
| 6 | Imágenes Docker y despliegue real | ⏳ Pendiente |

## 🏗️ Arquitectura actual

```mermaid
flowchart LR
    DEV[Desarrollador] -->|Git push| GH[GitHub: rama main]
    DEV -->|Build with Parameters| J
    subgraph NET[Red Docker Compose]
        subgraph D[Contenedor Jenkins]
            J[Jenkins Controller] --> W[Workspace / nodo integrado]
            W --> M[Maven: compile y test]
            M --> R[JUnit XML]
            M --> JC[JaCoCo XML]
            JC --> SC[SonarScanner for Maven]
            SC --> G[waitForQualityGate]
            G -->|OK| P[Package: JAR]
            G -->|ERROR| F[Pipeline interrumpido]
            P --> A[Artefactos y fingerprints]
            J --> C[Almacén de credenciales]
            C -.-> SC
            R --> J
        end
        subgraph S[Contenedor SonarQube]
            SQ[Análisis y Quality Gate]
            SQ --> DB[(H2 y volúmenes persistentes)]
        end
        SC -->|HTTP y token| SQ
        SQ -->|Webhook / resultado| J
        J -->|Consultar estado de análisis| SQ
    end
    J -->|pollSCM cada 2 min| GH
    GH -->|Checkout| W
    J -.-> V[(Volumen jenkins_data)]
    A -.-> V
```

Jenkins descarga el código de la rama `main` y ejecuta Maven dentro del contenedor Linux. Los informes de tests y el JAR quedan asociados al build correspondiente. La configuración, los plugins, las herramientas, las credenciales y el historial de Jenkins se conservan en un volumen Docker.

El Freestyle Job se ejecuta manualmente. El Declarative Pipeline admite tanto ejecuciones manuales parametrizadas como ejecuciones automáticas mediante `pollSCM`. No se han configurado webhooks de GitHub ni despliegues reales. Sí se ha configurado un webhook de SonarQube hacia Jenkins para comunicar el resultado del Quality Gate.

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

### 1. Clonar el repositorio

```bash
git clone https://github.com/rmarintech/jenkins-ci-cd-playground.git
cd jenkins-ci-cd-playground
```

Ejecutar los comandos desde la raíz de este repositorio, donde se encuentran `pom.xml` y `docker-compose.yml`. Si el proyecto se encuentra dentro de otra carpeta que también contiene un repositorio Git o un fichero Compose, comprobar el directorio de trabajo para no operar sobre el proyecto equivocado.

### 2. Ejecutar la aplicación localmente

```bash
mvn clean test
mvn spring-boot:run
```

| Método | Endpoint | Respuesta esperada |
| --- | --- | --- |
| GET | <http://localhost:8080/api/hello> | `Hello Jenkins!` |
| GET | <http://localhost:8080/actuator/health> | `{"status":"UP"}` |

El endpoint de Actuator permitirá implementar más adelante smoke tests para verificar la salud de la aplicación después de un despliegue. Actualmente los despliegues desde Jenkins son simulados.

### 3. Levantar Jenkins y SonarQube mediante Docker Compose

Configuración de referencia utilizada para el laboratorio (`docker-compose.yml`):

```yaml
services:
  jenkins:
    image: jenkins/jenkins:lts-jdk21
    container_name: jenkins
    ports:
      - "127.0.0.1:8083:8080"
    volumes:
      - jenkins_data:/var/jenkins_home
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

volumes:
  jenkins_data:
    name: jenkins-ci-cd-playground_jenkins_data
  sonarqube_data:
  sonarqube_extensions:
  sonarqube_logs:
```

| Elemento | Función |
| --- | --- |
| `jenkins/jenkins:lts-jdk21` | Imagen LTS de Jenkins con Java 21. |
| `127.0.0.1:8083:8080` | Publica Jenkins en el puerto 8083 del equipo local sin exponerlo a toda la red. |
| `/var/jenkins_home` | Directorio de datos de Jenkins dentro del contenedor. |
| `jenkins_data` | Volumen persistente para jobs, usuarios, plugins, herramientas e historial. |
| `restart: unless-stopped` | Política de reinicio del contenedor. |
| `sonarqube:community` | Imagen de SonarQube Community Build. |
| `127.0.0.1:9000:9000` | Publica SonarQube únicamente en el equipo local. |
| `sonarqube_data`, `sonarqube_extensions`, `sonarqube_logs` | Persistencia de datos, extensiones y logs de SonarQube. |
| `SONAR_ES_BOOTSTRAP_CHECKS_DISABLE` | Desactiva comprobaciones de arranque de Elasticsearch para el laboratorio local. |

El nombre explícito del volumen corresponde al volumen comprobado durante el laboratorio. El fichero Compose definitivo del repositorio es la referencia para el arranque; este ejemplo documenta la configuración utilizada, no una inspección de la última revisión del fichero.

```bash
docker compose up -d
docker compose ps
```

| Servicio | URL desde el navegador | URL interna Docker |
| --- | --- | --- |
| Jenkins | <http://localhost:8083> | `http://jenkins:8080` |
| SonarQube | <http://localhost:9000> | `http://sonarqube:9000` |

Ambos servicios comparten la red por defecto de Compose. Para añadir SonarQube a una instalación existente sin recrear Jenkins: `docker compose up -d sonarqube`. Se utiliza H2 integrada, solo para el laboratorio; en producción se requiere una base de datos soportada y una configuración apropiada de Elasticsearch. Las etiquetas de imágenes no fijan una versión inmutable.

> [!IMPORTANT]
> No ejecutar `docker compose down -v` si se quiere conservar la configuración, historial y resultados de Jenkins y SonarQube. El fichero Compose define la infraestructura; los datos residen en los volúmenes persistentes.

### 4. Configuración inicial de Jenkins

En el primer arranque aparece la pantalla **Unlock Jenkins**. Recuperar la contraseña inicial mediante:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Introducir la contraseña en el navegador, seleccionar **Install suggested plugins**, crear un usuario administrador y establecer la URL de Jenkins en `http://localhost:8083/`.

No incluir la contraseña inicial ni las credenciales de administración en el repositorio.

### 5. Plugins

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

Se ha utilizado la instalación de plugins sugeridos. Git, JUnit y la configuración de pipelines forman parte del entorno de trabajo del laboratorio; no se ha comprobado individualmente el inventario completo de plugins ni sus versiones. En la fase 5 se instaló explícitamente SonarQube Scanner desde **Manage Jenkins → Plugins → Available plugins** y se reinició Jenkins.

Para trabajar en inglés, instalar o habilitar el plugin **Locale**, acceder a **Manage Jenkins → Appearance**, establecer `en_US` y activar la opción de ignorar el idioma del navegador. La ubicación de esta configuración puede variar con la versión del plugin.

### 6. Configurar Maven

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

## 🔧 Freestyle Job

### 1. Crear el job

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

### 2. Integración con GitHub (SCM)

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

### 3. Compilación, testing y empaquetado con Maven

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

### 4. Publicación de informes JUnit

En **Configure → Post-build Actions → Publish JUnit test result report**:

| Campo | Valor |
| --- | --- |
| Test report XMLs | `target/surefire-reports/*.xml` |
| Allow empty results | Desactivado |

Maven Surefire ejecuta los tests y genera los informes XML. El plugin JUnit de Jenkins los interpreta para mostrar tests superados, fallidos, omitidos, duración y evolución entre builds.

Los informes se publican también cuando un test falla, lo que permite identificar el método afectado desde **Test Result**, sin depender exclusivamente del Console Output.

### 5. Archivado de artefactos y fingerprints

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

## 🧪 Testing y control de fallos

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

### 🔴 Simulación de un build fallido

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

### ✅ Pruebas realizadas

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

### 🧭 Buenas prácticas de control de versiones

Durante el ejercicio de reversión se comprobó la importancia de mantener commits pequeños y específicos: un commit de prueba incluía también `docker-compose.yml`, por lo que su reversión eliminó ese fichero. La configuración de Jenkins se conservó en el volumen y el Compose se recuperó posteriormente.

Conviene separar cambios de infraestructura, código de aplicación, tests y pipelines. Antes de revertir un commit, revisar su contenido con `git show --stat <commit>`; antes de crear uno nuevo, comprobar los archivos seleccionados con `git diff --cached --name-only`. En los ejercicios de fallo intencionado, seleccionar únicamente el fichero de test afectado.

## 📜 Declarative Pipeline y Pipeline as Code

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
| `failure` | Ejecutar acciones específicas ante un fallo (disponible, no configurada). |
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

La retención puede respetar builds protegidos u otras excepciones de Jenkins. Se ha comprobado la aparición de timestamps en el Console Output; no se ha forzado el timeout ni verificado individualmente la purga de builds o la cola de ejecuciones concurrentes.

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

`APP_VERSION` identifica cada ejecución mediante una versión derivada del número de build. Todavía no modifica la versión del `pom.xml` ni el nombre del JAR generado. Se utilizará más adelante para etiquetar imágenes Docker y facilitar la trazabilidad de los despliegues.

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

El parámetro se consulta mediante `params.DEPLOY_ENV`. Jenkins presenta el formulario **Build with Parameters**, que permite seleccionar el entorno al iniciar el build. El primer valor (`development`) es el predeterminado y se utiliza en las ejecuciones automáticas de este laboratorio.

Al introducir o modificar parámetros en el `Jenkinsfile`, una ejecución puede ser necesaria para actualizar la configuración del job y mostrar el nuevo formulario. Los cambios ordinarios de etapas no deberían requerir dos builds.

### 4.8. Ejecución condicional (`when`)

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

La etapa de producción solicita una aprobación antes del despliegue simulado:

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
> Los despliegues son simulaciones mediante `echo`. Seleccionar `production` no despliega ninguna aplicación real. Los permisos de aprobación y la promoción de un mismo artefacto entre entornos se deberán abordar antes de implementar CD real.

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

Se comprobó que las dos ramas comenzaban a las `10:22:12`, confirmando su ejecución simultánea. Ambas utilizan el mismo nodo y workspace; paralelismo no implica necesariamente máquinas diferentes. En un pipeline real deben evitarse escrituras concurrentes incompatibles sobre los mismos ficheros.

`failFast true` solicita la interrupción de las demás ramas cuando una falla. Para practicarlo se modificó temporalmente `Code Quality` con `sleep 2` y `exit 1`, y `Security Scan` con `sleep 30`. El resultado observado fue:

```text
ERROR: script returned exit code 1
Finished: FAILURE
```

No se conservó el fragmento del log que confirmaría la interrupción anticipada de `Security Scan`. Después se restauraron ambos `sleep 3`, manteniendo `failFast true`, y se recuperó el estado `SUCCESS`.

Este ejemplo corresponde a la fase 4. En la fase 5 se sustituyó `Code Quality` por el análisis real de SonarQube; `Security Scan` sigue siendo una simulación.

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

Resultado confirmado: `Started by an SCM change`. Las consultas pueden revisarse desde **Polling Log**. Los builds automáticos utilizan `development` como valor predeterminado, por lo que no entran en las etapas de despliegue simulado.

### 4.13. Flujo completo del pipeline actual (actualizado tras la fase 5)

```mermaid
flowchart TD
    G[GitHub: main] --> C[Checkout]
    M[Build with Parameters] --> C
    C --> I[Build Information]
    I --> K[Credentials Demo]
    K --> B[Compile]
    B --> T[Test + informe JaCoCo XML]
    T --> Q{Quality Checks - parallel}
    Q --> CQ[Code Quality - SonarScanner for Maven]
    Q --> SS[Security Scan - simulado]
    CQ --> QG{Quality Gate}
    SS --> QG
    QG -->|OK| P[Package]
    QG -->|ERROR| XQ[Pipeline interrumpido]
    XQ --> POST
    P --> D{DEPLOY_ENV}
    D -->|development| F[Fin de etapas]
    D -->|staging| S[Deploy to Staging - simulado]
    D -->|production| A{Aprobación manual}
    A -->|Deploy| PR[Deploy to Production - simulado]
    A -->|Abort| X[Build abortado]
    S --> F
    PR --> F
    F --> POST[Post: JUnit siempre, artefactos si SUCCESS]
    X --> POST
```

Las dos ramas de `Quality Checks` deben terminar correctamente y el Quality Gate debe devolver `OK` para continuar a `Package`. Ante un fallo, las etapas posteriores normalmente se omiten y se ejecutan las acciones `post` aplicables.

### 4.14. Jenkinsfile de referencia (actualizado tras la fase 5)

El siguiente código reúne los cambios realizados hasta completar la fase 5, con indentación normalizada. El fichero `Jenkinsfile` versionado en el repositorio es la referencia de ejecución.

```groovy
// Jenkins CI/CD Playground - Declarative Pipeline
pipeline {
    agent any

    options {
        timestamps()
        timeout(time: 10, unit: 'MINUTES')
        disableConcurrentBuilds()
        buildDiscarder(logRotator(
            numToKeepStr: '10',
            artifactNumToKeepStr: '5'
        ))
    }

    triggers {
        pollSCM('H/2 * * * *')
    }

    tools {
        maven 'Maven 3'
    }

    parameters {
        choice(
            name: 'DEPLOY_ENV',
            choices: ['development', 'staging', 'production'],
            description: 'Select the deployment environment'
        )
    }

    environment {
        APP_NAME = 'jenkins-ci-cd-playground'
        APP_VERSION = "1.0.${env.BUILD_NUMBER}"
    }

    stages {
        stage('Build Information') {
            steps {
                echo "Build number: ${env.BUILD_NUMBER}"
                echo "Job name: ${env.JOB_NAME}"
                echo "Git commit: ${env.GIT_COMMIT}"
                echo "Workspace: ${env.WORKSPACE}"
                echo "Node: ${env.NODE_NAME}"
                echo "Build URL: ${env.BUILD_URL}"
                echo "Application: ${env.APP_NAME}"
                echo "Version: ${env.APP_VERSION}"
                echo "Environment: ${params.DEPLOY_ENV}"
            }
        }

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

        stage('Compile') {
            steps {
                sh 'mvn clean compile'
            }
        }

        stage('Test') {
            steps {
                sh 'mvn test'
            }
        }

        stage('Quality Checks') {
            failFast true
            parallel {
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
                stage('Security Scan') {
                    steps {
                        echo 'Scanning security vulnerabilities...'
                        sh 'sleep 3'
                    }
                }
            }
        }

        stage('Quality Gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }

        stage('Package') {
            steps {
                sh 'mvn package -DskipTests'
            }
        }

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
    }

    post {
        always {
            junit 'target/surefire-reports/*.xml'
        }
        success {
            archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
        }
    }
}
```

### 4.15. Resultados y conceptos practicados

| Comprobación | Resultado |
| --- | --- |
| Pipeline as Code desde GitHub | ✅ SUCCESS |
| Compilación, tests y empaquetado separados | ✅ SUCCESS |
| Informes JUnit, artefactos y fingerprints | ✅ Comprobados |
| Timestamps | ✅ Comprobados |
| Timeout, exclusión de builds concurrentes y retención | ✅ Configurados; límites no forzados |
| Variables de Jenkins y variables propias | ✅ Comprobadas |
| Parámetros de ejecución | ✅ Selección de `staging` comprobada |
| Ejecución condicional | ✅ Etapa ejecutada y omitida según el parámetro |
| Aprobación manual de producción simulada | ✅ SUCCESS |
| Ejecución paralela | ✅ Inicio simultáneo comprobado |
| `failFast` y fallo intencionado | ✅ FAILURE observado; interrupción anticipada no confirmada en el log conservado |
| Restauración después del fallo | ✅ SUCCESS |
| Inyección y enmascaramiento de credenciales | ✅ Comprobados |
| Automatización mediante `pollSCM` | ✅ Build iniciado por cambio en SCM |

## 🔍 Fase 5 — SonarQube, Quality Gates y JaCoCo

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
- La rama paralela `Security Scan` conserva `sleep 3`: no realiza un escaneo independiente de vulnerabilidades.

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

Los números corresponden a la captura de la instalación del 22/12/2026 y pueden variar con actualizaciones. Los perfiles `Built-in` son mantenidos por SonarQube. Para personalizar reglas se puede crear un perfil propio a partir de uno existente. En este laboratorio se ha mantenido `Sonar way core`; no se ha creado un Quality Profile personalizado.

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
| Escaneo independiente de dependencias vulnerables | ⏳ Simulado, pendiente de integrar |
| Despliegue real | ⏳ Pendiente |

## 🐳 Fase 6 — Docker y entrega continua (pendiente)

La siguiente fase comenzará con un `Dockerfile` para ejecutar el JAR generado por Maven. Aún no se ha confirmado su creación ni la construcción de la imagen de la aplicación. La infraestructura Docker Compose de Jenkins y SonarQube ya está operativa; no debe confundirse con la contenerización y el despliegue de la aplicación.

| Fase | Objetivo | Estado |
| --- | --- | --- |
| 6.1 | Crear Dockerfile de la aplicación | ⏳ Pendiente de confirmar |
| 6.2 | Construir y comprobar la imagen localmente | ⏳ Pendiente |
| 6.3 | Configurar el acceso a Docker desde Jenkins | ⏳ Pendiente |
| 6.4 | Automatizar la construcción de imágenes | ⏳ Pendiente |
| 6.5 | Versionar imágenes mediante `APP_VERSION` | ⏳ Pendiente |
| 6.6 | Publicar imágenes en un Container Registry | ⏳ Pendiente |
| 6.7 | Automatizar el despliegue | ⏳ Pendiente |
| 6.8 | Smoke tests con Spring Boot Actuator | ⏳ Pendiente |
| 6.9 | Rollback a una versión anterior | ⏳ Pendiente |


## ⚠️ Consideraciones de seguridad y operación

- Jenkins se ejecuta en un entorno de laboratorio local, con un único nodo integrado. En producción es recomendable separar controller y agentes de ejecución y limitar los ejecutores del controller.
- No versionar contraseñas, tokens, claves privadas ni secretos. Utilizar Jenkins Credentials y limitar su alcance y los permisos de acceso. El enmascaramiento de logs no garantiza que un secreto no pueda ser extraído por código no confiable.
- El puerto de Jenkins se publica únicamente en `127.0.0.1`. En producción se debe configurar un acceso autenticado y protegido mediante HTTPS, junto con permisos adecuados.
- Los volúmenes persistentes contienen información sensible y deben protegerse y respaldarse según las necesidades del entorno. H2, HTTP interno y la desactivación de comprobaciones de Elasticsearch son decisiones exclusivas del laboratorio; no constituyen una configuración de producción.
- Se han configurado políticas de retención (10 builds y artefactos de 5 builds), timeout y exclusión de ejecuciones concurrentes.
- Los builds pueden lanzarse manualmente o mediante `pollSCM`. No hay webhook de GitHub; el webhook interno de SonarQube sí está configurado. Mantener la validación de URLs habilitada y permitir únicamente la IP privada necesaria de Jenkins.
- El análisis de calidad y el bloqueo por Quality Gate son reales. La rama de análisis independiente de vulnerabilidades y los despliegues son simulados. La aprobación manual no sustituye los controles de acceso, la verificación de artefactos ni las estrategias de rollback.
- La versión de build todavía es independiente de la versión Maven. En un flujo de entrega real conviene promover el mismo artefacto inmutable entre entornos, en lugar de recompilarlo para cada despliegue.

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
- [ ] Crear el Dockerfile de la aplicación y comprobar la imagen localmente.
- [ ] Incorporar un análisis real de vulnerabilidades.
- [ ] Mejorar la gestión de errores y las notificaciones.
- [ ] Habilitar Docker en Jenkins y automatizar la construcción, etiquetado y publicación de imágenes en un Container Registry.
- [ ] Practicar webhooks de GitHub, Multibranch Pipelines y agentes independientes.
- [ ] Desplegar la aplicación, ejecutar smoke tests con Actuator y practicar rollback.
- [ ] Explorar despliegues en Kubernetes mediante Helm.

## 👨‍💻 Autor

**Rubén Marín** — [rmarintech](https://github.com/rmarintech)
