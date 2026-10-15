#!/bin/bash
# Local build: SUSHI only by default; pass "full" to run the HL7 IG Publisher (needs Java 17+).
set -e
cd "$(dirname "$0")"
sushi -s .
if [ "$1" == "full" ]; then
  [ -f publisher.jar ] || curl -L -o publisher.jar https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar
  java -Xmx4g -jar publisher.jar -ig . -no-sushi
fi
