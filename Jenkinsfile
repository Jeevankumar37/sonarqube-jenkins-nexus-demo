pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps { git 'https://github.com/<your-username>/sonarqube-jenkins-nexus-demo.git' }
        }
        stage('Build & Test') {
            steps { sh 'mvn clean verify' }
        }
        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh 'mvn sonar:sonar'
                }
            }
        }
        stage('Deploy to Nexus') {
            steps { sh 'mvn deploy' }
        }
        stage('Deploy to Server') {
            steps { sh 'bash deployment/deploy.sh' }
        }
    }
}

