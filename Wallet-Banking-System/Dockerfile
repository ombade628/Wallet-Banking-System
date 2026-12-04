# ---- Build stage ----
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline
COPY src src
RUN mvn -q -DskipTests package

# Extract migration scripts from JAR for independent execution
RUN mkdir -p /build/migrations && \
    cd /build/migrations && \
    jar xf /build/target/banking-system-1.0.0.jar BOOT-INF/classes/db/migration && \
    mv BOOT-INF/classes/db/migration/* .

# ---- Runtime stage ----
FROM eclipse-temurin:21-jre-alpine
RUN addgroup -S bank && adduser -S bank -G bank
RUN apk add --no-cache curl wget
WORKDIR /app

# Copy JAR and independently extracted migration scripts
COPY --from=build --chown=bank:bank /build/target/banking-system-1.0.0.jar /app/app.jar
COPY --from=build --chown=bank:bank /build/migrations /app/db/migration

# Download Flyway CLI, make executable, and symlink
RUN wget -qO- https://repo1.maven.org/maven2/org/flywaydb/flyway-commandline/10.10.0/flyway-commandline-10.10.0-linux-x64.tar.gz | tar -xz -C /opt && \
    chmod -R +x /opt/flyway-10.10.0 && \
    ln -s /opt/flyway-10.10.0/flyway /usr/local/bin/flyway && \
    chmod +x /usr/local/bin/flyway

USER bank
EXPOSE 8080

# Run migrations with Flyway CLI first, then start JVM
ENTRYPOINT ["sh", "-c", "flyway -url=\"$SPRING_DATASOURCE_URL\" -user=\"$SPRING_DATASOURCE_USERNAME\" -password=\"$SPRING_DATASOURCE_PASSWORD\" -locations=filesystem:/app/db/migration migrate && exec java -jar /app/app.jar"]