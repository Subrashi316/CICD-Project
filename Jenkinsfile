pipeline {
	agent any

	options {
		timestamps()
		disabelConcurrentBuilds()
	}
	
	environment {
		PROJECT = 'ilxrok-cicd-pipeline'
		APP = 'react-expense-tracker'
	}

	stages {
		stage('Checkout'){
			steps {
				checkout scm
			}
		}

		stage('Build Image') {
            		steps {
                		sh '''
				oc project "$PROJECT"
                    		oc start-build "$APP" \
                      		-n "$PROJECT" \
                      		--follow \
                      		--wait
                		'''
            		}
        	}

	}

}
