### Exercise 2: Multi-staged pipeline
####  Prerequisite
1. Docker container environment (i.e. actual version of Docker-Desktop) is mandatory.
2. You need a running Jenkins controller (master)

####  Tasks
1. For experiencing multi-stage and -step pipeline add a new item in Jenkins
2. You can use as blueprint the pipeline code below:

[<img src="img/04-multistagedpipeline.png" width="250"/>](img/04-multistagedpipeline.png)

```groovy
pipeline {
    agent any
    stages {
        stage('1st Stage') {
            steps {
                echo 'Step 1. Hello World'
            }
        }
        stage('2nd Stage') {
            steps {
                echo 'Step 2. 2nd Hello World'
                echo 'Step 3. 3rd Hello World'
            }
        }
    }
}
```

3. Build and see what result issues Jenkins on the console

The console output should show the three messages in order, grouped under `1st Stage` and `2nd Stage`.
