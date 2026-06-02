FROM ubuntu:18.04
LABEL maintainer="hiher <hiher@nate.com>"
RUN apt-get update && apt-get install -y apache2
COPY ./index.html /var/www/html/
WORKDIR /var/www/html
RUN ["/bin/bash", "-c", "echo STARTWEB >> index2.html "] 
EXPOSE 80
CMD ["apachectl", "-D", "FOREGROUND"]

