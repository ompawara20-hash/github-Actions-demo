
# 1. Use Java as the base image
FROM eclipse-temurin:21-jdk

# 2. Set working directory inside the container
WORKDIR /app

# 3. Copy the packaged Spring Boot JAR into the container
COPY target/*.jar app.jar

# 4. Expose application port
EXPOSE 8080

# 5. Run the Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
