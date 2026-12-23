pipeline {

	agent {	
		node {
			label 'nodejs'
		}
	}
	stages {
		stage('Install dependencies') {
			steps {
				sh "npm install "
			}
		}
		stage('build'){
			steps {
				sh "npm run build"
			}
		}
		stage('Creating container') {
			
		}

	}

}
