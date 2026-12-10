pipeline {
    agent any

    stages {

        stage('Git Checkout') {
            steps {
                echo 'Downloading code from GitHub'
                checkout scm
            }
        }

        stage('EC2 State Management') {
            steps {
                echo 'Executing EC2 Manager Script'
                sh 'bash ec2-manager.sh'
            }
        }
    }

    post {
        success {
            echo 'EC2 automation completed successfully!'
        }

        failure {
            echo 'EC2 automation failed!'
        }
    }
}
