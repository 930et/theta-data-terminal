FROM eclipse-temurin:24-jdk-noble

RUN apt-get update && apt-get install -y gcc curl

WORKDIR /opt/thetadata
RUN curl -L -o ThetaTerminalv3.jar https://download-unstable.thetadata.us/ThetaTerminalv3.jar

COPY entrypoint.sh /opt/thetadata/entrypoint.sh
RUN chmod +x /opt/thetadata/entrypoint.sh

EXPOSE 25503

ENTRYPOINT ["/opt/thetadata/entrypoint.sh"]
