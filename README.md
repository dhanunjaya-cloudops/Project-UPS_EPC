# Project-UPS_EPC
APPLICATION UPS_EPC

## Practical commands
docker --version
docker info
docker pull nginx
docker images
docker run -d --name webserver -p 8080:80 nginx
docker ps
docker ps -a
docker stop webserver
docker start webserver
docker rm -f webserver

## Docker Images and Dockerfile
|#|	Concept	|What You Should Learn|
|:--|:---------------:|---------------:|
|1|Dockerfile |	Creating custom Docker images|
|2|	FROM	|Selecting a base image|
|3|	RUN	|Executing build commands|
|4|	CMD|	Defining default container commands|
|5|	ENTRYPOINT|	Configuring container executables|
|6|	COPY vs ADD|	Adding files into images|
|7|	WORKDIR|	Setting the working directory|
|8|	ENV vs ARG|	Runtime environment vs build arguments|
|9|	EXPOSE|	Documenting container ports|
|10|	USER|	Running containers as non-root|
|11|	Multi-stage Builds|	Reducing image size|
|12|	.dockerignore|	Excluding unnecessary build files|
|13|	Image Tagging|	Managing image versions|
|14|	Build Cache|	Optimizing Docker builds|
