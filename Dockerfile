FROM eclipse-temurin:24-jdk-noble

RUN apt-get update && apt-get install -y gcc curl

WORKDIR /opt/thetadata
RUN curl -L -o ThetaTerminalv3.jar https://downloads.thetadata.us/ThetaTerminalv3.jar

EXPOSE 25503

ENTRYPOINT ["/bin/sh", "-c", "exec java -jar ThetaTerminalv3.jar --api-key \"$THETADATA_API_KEY\""]
