pipeline {
    agent any

    stages {

        stage('Build WAR') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t myapp:v2 .'
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh 'minikube kubectl apply -f deployment.yaml'
                sh 'minikube kubectl apply -f service.yaml'
            }
        }
    }
}
