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

El siguiente paso es ejecutar el primer **Declarative Pipeline** definido mediante un `Jenkinsfile`, trasladando la configuración del job al repositorio de código fuente.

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
| 4 | Declarative Pipeline y Pipeline as Code | 🚧 Jenkinsfile inicial preparado; ejecución pendiente |
| 5 | Automatización avanzada, calidad, imágenes Docker y despliegue | ⏳ Pendiente |

## 🏗️ Arquitectura actual

```mermaid
flowchart LR
    DEV[Desarrollador] -->|Git push| GH[GitHub: rama main]
    DEV -->|Build Now| J[Jenkins Controller]
    GH -->|Checkout| W
    subgraph D[Contenedor Jenkins - Docker]
        J --> E[Nodo integrado / Executor]
        E --> W[Workspace]
        W --> M[Maven: clean package]
        M --> T[Tests JUnit]
        T -->|OK| P[JAR ejecutable]
        T --> R[Informes XML]
        R --> J
        P --> A[Artefactos archivados y fingerprints]
    end
    J -.-> V[(Volumen jenkins_data)]
    A -.-> V
```

Jenkins descarga el código de la rama `main` del repositorio GitHub y ejecuta Maven dentro del contenedor Linux. Los informes de tests y el JAR quedan asociados al build correspondiente. La configuración, los plugins, las instalaciones de herramientas y el historial de Jenkins se conservan en un volumen Docker.

En esta primera fase los builds se lanzan manualmente mediante **Build Now**. Todavía no se han configurado webhooks ni despliegues automáticos.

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

El endpoint de Actuator permitirá implementar más adelante smoke tests para verificar la salud de la aplicación después de un despliegue. En esta fase todavía no se realiza un despliegue desde Jenkins.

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
| Credentials Binding | Gestión de credenciales para futuras etapas del pipeline. |

Se ha utilizado la instalación de plugins sugeridos. Git, JUnit y la configuración de pipelines forman parte del entorno de trabajo del laboratorio; no se ha comprobado individualmente el inventario completo de plugins ni sus versiones.

Para trabajar en inglés, instalar o habilitar el plugin **Locale**, acceder a **Manage Jenkins → Appearance**, establecer `en_US` y activar la opción de ignorar el idioma del navegador. La ubicación de esta configuración puede variar con la versión del plugin.

### 6. Configurar Maven

En el primer job se comprobó que la imagen de Jenkins ya disponía de Java y Git, pero no de `mvn` en el PATH.

Acceder a **Manage Jenkins → Tools → Maven installations → Add Maven**:

| Campo | Valor |
| --- | --- |
| Name | `Maven-3` (o el nombre exacto de la instalación creada) |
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

El Freestyle Job permite aprender la mecánica de Jenkins, pero su configuración reside principalmente en la propia instancia de Jenkins. Un `Jenkinsfile` permite conservar la definición del pipeline junto al código y revisar sus cambios mediante Git.

Se ha preparado el primer `Jenkinsfile` en la raíz del proyecto:

```groovy
pipeline {
    agent any

    tools {
        maven 'Maven-3'
    }

    stages {
        stage('Build and Test') {
            steps {
                sh 'mvn clean test'
            }
        }
    }
}
```

| Directiva | Finalidad |
| --- | --- |
| `pipeline` | Define un pipeline declarativo. |
| `agent any` | Permite ejecutar el pipeline en cualquier nodo disponible. |
| `tools` | Solicita la instalación de Maven configurada en Jenkins. |
| `stages` / `stage` | Organiza las operaciones en etapas. |
| `steps` / `sh` | Ejecuta los comandos de cada etapa en el entorno Linux. |

Adaptar `Maven-3` si el nombre real de la herramienta configurada es distinto.

### Próxima configuración (todavía pendiente de ejecutar)

Crear un job de tipo **Pipeline**, independiente del Freestyle Job, con estos parámetros:

| Campo | Valor |
| --- | --- |
| Name | `jenkins-playground-pipeline` |
| Definition | Pipeline script from SCM |
| SCM | Git |
| Repository URL | `https://github.com/rmarintech/jenkins-ci-cd-playground.git` |
| Credentials | None |
| Branch Specifier | `*/main` |
| Script Path | `Jenkinsfile` |
| Lightweight checkout | Activado |

Antes de ejecutar el job, comprobar que el `Jenkinsfile` está versionado y disponible en la rama remota `main`. Jenkins recuperará el pipeline desde el repositorio; su primer objetivo será compilar y ejecutar los tests. La publicación JUnit y el archivado de artefactos se incorporarán al pipeline posteriormente; hasta ahora están configurados únicamente en el Freestyle Job.

## ⚠️ Consideraciones de seguridad y operación

- Jenkins se ejecuta en un entorno de laboratorio local, con un único nodo integrado. En producción es recomendable separar controller y agentes de ejecución y limitar los ejecutores del controller.
- No versionar contraseñas, tokens, claves privadas ni secretos. Para acceder a repositorios privados y otros servicios se utilizará el sistema de credenciales de Jenkins.
- El puerto de Jenkins se publica únicamente en `127.0.0.1`. En producción se debe configurar un acceso autenticado y protegido mediante HTTPS, junto con permisos adecuados.
- El volumen persistente contiene información sensible y debe protegerse y respaldarse según las necesidades del entorno.
- Las políticas de retención de builds y artefactos son importantes para evitar que el almacenamiento crezca indefinidamente; todavía no se han configurado en el laboratorio.
- Los builds actuales se lanzan manualmente. No se ha configurado todavía el disparo automático desde GitHub, ni un pipeline de despliegue a producción.

## 🗺️ Próximos pasos

- [ ] Ejecutar el primer Declarative Pipeline desde GitHub.
- [ ] Separar checkout, compilación, testing y empaquetado en etapas.
- [ ] Publicar resultados JUnit y archivar artefactos desde el Jenkinsfile.
- [ ] Gestionar acciones posteriores al build, fallos y notificaciones.
- [ ] Configurar credenciales, variables de entorno y secretos.
- [ ] Integrar SonarQube y Quality Gates.
- [ ] Construir y publicar imágenes Docker.
- [ ] Automatizar builds mediante webhooks y Multibranch Pipelines.
- [ ] Practicar agents, ejecución paralela y políticas de retención.
- [ ] Desplegar la aplicación, ejecutar smoke tests con Actuator y practicar rollback.
- [ ] Explorar despliegues en Kubernetes mediante Helm.

## 👨‍💻 Autor

**Rubén Marín** — [rmarintech](https://github.com/rmarintech)
