#Dockerfile
FROM nginx:latest

RUN apt-get update && apt-get install -y curl && apt-get clean

COPY config/limepiece.conf /etc/nginx/conf.d/limepiece.conf
COPY config/subuk.conf /etc/nginx/conf.d/subuk.conf

COPY nginx.conf /etc/nginx/nginx.conf

CMD ["nginx", "-g", "daemon off;"]

EXPOSE 80