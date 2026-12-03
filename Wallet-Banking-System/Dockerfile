# ---- Build stage ----
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline
COPY src src
RUN mvn -q -DskipTests package

# ---- Runtime stage ----
FROM eclipse-temurin:21-jre-alpine
RUN addgroup -S bank && adduser -S bank -G bank
WORKDIR /app
COPY --from=build --chown=bank:bank /build/target/banking-system-1.0.0.jar /app/app.jar
USER bank
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]