FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn -B -DskipTests package && cp target/*.jar app.jar

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/app.jar .
ENV PORT=80
CMD exec java -XX:TieredStopAtLevel=1 -Dserver.port=$PORT -jar app.jar
