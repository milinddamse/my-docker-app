FROM ubuntu:24.04

MAINTAINER MilindDamse

WORKDIR /opt/tomcat


RUN apt-get update && \
    apt-get install -y wget && \
    apt-get install -y openjdk-11-jdk wget unzip && \
    rm -rf /var/lib/apt/lists/*

RUN wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.108/bin/apache-tomcat-9.0.108.tar.gz && \
    tar xzvf apache-tomcat-9.0.108.tar.gz -C /opt/tomcat --strip-components=1 && \
    rm apache-tomcat-9.0.108.tar.gz


COPY Amazon.war */webapps/


EXPOSE 8080


CMD ["bin/catalina.sh", "run"]
