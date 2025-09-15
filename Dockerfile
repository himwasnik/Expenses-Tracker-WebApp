# Stage 1 - jar builder
FROM maven:3.8.3-openjdk-17 AS builder 
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests=true

# Stage 2 - app runtime
FROM openjdk:17-alpine
WORKDIR /app 

# FIX: Copy to correct path and use simpler destination
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080
CMD ["java", "-jar", "app.jar"]