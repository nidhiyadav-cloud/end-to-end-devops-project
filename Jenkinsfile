pipeline {
    agent any

    environment {
        IMAGE = "nidjz2307/devops-app:build-${BUILD_NUMBER}"
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t $IMAGE .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run -d --name devops-test -p 8082:80 $IMAGE'
                sh 'sleep 5'
                sh 'curl -f http://localhost:8082'
                sh 'echo tested' 
            }
        }

        stage('Push') {
            environment {
                DOCKER = credentials('dockerhub-credentials')
            }

            steps {
                sh 'echo "$DOCKER_PSW" | docker login -u "$DOCKER_USR" --password-stdin'
                sh 'docker push $IMAGE'
            }
        }

        stage('Deploy') {
            steps {
                sh 'kubectl set image deployment/devops-deployment devops-container=$IMAGE'
            }
        }

        stage('Verify') {
            steps {
                sh 'kubectl rollout status deployment/devops-deployment --timeout=180s'
                sh 'kubectl get pods'
            }
        }
    }

   post {

      always {
         sh 'docker rm -f devops-test || true'
         sh 'docker logout || true'
      }

      success {
         emailext to: '$DEFAULT_RECIPIENTS',
                 subject: 'Build Successful',
                 body: 'Pipeline completed successfully.'
      }

      failure {
         emailext to: '$DEFAULT_RECIPIENTS',
                 subject: 'Build Failed',
                 body: 'Please check the console output.'
      }
   }
}
