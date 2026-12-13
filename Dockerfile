FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn -f backend/pom.xml package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/backend/target/smart-food-rescue-1.0.0.jar app.jar
ENV SPRING_PROFILES_ACTIVE=dev
ENV SERVER_FORWARD_HEADERS_STRATEGY=framework
CMD ["java", "-jar", "app.jar"]
