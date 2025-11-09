FROM arm64v8/openjdk:21-jdk-slim
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
RUN ./mvnw dependency:go-offline
COPY src src
RUN ./mvnw package -Dmaven.test.skip=true

ARG JAR_FILE=target/*.jar
RUN mv ${JAR_FILE} app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
