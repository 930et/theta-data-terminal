#!/bin/sh
printf '%s\n%s\n' "$THETADATA_USERNAME" "$THETADATA_PASSWORD" > /opt/thetadata/creds.txt
exec java -jar ThetaTerminalv3.jar
