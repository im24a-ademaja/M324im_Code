### Exercise 1: Installing and start Jenkins as container
###  Prerequisite
Docker container environment (i.e. actual version of Docker-Desktop) is mandatory. 

### Tasks
1. Login with SSH and port mapping on your AWS EC2 instance. 
Replace the placeholders with your private-key path, EC2 login name, and instance's public IP address. Keep port 22 open to your client in the EC2 security group; Jenkins will be accessed through this SSH tunnel.
```bash
ssh -i "<path-to-private-key.pem>" -L 8080:localhost:8080 <ec2-user>@<ec2-public-ip>
```
2. Check if the Jenkins image (from Docker Hub registry) is already pulled for you. If 
not then do it by yourself.
```bash
docker image ls jenkins/jenkins
# If the required image is not listed, pull it:
docker pull jenkins/jenkins:lts
```
3. Create a volume directory to keep (persist) the Jenkins data on your host
```bash
mkdir -p ~/jenkins_home
```
4. Run Jenkins as a container and give it a proper name to the container:
```bash
docker run -d --name jenkins -p 8080:8080 \
  -v "$HOME/jenkins_home:/var/jenkins_home" jenkins/jenkins:lts
```
5. Jenkins will ask for the administrator password. It can be found in the Jenkins logs:
```bash
docker logs jenkins
```
[<img src="img/01.png" width="250"/>](img/01.png)

If you don't see the complete logs than wait some 30-60 seconds until Jenkins
has completely started.

6. After accepting the initial password, Jenkins asks whether to install the suggested plugins, which are adjusted for the most common use cases. As the first Jenkins installation, it's reasonable to let Jenkins install all the recommended plugins.
7. After the plugin installation, Jenkins asks you to set up a username, password, and other basic information. If you skip it, the initial admin password from step 5 will continue to be used.

[<img src="img/02.png" width="250"/>](img/02.png)

8. The installation is then complete, and you should see the Jenkins dashboard:

[<img src="img/03.png" width="250"/>](img/03.png)

9. Test Jenkins with the "Hello World" pipeline

Create a new **Pipeline** item in Jenkins, enter the following in its Pipeline script, save it, and select **Build Now**. The build should print `Hello World` in the console output.
```groovy
pipeline {
    agent any
    stages {
        stage('Hello') {
            steps {
                echo 'Hello World'
            }
        }
    }
}
```
