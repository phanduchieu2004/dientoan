FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app

# Cache dependencies first for faster rebuilds.
COPY pom.xml .
RUN mvn -B dependency:go-offline

COPY src ./src
RUN mvn -B clean package -DskipTests

FROM tomcat:10.1-jdk21-temurin
WORKDIR /usr/local/tomcat

# Deploy the app at root context.
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/demo-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# Keep SQLite DB in Tomcat working directory for jdbc:sqlite:./data.db
COPY data.db /usr/local/tomcat/data.db

EXPOSE 8080

CMD ["catalina.sh", "run"]
