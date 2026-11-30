FROM maven:3.9-eclipse-temurin-25 AS build

WORKDIR /app

COPY pom.xml .
RUN mvn -B dependency:go-offline

COPY src ./src

RUN mvn -B clean package dependency:copy-dependencies \
    -Dmaven.test.skip=true \
    -DincludeScope=runtime

FROM eclipse-temurin:25-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar
COPY --from=build /app/target/dependency ./lib

EXPOSE 8082

ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "com.iotplatform.iotcore.IotCoreMain"]