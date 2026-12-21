pipeline {
    agent any

    environment {
        IMAGE_NAME = "rakeshsharma620/enterprise-devops-app"
        CONTAINER_NAME = "enterprise-cicd-app"
        AWS_REGION = "us-east-1"
        ECR_REGISTRY = "922156665774.dkr.ecr.us-east-1.amazonaws.com"
        ECR_IMAGE = "922156665774.dkr.ecr.us-east-1.amazonaws.com/enterprise-devops-app"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Rakesh62041/enterprise-devops-project.git'
            }
        }

        stage('Python Unit Tests') {
            steps {
                sh '''
                    docker run --rm \
                      -v "$WORKSPACE/phase-03-containerization:/workspace" \
                      -w /workspace \
                      python:3.12-slim \
                      sh -c "python -m pip install --no-cache-dir -r requirements-dev.txt && python -m pytest -q"
                '''
            }
        }

        stage('Filesystem Security Scan') {
            steps {
                sh '''
                    trivy fs \
                      --scanners vuln,misconfig,secret \
                      --severity HIGH,CRITICAL \
                      --exit-code 0 .
                '''
            }
        }

        stage('Dockerfile Security Scan') {
            steps {
                sh '''
                    echo "Scanning standard Dockerfile..."
                    /opt/checkov-venv/bin/checkov \
                      -f phase-03-containerization/Dockerfile \
                      --framework dockerfile

                    echo "Scanning multistage Dockerfile..."
                    /opt/checkov-venv/bin/checkov \
                      -f phase-03-containerization/Dockerfile.multistage \
                      --framework dockerfile
                '''
            }
        }

        stage('SonarQube Analysis') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'
                    withSonarQubeEnv('SonarQube') {
                        sh "${scannerHome}/bin/sonar-scanner"
                    }
                }
            }
        }

        stage('Quality Gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build \
                      -t $IMAGE_NAME:$BUILD_NUMBER \
                      -t $IMAGE_NAME:latest \
                      -f phase-03-containerization/Dockerfile.multistage \
                      phase-03-containerization
                '''
            }
        }

        stage('Container Image Security Scan') {
            steps {
                sh '''
                    trivy image \
                      --severity HIGH,CRITICAL \
                      --exit-code 0 \
                      $IMAGE_NAME:$BUILD_NUMBER
                '''
            }
        }

        stage('Docker Hub Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        set +x
                        echo "$DOCKER_PASS" | docker login \
                          -u "$DOCKER_USER" --password-stdin

                        docker push $IMAGE_NAME:$BUILD_NUMBER
                        docker push $IMAGE_NAME:latest

                        docker logout
                    '''
                }
            }
        }

        stage('AWS ECR Push') {
            steps {
                sh '''
                    set -e
                    aws ecr get-login-password --region "$AWS_REGION" | docker login --username AWS --password-stdin "$ECR_REGISTRY"
                    docker tag "$IMAGE_NAME:$BUILD_NUMBER" "$ECR_IMAGE:$BUILD_NUMBER"
                    docker push "$ECR_IMAGE:$BUILD_NUMBER"
                    docker logout "$ECR_REGISTRY"
                '''
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f $CONTAINER_NAME || true

                    docker run -d \
                      --name $CONTAINER_NAME \
                      --restart unless-stopped \
                      -p 5002:5000 \
                      -e APP_ENV=production \
                      $IMAGE_NAME:$BUILD_NUMBER

                    sleep 5

                    curl -f http://localhost:5002/health
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD + DevSecOps Pipeline Successful!'
        }
        failure {
            echo 'CI/CD + DevSecOps Pipeline Failed!'
        }
    }
}
