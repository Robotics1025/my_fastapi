pipeline {
    agent any
    environment {
        IMAGE_NAME = "my-fastapi-api"
        CONTAINER_NAME = "my-api"
    }
    triggers {
        githubPush() 
    }
    stages {
        stage("checkout code") {
            steps {
                checkout scm
            }
            post {
                success {
                    echo "========checkout code executed successfully========"
                }
                failure {
                    echo "========checkout code execution failed========"
                }
            }
        }
        
        stage("build podman image") {
            steps {
                // Fixed: Using double quotes and combined the build/tag logic
                sh "podman build -t ${IMAGE_NAME}:${BUILD_NUMBER} ."
                sh "podman tag ${IMAGE_NAME}:${BUILD_NUMBER} ${IMAGE_NAME}:latest"
            }
            post {
                success {
                    echo "========build podman image executed successfully========"
                }
                failure {
                    echo "========build podman image execution failed========"
                }
            }
        }
        
        stage("run podman container") {
            steps {
                // Fixed: Changed to DOUBLE quotes so ${CONTAINER_NAME} expands
                sh "podman rm -f ${CONTAINER_NAME} || true"
                sh "podman run -d --name ${CONTAINER_NAME} -p 8090:8000 ${IMAGE_NAME}:${BUILD_NUMBER}"
            }
            post {
                success {
                    echo "========run podman container executed successfully========"
                }
                failure {
                    echo "========run podman container execution failed========"
                }
            }
        }
    }
    
    post {
        always {
            echo "========always========"
        }
        success {
            // send a success email notification
            echo "========sending  email notification ........"
            emailext{
                     subject: "✅ SUCCESS: ${env.JOB_NAME} - Build #${env.BUILD_NUMBER}",
            body: """
                The pipeline ${env.JOB_NAME} has succeeded.
                
                Build URL: ${env.BUILD_URL}
                Status: ${currentBuild.currentResult}
            """,
            to: 'joelmugole70email@example.com' 
            }
        }
        failure {
            echo "========pipeline execution failed========"
        }
    }
}