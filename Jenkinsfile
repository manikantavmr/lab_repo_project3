pipeline{
 agent any
  options {
    skipDefaultCheckout(true)
    disableConcurrentBuilds()
  }
environment {  
APP_NAME = 'Famm-site'
}
stages {
  stage ('checkout'){
steps {
   deleteDir()
    checkout scm
}
  }
    stage ('test'){
steps {
  sh 'sh build.sh'
}
    }
      stage ('package'){
        steps {
          sh '''
          mkdir -p scripted_project10
          tar -czf project3.tar.gz project3.html
          '''
        }
      }
    }
    post {
      success {
archiveArtifacts artifacts: 'project3.tar.gz', fingerprint: true
      }
 failure {echo "Build Inspect: Inspect console output"}
      always {echo "Build Number : ${env.BUILD_NUMBER}"}
}
}
