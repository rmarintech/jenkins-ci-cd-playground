# ⚙️ Jenkins CI/CD Playground

![Java 21](https://img.shields.io/badge/Java-21-E76F00?style=flat-square&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.2.1-6DB33F?style=flat-square&logo=springboot&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-LTS-D24939?style=flat-square&logo=jenkins&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-3.9.16-C71A36?style=flat-square&logo=apachemaven&logoColor=white)
![JUnit](https://img.shields.io/badge/JUnit-5-25A162?style=flat-square&logo=junit5&logoColor=white)
![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ED?style=flat-square&logo=docker&logoColor=white)
![GitHub](https://img.shields.io/badge/SCM-GitHub-181717?style=flat-square&logo=github&logoColor=white)

Proyecto práctico para profundizar en **integración continua y entrega continua (CI/CD)** mediante Jenkins, utilizando una aplicación Java desarrollada con Spring Boot como base para los ejercicios de compilación, testing, empaquetado y, en fases posteriores, despliegue automatizado.

El laboratorio se desarrolla de forma incremental. En la primera etapa se ha instalado Jenkins con Docker, configurado un entorno de compilación y creado un **Freestyle Job** integrado con GitHub y Maven. Se han comprobado tanto los builds exitosos como los fallidos, la publicación de informes JUnit y el archivado de artefactos con fingerprints.

La segunda etapa traslada la configuración al repositorio mediante un **Declarative Pipeline** (`Jenkinsfile`). Actualmente el pipeline integra compilación, testing, publicación de resultados, archivado de artefactos, parámetros de ejecución, etapas condicionales, aprobación manual, ejecución paralela, credenciales y ejecución automática al detectar cambios en GitHub. Los controles de calidad y los despliegues todavía son simulados. El siguiente paso es integrar SonarQube.

## 🛠️ Tecnologías

| Tecnología | Finalidad |
| --- | --- |
| Java 21 | Lenguaje y entorno de ejecución |
| Spring Boot 4.2.1 | Aplicación backend REST |
| Spring Boot Actuator | Endpoint de salud para futuras comprobaciones de despliegue |
| Jenkins LTS | Automatización de builds y CI/CD |
| Docker Compose | Infraestructura local de Jenkins |
| Maven 3.9.16 | Compilación, ejecución de tests y empaquetado |
| JUnit 5 | Tests de la aplicación |
| Maven Surefire | Ejecución de tests y generación de informes XML |
| Git y GitHub | Control de versiones y origen del código fuente |

## 📚 Evolución del proyecto

| Fase | Contenido | Estado |
| --- | --- | --- |
| 1 | Aplicación Spring Boot, Actuator y tests | ✅ Completada |
| 2 | Instalación y configuración de Jenkins con Docker | ✅ Completada |
| 3 | Freestyle Job, Maven, GitHub, JUnit y artefactos | ✅ Completada |
| 4 | Declarative Pipeline, parámetros, paralelismo, credenciales y triggers | ✅ Completada |
| 5 | SonarQube y Quality Gates | ⏳ Pendiente |
| 6 | Imágenes Docker y despliegue real | ⏳ Pendiente |

## 🏗️ Arquitectura actual

```mermaid
flowchart LR
    DEV[Desarrollador] -->|Git push| GH[GitHub: rama main]
    DEV -->|Build with Parameters| J
    subgraph D[Contenedor Jenkins - Docker]
        J[Jenkins Controller] --> E[Nodo integrado / Executor]
        E --> W[Workspace]
        W --> M[Pipeline Maven]
        M --> T[Tests JUnit]
        T -->|OK| Q[Controles de calidad simulados]
        Q --> P[JAR ejecutable]
        T --> R[Informes XML]
        R --> J
        P --> A[Artefactos archivados y fingerprints]
        J --> C[Almacén de credenciales]
    end
    J -->|pollSCM cada 2 min| GH
    GH -->|Checkout| W
    J -.-> V[(Volumen jenkins_data)]
    A -.-> V
```

Jenkins descarga el código de la rama `main` y ejecuta Maven dentro del contenedor Linux. Los informes de tests y el JAR quedan asociados al build correspondiente. La configuración, los plugins, las herramientas, las credenciales y el historial de Jenkins se conservan en un volumen Docker.

El Freestyle Job se ejecuta manualmente. El Declarative Pipeline admite tanto ejecuciones manuales parametrizadas como ejecuciones automáticas mediante `pollSCM`. No se han configurado webhooks ni despliegues reales.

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
- Docker y Docker Compose para levantar Jenkins.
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

### 3. Levantar Jenkins mediante Docker Compose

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

volumes:
  jenkins_data:
    name: jenkins-ci-cd-playground_jenkins_data
```

| Elemento | Función |
| --- | --- |
| `jenkins/jenkins:lts-jdk21` | Imagen LTS de Jenkins con Java 21. |
| `127.0.0.1:8083:8080` | Publica Jenkins en el puerto 8083 del equipo local sin exponerlo a toda la red. |
| `/var/jenkins_home` | Directorio de datos de Jenkins dentro del contenedor. |
| `jenkins_data` | Volumen persistente para jobs, usuarios, plugins, herramientas e historial. |
| `restart: unless-stopped` | Política de reinicio del contenedor. |

El nombre explícito del volumen corresponde al volumen comprobado durante el laboratorio. El fichero Compose definitivo del repositorio es la referencia para el arranque; este ejemplo documenta la configuración utilizada, no una inspección de la última revisión del fichero.

```bash
docker compose up -d
docker compose ps
```

Consola Jenkins: <http://localhost:8083>

> [!IMPORTANT]
> No eliminar el volumen de Jenkins (`docker compose down -v`) si se quiere conservar la configuración y el historial. El fichero Compose define la infraestructura; los datos de Jenkins residen en el volumen.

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

Se ha utilizado la instalación de plugins sugeridos. Git, JUnit y la configuración de pipelines forman parte del entorno de trabajo del laboratorio; no se ha comprobado individualmente el inventario completo de plugins ni sus versiones.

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

Las comprobaciones de calidad y seguridad todavía son simuladas. El análisis real de código comenzará con SonarQube.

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

### 4.13. Flujo completo del pipeline actual

```mermaid
flowchart TD
    G[GitHub: main] --> C[Checkout]
    M[Build with Parameters] --> C
    C --> I[Build Information]
    I --> K[Credentials Demo]
    K --> B[Compile]
    B --> T[Test]
    T --> Q{Quality Checks - parallel}
    Q --> CQ[Code Quality - simulado]
    Q --> SS[Security Scan - simulado]
    CQ --> P[Package]
    SS --> P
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

Las dos ramas de `Quality Checks` deben terminar correctamente para continuar a `Package`. Ante un fallo, las etapas posteriores normalmente se omiten y se ejecutan las acciones `post` aplicables.

### 4.14. Jenkinsfile de referencia al finalizar la fase

El siguiente código reúne los cambios realizados durante el laboratorio. El fichero `Jenkinsfile` versionado en el repositorio es la referencia de ejecución.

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

## ⚠️ Consideraciones de seguridad y operación

- Jenkins se ejecuta en un entorno de laboratorio local, con un único nodo integrado. En producción es recomendable separar controller y agentes de ejecución y limitar los ejecutores del controller.
- No versionar contraseñas, tokens, claves privadas ni secretos. Utilizar Jenkins Credentials y limitar su alcance y los permisos de acceso. El enmascaramiento de logs no garantiza que un secreto no pueda ser extraído por código no confiable.
- El puerto de Jenkins se publica únicamente en `127.0.0.1`. En producción se debe configurar un acceso autenticado y protegido mediante HTTPS, junto con permisos adecuados.
- El volumen persistente contiene información sensible y debe protegerse y respaldarse según las necesidades del entorno.
- Se han configurado políticas de retención (10 builds y artefactos de 5 builds), timeout y exclusión de ejecuciones concurrentes.
- Los builds pueden lanzarse manualmente o mediante `pollSCM`. Los webhooks todavía no se han configurado.
- Los análisis de calidad, seguridad y despliegues son simulados. La aprobación manual no sustituye los controles de acceso, la verificación de artefactos ni las estrategias de rollback.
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
- [ ] Integrar SonarQube, Quality Profiles, SonarScanner y Quality Gates.
- [ ] Incorporar un análisis real de vulnerabilidades.
- [ ] Mejorar la gestión de errores y las notificaciones.
- [ ] Construir, etiquetar y publicar imágenes Docker.
- [ ] Practicar webhooks, Multibranch Pipelines y agentes independientes.
- [ ] Desplegar la aplicación, ejecutar smoke tests con Actuator y practicar rollback.
- [ ] Explorar despliegues en Kubernetes mediante Helm.

## 👨‍💻 Autor

**Rubén Marín** — [rmarintech](https://github.com/rmarintech)
