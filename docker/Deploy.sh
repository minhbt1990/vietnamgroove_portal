cd <path folder dashboard>
#Build PHP Image
docker build -f <path docker>/Front-End/Portal/Dockerfile -t myrepo/portal-app . 
#Push Image To Private Repository
docker tag myrepo/portal-app <IP>:5000/portal-app
docker push localhost:5000/portal-app
#Build Nginx Image
docker build -f <path docker>/Front-End/Portal/NginxDockerfile -t myrepo/portal-web .
#Push Image To Private Repository
docker tag myrepo/laravel-web <IP>:5000/laravel-web
docker push localhost:5000/laravel-web
#Run Docker Compose
docker-compose up -d