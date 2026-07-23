# Étape 1 : build du projet avec Maven
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Étape 2 : déploiement sur Tomcat 9
FROM tomcat:9.0-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/gestion_g2_spring_mvc.war /usr/local/tomcat/webapps/gestion_g2_spring_mvc.war
EXPOSE 8080
CMD ["catalina.sh", "run"]