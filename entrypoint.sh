#!/bin/sh

# Start user-service on port 8081
java -jar /app/user-service.jar &

# Start product-service on port 8082
java -jar /app/product-service.jar &

# Start order-service on port 8083
java -jar /app/order-service.jar &

# Keep container alive
wait -n
