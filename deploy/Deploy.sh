#Create cache folder
sudo mkdir -p ${PWD}/web/portal/cache
#Set permission
sudo chmod -R 777 ${PWD}/web/portal/cache
#Remove docker container
sudo docker container rm -f portal-app
sudo docker container rm -f portal-web
#Run docker compose
sudo TAG=$1 docker-compose -f ${PWD}/web/portal/docker-compose.$1.yml up -d