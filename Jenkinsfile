node{
    properties([disableConcurrentBuilds()])
    stage('Checkout Code') {
        checkout([$class: 'GitSCM', branches: [[name: 'origin/$GIT_BRANCH']], doGenerateSubmoduleConfigurations: false, extensions: [[$class: 'RelativeTargetDirectory', relativeTargetDir: '']], submoduleCfg: [], userRemoteConfigs: [[credentialsId: 'dbe9e94b-6a25-40c8-87d7-9944bffd3932', url: 'git@sc.vietnamgroove.vn:luc/portalv3.git']]])
    } 
    stage('Deploy'){
        dir("deploy"){
            script {
                    sshPublisher(
                        publishers: [
                        sshPublisherDesc(
                            configName: "$SERVER_NODE", 
                            transfers: [                            
                            sshTransfer(
                                excludes: '',                   
                                execTimeout: 120000, 
                                flatten: false, 
                                makeEmptyDirs: false, 
                                noDefaultExcludes: false, 
                                patternSeparator: '[, ]+',                   
                                remoteDirectorySDF: false,                   
                                sourceFiles: '',
                                removePrefix: '',
                                remoteDirectory: "/web/portal",
                                execCommand: 'cd ${PWD}/web/portal && git checkout . && git pull && git checkout $GIT_BRANCH && git pull')
                            ], 
                            usePromotionTimestamp: false, 
                            useWorkspaceInPromotion: false, 
                            verbose: true)
                        ]
                        )
                    sshPublisher(
                        publishers: [
                        sshPublisherDesc(
                            configName: "$SERVER_NODE", 
                            transfers: [                            
                            sshTransfer(
                                excludes: '',                   
                                execTimeout: 120000, 
                                flatten: false, 
                                makeEmptyDirs: false, 
                                noDefaultExcludes: false, 
                                patternSeparator: '[, ]+',                   
                                remoteDirectorySDF: false,                   
                                sourceFiles: '**',
                                removePrefix: '',
                                remoteDirectory: "/web/portal",
                                execCommand: 'sh ${PWD}/web/portal/Deploy.sh $GIT_BRANCH')
                            ], 
                            usePromotionTimestamp: false, 
                            useWorkspaceInPromotion: false, 
                            verbose: true)
                        ]
                        )
                }
        }
    }
}

