FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

# Copy the generated JAR files into the image
COPY user-service/target/*.jar /app/user-service.jar
COPY product-service/target/*.jar /app/product-service.jar
COPY order-service/target/*.jar /app/order-service.jar

# Copy startup script
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Expose ports for all 3 microservices
EXPOSE 8081 8082 8083

ENTRYPOINT ["/app/entrypoint.sh"]
