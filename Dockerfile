FROM eclipse-temurin:24-jdk-noble

RUN apt-get update && apt-get install -y gcc curl

RUN curl -L -o ThetaTerminal.jar https://download-stable.thetadata.us

EXPOSE 25510
EXPOSE 10000
EXPOSE 11000

CMD ["sh", "-c", "java -jar ThetaTerminal.jar $THETADATA_USERNAME $THETADATA_PASSWORD"]
