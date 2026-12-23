pipeline {
	agent any

	environment {
		PROJECT = 'ilxrok-cicd-pipeline'
		APP = 'react-expense-tracker'
	}

    	triggers {
        	githubPush()
    	}

	stages {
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
		stage('Verify Deployment') {
            		steps {
                		sh '''
                    		oc rollout status \
                      		deployment/"$APP" \
                      		-n "$PROJECT" \
                      		--timeout=300s
                		'''
            		}
        	}

	}

}
