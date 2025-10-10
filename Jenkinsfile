pipeline {
    agent any

    environment {
        DOCKERHUB_CREDENTIALS = credentials('dockerhub')  // ID del credential en Jenkins
        IMAGE_NAME = 'esteban889/php-app-parcial'              // Cambia por tu usuario de DockerHub
    }

    stages {
        stage('Clonar repositorio') {
            steps {
                git 'https://github.com/Esteban-Developer/php-app-parcial.git' // Cambia por tu repo
            }
        }

        stage('Construir imagen Docker') {
            steps {
                sh 'docker build -t $IMAGE_NAME:latest .'
            }
        }

        stage('Iniciar sesión en DockerHub') {
            steps {
                sh 'echo $DOCKERHUB_CREDENTIALS_PSW | docker login -u $DOCKERHUB_CREDENTIALS_USR --password-stdin'
            }
        }

        stage('Push a DockerHub') {
            steps {
                sh 'docker push $IMAGE_NAME:latest'
            }
        }

        stage('Desplegar contenedor') {
            steps {
                sh 'docker rm -f php-app || true'
                sh 'docker run -d --name php-app -p 8080:80 $IMAGE_NAME:latest'
            }
        }
    }

    post {
        success {
            echo '✅ Pipeline completado exitosamente!'
        }
        failure {
            echo '❌ Falló el pipeline'
        }
    }
}
