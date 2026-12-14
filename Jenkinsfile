pipeline {
    agent any

    environment {
        AWS_REGION = 'us-east-1'
        ECR_REPOSITORY = 'training-app'
        // Set this in Jenkins to your account-specific ECR registry, e.g. 123456789012.dkr.ecr.us-east-1.amazonaws.com
        ECR_REGISTRY = credentials('ECR_REGISTRY')
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build & Test') {
            steps {
                sh 'python3 -m pip install -r requirements.txt'
                sh 'python3 -m py_compile app.py'
            }
        }
        stage('Docker Build') {
            steps {
                sh 'docker build -t training-app:${IMAGE_TAG} .'
            }
        }
        stage('Push to ECR') {
            steps {
                sh 'aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${ECR_REGISTRY}'
                sh 'docker tag training-app:${IMAGE_TAG} ${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}'
                sh 'docker push ${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}'
            }
        }
        stage('Deploy to ECS') {
            steps {
                // Replace these with the ECS cluster and service names created in the AWS lab.
                sh 'aws ecs update-service --cluster training-cluster --service training-service --force-new-deployment --region ${AWS_REGION}'
            }
        }
    }
}
