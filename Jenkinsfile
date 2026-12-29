// docker inspect --format '{{.Image}}' playground-staging
// docker inspect --format '{{.Image}}' playground-production
// docker image inspect --format '{{json .RepoDigests}}' "$(docker inspect --format '{{.Image}}' playground-staging)"
// docker image inspect --format '{{json .RepoDigests}}' "$(docker inspect --format '{{.Image}}' playground-production)"
// docker inspect --format '{{.Name}} {{.Image}}' playground-staging playground-production
// docker images --filter "reference=jenkins-ci-cd-playground:*" --filter "reference=ghcr.io/rmarintech/jenkins-ci-cd-playground:*"

String getPreviousImage(String containerName) {
    String imageId = ''

    // withEnv Permite definir variables de entorno temporalmente dentro de un bloque de Jenkins.
    withEnv(["TARGET_CONTAINER=${containerName}"]) {
        imageId = sh(
            script: '''
                CONTAINER_ID=$(docker container ls -aq --filter "name=^/$TARGET_CONTAINER$")

                if [ -n "$CONTAINER_ID" ]; then
                    docker inspect --format '{{.Image}}' "$CONTAINER_ID"
                fi
            ''',
            returnStdout: true
        ).trim()
    }

    return imageId
}

void pullImage(String image) {
    withEnv(["TARGET_IMAGE=${image}"]) {

        withCredentials([
            usernamePassword(
                credentialsId: 'ghcr-credentials',
                usernameVariable: 'GHCR_USER',
                passwordVariable: 'GHCR_TOKEN'
            )
        ]) {
            // set -x	Activa el trazado de comandos.
            // set +x	Desactiva el trazado de comandos.
            // trap     Registra un comando que se ejecutará cuando termine el shell, tanto si finaliza correctamente como si se produce un error ordinario.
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
                docker pull "$TARGET_IMAGE"
            '''
        }
    }
}

void deployContainer(String containerName, String image, int port) {
    withEnv([
        "TARGET_CONTAINER=${containerName}",
        "TARGET_IMAGE=${image}",
        "TARGET_PORT=${port}"
    ]) {
        sh '''
            if docker container inspect "$TARGET_CONTAINER" >/dev/null 2>&1; then
                docker rm -f "$TARGET_CONTAINER"
            fi

            docker run -d \
                --name "$TARGET_CONTAINER" \
                -p "127.0.0.1:$TARGET_PORT:8080" \
                "$TARGET_IMAGE"
        '''
    }
}

void smokeTest(String containerName) {
    // Utilizamos el puerto 8080 porque el contenedor temporal comparte la red del contenedor de staging.
    withEnv(["TARGET_CONTAINER=${containerName}"]) {
        sh '''
            docker run --rm \
                --network "container:$TARGET_CONTAINER" \
                curlimages/curl:8.24.0 \
                --fail \
                --retry 15 \
                --retry-connrefused \
                --retry-delay 2 \
                --max-time 5 \
                http://127.0.0.1:8080/actuator/health/readiness
        '''
    }
}

void rollback(String containerName, String previousImage, int port) {
    if (!previousImage?.trim()) {
         echo "No previous image available for ${containerName}"

            // eliminar el contenedor fallido y recuperar el estado inicial: ningún contenedor desplegado
            withEnv(["TARGET_CONTAINER=${containerName}"]) {
                sh '''
                    CONTAINER_ID=$(docker container ls -aq --filter "name=^/$TARGET_CONTAINER$")

                    if [ -n "$CONTAINER_ID" ]; then
                        docker rm -f "$CONTAINER_ID"
                    fi
                '''
            }

            echo "First deployment failed. Initial state restored for ${containerName}"
        return
    }

    echo "Rolling back ${containerName} to ${previousImage}"

    withEnv(["PREVIOUS_IMAGE=${previousImage}"]) {
        sh '''
            docker image inspect "$PREVIOUS_IMAGE" >/dev/null
        '''
    }

    deployContainer(containerName, previousImage, port)

    smokeTest(containerName)

    echo "Rollback completed successfully for ${containerName}"
}


// Jenkins CI/CD Playground - Declarative Pipeline
pipeline {
    agent any

    options {
        timestamps() //Añade marcas temporales a los logs.

        timeout(time: 10, unit: 'MINUTES') // Cancela el pipeline si supera los 10 minutos.

        disableConcurrentBuilds() // Evita ejecuciones simultáneas del mismo Job

        buildDiscarder(logRotator( // Limita el historial a 10 builds y los artefactos a los 5 builds más recientes.
            numToKeepStr: '10',
            artifactNumToKeepStr: '5'
        ))
    }

    triggers {
        pollSCM('H/2 * * * *') // Jenkins comprobará cada 2 mins si existen cambios en el repositorio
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
        string(
            name: 'STAGING_BUILD_NUMBER',
            defaultValue: '',
            description: 'Staging build number to promote to production',
            trim: true
        )
        booleanParam(
            name: 'KEEP_STAGING_BUILD',
            defaultValue: false,
            description: 'Preserve this staging build and its artifacts for future promotion'
        )
        choice(
            name: 'LOCAL_IMAGE_CLEANUP',
            choices: ['none', 'dry-run', 'apply'],
            description: 'Local Docker image retention policy'
        )
    }

    environment {
        APP_NAME = 'jenkins-ci-cd-playground'
        APP_VERSION = "1.0.${env.BUILD_NUMBER}"
    }

    stages {

        stage('Build Information') {
                steps {
                    echo " >>>>>>>>>>>>>>> STAGE: [Build Information] <<<<<<<<<<<<<<< "
                    echo " >>>>>>>>>>>>>>> Mostrar los datos del build, el commit y el entorno para garantizar la trazabilidad de la ejecución."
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
                echo " >>>>>>>>>>>>>>> STAGE: [Credentials Demo] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Comprobar el acceso seguro a las credenciales de Jenkins sin exponer su contenido."
                withCredentials([ // withCredentials: recupera temporalmente la credencial.
                    string(credentialsId: 'demo-api-token', // credentialsId: identifica la credencial almacenada en Jenkins.
                           variable: 'API_TOKEN') // variable: nombre de la variable de entorno que contendrá el secreto.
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
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Compile] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Compilar el código Java con Maven para detectar errores de compilación."
                sh 'mvn clean compile'
            }
        }

        stage('Test') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Test] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Ejecutar los tests automatizados y generar el informe de cobertura con JaCoCo."
                sh 'mvn test'
            }
        }

        stage('Quality Checks') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }

            failFast true //Si falla una rama la otra se interrumpe

            parallel {
                stage('Code Quality') {
                    steps {
                        echo " >>>>>>>>>>>>>>> STAGE: [Code Quality] <<<<<<<<<<<<<<< "
                        echo " >>>>>>>>>>>>>>> Analizar la calidad del código con SonarQube y enviar los resultados para su evaluación."
                       withSonarQubeEnv('SonarQube') {
                                   sh '''
                                       mvn org.sonarsource.scanner.maven:sonar-maven-plugin:5.5.0.6356:sonar \
                                           -Dsonar.projectKey=jenkins-ci-cd-playground
                                   '''
                               }
                    }
                }

                stage('SourceCode Security Scan') {
                    steps {
                            echo " >>>>>>>>>>>>>>> STAGE: [SourceCode Security Scan] <<<<<<<<<<<<<<< "
                            echo " >>>>>>>>>>>>>>> Analizar los ficheros versionados del repositorio con Trivy para detectar secretos y configuraciones inseguras, y archivar el informe."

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
                        }
                        post {
                            success {
                                archiveArtifacts artifacts: 'trivy-mysourcecode-report.json',
                                                 fingerprint: true
                            }
                        }
                }
            }
        }

        stage('Quality Gate') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Quality Gate] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Comprobar los criterios de calidad definidos en SonarQube y detener el pipeline si no se cumplen."
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true // Espera el resultado del Quality Gate de SonarQube.Interrumpe el pipeline si no se supera el Quality Gate.
                }
            }
        }

        stage('SourceCode Security Gate') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [SourceCode Security Gate] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Evaluar los secretos y configuraciones inseguras detectados en el codigo fuente antes de construir la imagen Docker."

                script {
                    def report = readJSON file: 'trivy-mysourcecode-report.json',
                                          returnPojo: true

                    if (report.ArtifactType != 'filesystem') {
                        error('Invalid Trivy filesystem report')
                    }

                    int secrets = 0
                    int high = 0
                    int critical = 0

                    for (def result : (report.Results ?: [])) {

                        secrets += (result.Secrets ?: []).size()

                        for (def misconfig : (result.Misconfigurations ?: [])) {

                            if (misconfig.Status == 'FAIL') {

                                if (misconfig.Severity == 'HIGH') {
                                    high++
                                }

                                if (misconfig.Severity == 'CRITICAL') {
                                    critical++
                                }
                            }
                        }
                    }

                    echo "Secrets detected: ${secrets}"
                    echo "HIGH misconfigurations: ${high}"
                    echo "CRITICAL misconfigurations: ${critical}"

                    if (secrets > 0 || high > 0 || critical > 0) {
                        error("SourceCode Security Gate FAILED: SECRETS=${secrets}, HIGH=${high}, CRITICAL=${critical}")
                    }

                    echo 'SourceCode Security Gate PASSED'
                }
            }
        }

        stage('Package') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Package] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Empaquetar la aplicación en un JAR sin repetir los tests ya ejecutados."
                sh 'mvn package -DskipTests'
            }
        }

        stage('Build Docker Image') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Build Docker Image] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Construir una imagen Docker versionada de la aplicación comprobando si hay una imagen base más reciente."
                // --pull obliga a Docker a comprobar si existe una versión más reciente de la imagen base. (solucionar vulnerabilidades)
                sh 'docker build --pull -t "$APP_NAME:$APP_VERSION" .'
            }
        }

        stage('Trivy Security Scan') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                    echo " >>>>>>>>>>>>>>> STAGE: [Trivy Security Scan] <<<<<<<<<<<<<<< "
                    echo " >>>>>>>>>>>>>>> Analizar las vulnerabilidades de la imagen Docker con Trivy y archivar el informe JSON."

                    sh '''
                        docker compose -p jenkins-ci-cd-playground run --rm --no-deps -T trivy image \
                            --image-src docker \
                            --scanners vuln \
                            --format json \
                            --exit-code 0 \
                            "$APP_NAME:$APP_VERSION" > trivy-report.json
                    '''
                }
                post {
                    success {
                        archiveArtifacts artifacts: 'trivy-report.json',
                                         fingerprint: true
                    }
                }
        }

        stage('Security Gate') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
             steps {
                    echo " >>>>>>>>>>>>>>> STAGE: [Security Gate] <<<<<<<<<<<<<<< "
                    echo " >>>>>>>>>>>>>>> Evaluar el informe de Trivy y bloquear la publicación si existen vulnerabilidades HIGH o CRITICAL."

                    script {
                        def report = readJSON file: 'trivy-report.json',
                                              returnPojo: true

                        if (!(report.Results instanceof List) || report.Results.isEmpty()) {
                            error('Invalid or empty Trivy report')
                        }

                        int high = 0
                        int critical = 0

                        for (def result : report.Results) {
                            for (def vulnerability : (result.Vulnerabilities ?: [])) {

                                if (vulnerability.Severity == 'HIGH') {
                                    high++
                                }

                                if (vulnerability.Severity == 'CRITICAL') {
                                    critical++
                                }
                            }
                        }

                        echo "HIGH vulnerabilities: ${high}"
                        echo "CRITICAL vulnerabilities: ${critical}"

                        if (high > 0 || critical > 0) {
                            error("Security Gate FAILED: HIGH=${high}, CRITICAL=${critical}")
                        }

                        echo 'Security Gate PASSED'
                    }
                }
        }

        stage('Push Docker Image') {
            when {
                expression {
                    params.DEPLOY_ENV != 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Push Docker Image] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Publicar la imagen validada por los controles de calidad y vulnerabilidades en GitHub Container Registry."
                withCredentials([
                    usernamePassword(
                        credentialsId: 'ghcr-credentials',
                        usernameVariable: 'GHCR_USER',
                        passwordVariable: 'GHCR_TOKEN'
                    )
                ]) {
                    // trap cleanup EXIT	Ejecutar la limpieza al finalizar el shell, incluso ante errores ordinarios:
                    // mktemp: Al exportar DOCKER_CONFIG al tempdir, indicamos a Docker que utilice ese directorio en lugar del predeterminado.
                    // rm: eliminamos el dir con las credenciales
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
                        docker tag "$APP_NAME:$APP_VERSION" "ghcr.io/rmarintech/$APP_NAME:$APP_VERSION"
                        docker push "ghcr.io/rmarintech/$APP_NAME:$APP_VERSION"

                    '''
                }
            }
        }

        stage('Deploy to Staging') {
            when {
                expression {
                    params.DEPLOY_ENV == 'staging'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Deploy to Staging] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Desplegar la imagen en staging conservando la referencia anterior para permitir un rollback."
                script {
                    env.PREVIOUS_STAGING_IMAGE = getPreviousImage('playground-staging')
                    echo "Previous staging image: ${env.PREVIOUS_STAGING_IMAGE}"
                }

                script {
                    pullImage("ghcr.io/rmarintech/${env.APP_NAME}:${env.APP_VERSION}")
                }

                script {
                    env.STAGING_ROLLBACK_REQUIRED = 'true'
                }

                // Activamos el rollback únicamente después de descargar correctamente la imagen.
                script {
                    deployContainer(
                        'playground-staging',
                        "ghcr.io/rmarintech/${env.APP_NAME}:${env.APP_VERSION}",
                        8085
                    )
                }
            }
        }

        stage('Staging Smoke Test') {
            when {
                expression {
                    params.DEPLOY_ENV == 'staging'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Staging Smoke Test] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Comprobar que la aplicación está disponible en staging y archivar el digest de la imagen validada."
                // Si el smoke test es correcto, ya no necesitamos realizar un rollback.
                script {
                    smokeTest('playground-staging')
                    env.STAGING_ROLLBACK_REQUIRED = 'false'
                }

                script {
                    env.VALIDATED_STAGING_IMAGE = sh(
                        script: '''
                            IMAGE_ID=$(docker inspect --format '{{.Image}}' playground-staging)

                            docker image inspect \
                                --format '{{range .RepoDigests}}{{println .}}{{end}}' \
                                "$IMAGE_ID" |
                                grep "^ghcr.io/rmarintech/$APP_NAME@sha256:"
                        ''',
                        returnStdout: true
                    ).trim()

                    if (env.VALIDATED_STAGING_IMAGE.readLines().size() != 1) {
                        error('Expected exactly one GHCR image digest')
                    }

                    echo "Validated staging image: ${env.VALIDATED_STAGING_IMAGE}"

                    writeFile(
                        file: 'validated-staging-image.txt',
                        text: env.VALIDATED_STAGING_IMAGE
                    )
                }

                archiveArtifacts artifacts: 'validated-staging-image.txt',
                                 fingerprint: true
            }
        }

        stage('Retrieve Validated Staging Image') {
            when {
                expression {
                    params.DEPLOY_ENV == 'production'
                }
            }
            steps {

                echo " >>>>>>>>>>>>>>> STAGE: [Retrieve Validated Staging Image] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Recuperar el digest archivado del build de staging seleccionado para promover exactamente esa imagen a producción."
                script {
                    if (!(params.STAGING_BUILD_NUMBER ==~ /[1-9][0-9]*/)) {
                        error('A valid staging build number is required')
                    }
                }

                copyArtifacts(
                    projectName: env.JOB_NAME,
                    selector: specific(params.STAGING_BUILD_NUMBER),
                    filter: 'validated-staging-image.txt',
                    fingerprintArtifacts: true
                )

                script {
                    env.PROMOTED_IMAGE = readFile(
                        'validated-staging-image.txt'
                    ).trim()

                    // Esta validación comprueba el formato y el repositorio de destino, no la autenticidad del artefacto.
                    String expectedPrefix = "ghcr.io/rmarintech/${env.APP_NAME}@sha256:"
                    if (!env.PROMOTED_IMAGE.startsWith(expectedPrefix) || !(env.PROMOTED_IMAGE.substring(expectedPrefix.length()) ==~ /[0-9a-f]{64}/)) {
                        error('Invalid image digest for production promotion')
                    }
                    echo "Image selected for promotion: ${env.PROMOTED_IMAGE}"
                }
            }
        }

        stage('Deploy to Production') {
            when {
                expression {
                    params.DEPLOY_ENV == 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Deploy to Production] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Solicitar aprobación manual y desplegar en producción la imagen validada en staging sin reconstruirla, conservando la referencia anterior para rollback."
                input message: "Promote staging build #${params.STAGING_BUILD_NUMBER} to production?\nImage: ${env.PROMOTED_IMAGE}",
                      ok: 'Deploy'
                echo "Deploying ${env.PROMOTED_IMAGE} to production"

                script {
                    env.PREVIOUS_PRODUCTION_IMAGE = getPreviousImage('playground-production')
                    echo "Previous production image: ${env.PREVIOUS_PRODUCTION_IMAGE}"
                }

                script {
                    pullImage(env.PROMOTED_IMAGE)
                }

                script {
                    env.PRODUCTION_ROLLBACK_REQUIRED = 'true'
                }

                script {
                    deployContainer(
                        'playground-production',
                        env.PROMOTED_IMAGE,
                        8086
                    )
                }
            }
        }

        stage('Production Smoke Test') {
            when {
                expression {
                    params.DEPLOY_ENV == 'production'
                }
            }
            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Production Smoke Test] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Comprobar que la aplicación está disponible en producción y desactivar el rollback si la comprobación es satisfactoria."
                 script {
                    smokeTest('playground-production')
                    env.PRODUCTION_ROLLBACK_REQUIRED = 'false'
                }
            }
        }

        stage('Local Docker Image Cleanup') {
            when {
                expression {
                    params.DEPLOY_ENV == 'development' &&
                    params.LOCAL_IMAGE_CLEANUP != 'none'
                }
            }

            steps {
                echo " >>>>>>>>>>>>>>> STAGE: [Local Docker Image Cleanup] <<<<<<<<<<<<<<< "
                echo " >>>>>>>>>>>>>>> Limpieza a los builds. Ejecutada en development para separar las tareas de mantenimiento de los despliegues de staging y producción "

               // none	    Omite el stage. Opción predeterminada.
               // dry-run	Muestra qué imágenes eliminaría.
               // apply	    Ejecuta la limpieza real.
                script {
                    if (params.LOCAL_IMAGE_CLEANUP == 'apply') {
                        sh 'bash scripts/docker-image-cleanup.sh --apply'
                    } else {
                        sh 'bash scripts/docker-image-cleanup.sh --dry-run'
                    }
                }
            }
        }

    }

    post {
        always {
            script {
                    if (params.DEPLOY_ENV != 'production') {
                        junit 'target/surefire-reports/*.xml'
                    }
                }
        }

        success {
            script {
                    if (params.DEPLOY_ENV != 'production') {
                        archiveArtifacts artifacts: 'target/*.jar',
                                         fingerprint: true
                    }
                    if (params.DEPLOY_ENV == 'staging' && params.KEEP_STAGING_BUILD) {
                        // permite proteger el build y sus artefactos frente a la política normal de eliminación de Jenkins.
                        currentBuild.keepLog = true
                        echo "Staging build #${env.BUILD_NUMBER} marked to keep forever"
                    }
                }
        }

        unsuccessful {
             script {
                    if (env.STAGING_ROLLBACK_REQUIRED == 'true') {
                        rollback(
                            'playground-staging',
                            env.PREVIOUS_STAGING_IMAGE,
                            8085
                        )
                    }

                    if (env.PRODUCTION_ROLLBACK_REQUIRED == 'true') {
                        rollback(
                            'playground-production',
                            env.PREVIOUS_PRODUCTION_IMAGE,
                            8086
                        )
                    }
                }
        }
    }
}