# Stage 1: Build
FROM maven:3.9.6-eclipse-temurin-17 AS builder

WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Stage 2: Run
FROM eclipse-temurin:17-jre

WORKDIR /app
COPY --from=builder /app/target/*.jar naming-server.jar

EXPOSE 8761
ENTRYPOINT ["java", "-jar", "naming-server.jar"]
