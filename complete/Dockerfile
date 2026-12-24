FROM eclipse-temurin:17.0.21.1_2-jre-noble@sha256:f6a19c1962bad247c71c7a265ea3bd4798a09791fd09b5b43ef91cca6c70902e
ARG JAR_FILE=target/gs-spring-boot-docker-0.1.0.jar
WORKDIR /app
COPY ${JAR_FILE} app.jar
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
