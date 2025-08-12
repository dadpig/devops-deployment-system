pipeline {
  agent any
  environment {
    IMAGE_NAME = "your-registry/app"
    IMAGE_TAG = "${env.BUILD_NUMBER}"
  }
  stages {
    stage('Checkout') {
      steps {
        git 'https://github.com/your-org/your-app.git'
      }
    }
    stage('Test') {
      steps {
        sh './run-tests.sh'
      }
    }
    stage('Build & Push') {
      steps {
        sh '''
          docker build -t $IMAGE_NAME:$IMAGE_TAG .
          docker push $IMAGE_NAME:$IMAGE_TAG
        '''
      }
    }
    stage('Deploy') {
      steps {
        sh '''
          helm upgrade --install app ./helm-chart             --namespace apps             --set image.repository=$IMAGE_NAME             --set image.tag=$IMAGE_TAG
        '''
      }
    }
  }
  post {
    failure {
      mail to: 'devs@yourcompany.com', subject: 'Pipeline Failed', body: 'Check Jenkins logs.'
    }
  }
}